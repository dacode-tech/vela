package codegen

import (
	"fmt"
	"strconv"
	"strings"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

// --- Expression Emission (core dispatch, binary, unary, call, method) ---

func (e *Emitter) emitExpr(expr ast.Expr) string {
	switch expr := expr.(type) {
	case *ast.IntLit:
		// Convert hex/octal/binary literals to decimal for LLVM IR
		val := expr.Value
		if strings.HasPrefix(val, "0x") || strings.HasPrefix(val, "0X") ||
			strings.HasPrefix(val, "0o") || strings.HasPrefix(val, "0O") ||
			strings.HasPrefix(val, "0b") || strings.HasPrefix(val, "0B") {
			// Remove underscores (e.g. 1_000_000)
			cleaned := strings.ReplaceAll(val, "_", "")
			n, err := strconv.ParseInt(cleaned, 0, 64)
			if err == nil {
				return fmt.Sprintf("%d", n)
			}
		}
		return strings.ReplaceAll(val, "_", "")

	case *ast.FloatLit:
		return expr.Value

	case *ast.BoolLit:
		if expr.Value {
			return "1"
		}
		return "0"

	case *ast.StringLit:
		// Check for string interpolation (skip for raw strings)
		if !expr.Raw && containsInterpolation(expr.Value) {
			return e.emitInterpolatedString(expr.Value)
		}
		// Process Vela escape sequences (\n → 0x0A, etc.) for non-raw strings
		value := expr.Value
		if !expr.Raw {
			value = processVelaEscapes(value)
		}
		if name, ok := e.stringMap[value]; ok {
			// Emit GEP to data portion of length-prefixed constant
			return e.emitStringRef(name)
		}
		// Dynamic string constant (not pre-collected)
		return e.makeStringConstant(value)

	case *ast.Ident:
		v, ok := e.scope.lookup(expr.Name)
		if ok {
			reg := e.nextReg()
			e.emit("  %s = load %s, ptr %s", reg, v.llType, v.reg)
			e.regTypes[reg] = v.llType
			return reg
		}
		// Cross-module or local accessor constant: call @NAME()
		if e.moduleConsts[expr.Name] {
			reg := e.nextReg()
			e.emit("  %s = call i64 @%s()", reg, expr.Name)
			e.regTypes[reg] = "i64"
			return reg
		}
		return "0" // undefined

	case *ast.BinaryExpr:
		return e.emitBinaryExpr(expr)

	case *ast.UnaryExpr:
		return e.emitUnaryExpr(expr)

	case *ast.CallExpr:
		return e.emitCallExpr(expr)

	case *ast.FieldExpr:
		return e.emitFieldExpr(expr)

	case *ast.IndexExpr:
		// Array/slice indexing: base[index]
		// Check if the base is a List type — if so, use List.__index() instead of raw GEP.
		if e.isListExpr(expr.X) {
			base := e.emitExpr(expr.X)
			baseType := e.inferExprType(expr.X)
			idx := e.emitExpr(expr.Index)
			idxType := e.inferExprType(expr.Index)
			// Coerce base to i64 for List.__index call
			base = e.emitCoerce(base, baseType, "i64")
			idx = e.emitCoerce(idx, idxType, "i64")
			e.crossModuleFuncs["List.__index"] = true
			e.recordExternSig("List.__index", "i64 "+base+", i64 "+idx, "i64")
			result := e.nextReg()
			e.emit("  %s = call i64 @List.__index(i64 %s, i64 %s)", result, base, idx)
			e.regTypes[result] = "i64"
			return result
		}

		base := e.emitExpr(expr.X)
		baseType := e.inferExprType(expr.X)
		idx := e.emitExpr(expr.Index)
		idxType := e.inferExprType(expr.Index)

		// Coerce base to ptr
		var basePtr string
		if baseType == "ptr" {
			basePtr = base
		} else {
			basePtr = e.nextReg()
			e.emit("  %s = inttoptr %s %s to ptr", basePtr, baseType, base)
		}
		// Coerce index to i64
		idx = e.emitCoerce(idx, idxType, "i64")

		// Element-level GEP: ptr[idx] advances by idx * sizeof(i64).
		// In the bootstrap compiler, all elements are i64-sized.
		gepReg := e.nextReg()
		e.emit("  %s = getelementptr i64, ptr %s, i64 %s", gepReg, basePtr, idx)
		loadReg := e.nextReg()
		e.emit("  %s = load i64, ptr %s", loadReg, gepReg)
		e.regTypes[loadReg] = "i64"
		return loadReg

	case *ast.IfExpr:
		return e.emitIfExpr(expr)

	case *ast.PropagateExpr:
		return e.emitPropagateExpr(expr)

	case *ast.FallbackExpr:
		return e.emitFallbackExpr(expr)

	case *ast.StructLiteral:
		return e.emitStructLiteral(expr)

	case *ast.ArrayLiteral:
		for _, el := range expr.Elems {
			e.emitExpr(el)
		}
		return "zeroinitializer"

	case *ast.MatchExpr:
		return e.emitMatchExpr(expr)

	case *ast.RangeExpr:
		// Ranges are consumed by for loops, not standalone
		return "0"

	case *ast.Block:
		e.emitBlock(expr, e.curRetType)
		return "0"

	case *ast.ClosureExpr:
		// Closures become function pointers; simplified for bootstrap
		return "null"

	case *ast.SpreadExpr:
		return e.emitExpr(expr.X)

	case *ast.SliceExpr:
		e.emitExpr(expr.X)
		if expr.Low != nil {
			e.emitExpr(expr.Low)
		}
		if expr.High != nil {
			e.emitExpr(expr.High)
		}
		return "0"

	default:
		return "0"
	}
}

func (e *Emitter) emitBinaryExpr(expr *ast.BinaryExpr) string {
	left := e.emitExpr(expr.Left)
	right := e.emitExpr(expr.Right)
	leftType := e.inferExprType(expr.Left)
	rightType := e.inferExprType(expr.Right)

	// String concatenation: both args are length-prefixed C-string pointers
	if expr.Op == token.Plus && leftType == "ptr" && rightType == "ptr" {
		reg := e.nextReg()
		e.emit("  %s = call ptr @__vela_string_concat(ptr %s, ptr %s)", reg, left, right)
		e.regTypes[reg] = "ptr"
		return reg
	}

	// String equality: both args are length-prefixed C-string pointers
	if (expr.Op == token.Eq || expr.Op == token.NotEq) && leftType == "ptr" && rightType == "ptr" {
		callReg := e.nextReg()
		e.emit("  %s = call i64 @str_eq(ptr %s, ptr %s)", callReg, left, right)
		reg := e.nextReg()
		if expr.Op == token.Eq {
			e.emit("  %s = icmp ne i64 %s, 0", reg, callReg)
		} else {
			e.emit("  %s = icmp eq i64 %s, 0", reg, callReg)
		}
		e.regTypes[reg] = "i1"
		return reg
	}

	// Promote both operands to the wider integer type
	llType := e.widenType(leftType, rightType)
	left = e.emitCoerce(left, leftType, llType)
	right = e.emitCoerce(right, rightType, llType)

	// ptr cannot be used with integer arithmetic — lower to i64
	if llType == "ptr" {
		left = e.emitCoerce(left, "ptr", "i64")
		right = e.emitCoerce(right, "ptr", "i64")
		llType = "i64"
	}
	reg := e.nextReg()

	switch expr.Op {
	case token.Plus, token.PlusPercent, token.PlusPipe:
		e.emit("  %s = add %s %s, %s", reg, llType, left, right)
	case token.Minus, token.MinusPercent, token.MinusPipe:
		e.emit("  %s = sub %s %s, %s", reg, llType, left, right)
	case token.Star, token.StarPercent, token.StarPipe:
		e.emit("  %s = mul %s %s, %s", reg, llType, left, right)
	case token.Slash:
		e.emit("  %s = sdiv %s %s, %s", reg, llType, left, right)
	case token.Percent:
		e.emit("  %s = srem %s %s, %s", reg, llType, left, right)
	case token.Eq:
		e.emit("  %s = icmp eq %s %s, %s", reg, llType, left, right)
	case token.NotEq:
		e.emit("  %s = icmp ne %s %s, %s", reg, llType, left, right)
	case token.Lt:
		e.emit("  %s = icmp slt %s %s, %s", reg, llType, left, right)
	case token.Gt:
		e.emit("  %s = icmp sgt %s %s, %s", reg, llType, left, right)
	case token.LtEq:
		e.emit("  %s = icmp sle %s %s, %s", reg, llType, left, right)
	case token.GtEq:
		e.emit("  %s = icmp sge %s %s, %s", reg, llType, left, right)
	case token.And:
		left = e.emitCoerce(left, llType, "i1")
		right = e.emitCoerce(right, llType, "i1")
		e.emit("  %s = and i1 %s, %s", reg, left, right)
	case token.Or:
		left = e.emitCoerce(left, llType, "i1")
		right = e.emitCoerce(right, llType, "i1")
		e.emit("  %s = or i1 %s, %s", reg, left, right)
	case token.Amp:
		e.emit("  %s = and %s %s, %s", reg, llType, left, right)
	case token.Pipe:
		e.emit("  %s = or %s %s, %s", reg, llType, left, right)
	case token.Caret:
		e.emit("  %s = xor %s %s, %s", reg, llType, left, right)
	case token.Shl:
		e.emit("  %s = shl %s %s, %s", reg, llType, left, right)
	case token.Shr:
		e.emit("  %s = ashr %s %s, %s", reg, llType, left, right)
	default:
		e.emit("  %s = add %s %s, %s", reg, llType, left, right)
	}

	// Record the actual type of the result register
	switch expr.Op {
	case token.Eq, token.NotEq, token.Lt, token.Gt, token.LtEq, token.GtEq,
		token.And, token.Or:
		e.regTypes[reg] = "i1"
	default:
		e.regTypes[reg] = llType
	}

	return reg
}

func (e *Emitter) emitUnaryExpr(expr *ast.UnaryExpr) string {
	x := e.emitExpr(expr.X)
	xType := e.inferExprType(expr.X)
	reg := e.nextReg()
	switch expr.Op {
	case token.Minus:
		e.emit("  %s = sub %s 0, %s", reg, xType, x)
	case token.Not:
		x = e.emitCoerce(x, xType, "i1")
		e.emit("  %s = xor i1 %s, 1", reg, x)
		e.regTypes[reg] = "i1"
	case token.Tilde:
		e.emit("  %s = xor %s %s, -1", reg, xType, x)
	case token.Star:
		// Pointer dereference: load byte from pointer, then zero-extend to i64.
		// If inner expression is already ptr type, use it directly; otherwise inttoptr.
		ptrReg := reg
		if xType == "ptr" {
			ptrReg = x
		} else {
			e.emit("  %s = inttoptr i64 %s to ptr", reg, x)
		}
		reg2 := e.nextReg()
		e.emit("  %s = load i8, ptr %s", reg2, ptrReg)
		reg3 := e.nextReg()
		e.emit("  %s = zext i8 %s to i64", reg3, reg2)
		return reg3
	default:
		return x
	}
	return reg
}

func (e *Emitter) emitCallExpr(expr *ast.CallExpr) string {
	// Resolve callee name for parameter type lookup
	var calleeName string
	if ident, ok := expr.Func.(*ast.Ident); ok {
		calleeName = ident.Name
	}
	paramTypes := e.funcParamTypes[calleeName]

	var args []string
	for i, a := range expr.Args {
		val := e.emitExpr(a)
		aType := e.inferExprType(a)
		// If the register's actual type differs from inferred, coerce to match.
		// This handles cases like List.__index returning i64 but inferExprType
		// reporting ptr (e.g., &list[i] passed to a function expecting ptr).
		val = e.emitCoerce(val, aType, aType)
		// Coerce argument to match declared parameter type if known
		if paramTypes != nil && i < len(paramTypes) && paramTypes[i] != aType {
			val = e.emitCoerce(val, aType, paramTypes[i])
			aType = paramTypes[i]
		}
		args = append(args, aType+" "+val)
	}
	argStr := strings.Join(args, ", ")

	switch fn := expr.Func.(type) {
	case *ast.Ident:
		// Type conversion builtins: u64(val), u8(val), i32(val), etc.
		switch fn.Name {
		case "u8", "u16", "u32", "u64", "i8", "i16", "i32", "i64", "usize", "isize":
			if len(expr.Args) > 0 {
				val := e.emitExpr(expr.Args[0])
				srcType := e.inferExprType(expr.Args[0])
				// Coerce to i64 for the bootstrap's uniform representation
				return e.emitCoerce(val, srcType, "i64")
			}
			return "0"
		case "is_some":
			// is_some(val) → val != 0
			if len(expr.Args) > 0 {
				val := e.emitExpr(expr.Args[0])
				reg := e.nextReg()
				e.emit("  %s = icmp ne i64 %s, 0", reg, val)
				reg2 := e.nextReg()
				e.emit("  %s = zext i1 %s to i64", reg2, reg)
				return reg2
			}
			return "0"
		}
		rType := "i64"
		if rt, ok := e.funcTypes[fn.Name]; ok {
			rType = rt
		}
		if _, defined := e.funcTypes[fn.Name]; !defined {
			e.crossModuleFuncs[fn.Name] = true
		}
		e.recordExternSig(fn.Name, argStr, rType)
		if rType == "void" {
			e.emit("  call void @%s(%s)", fn.Name, argStr)
			return "0"
		}
		reg := e.nextReg()
		e.emit("  %s = call %s @%s(%s)", reg, rType, fn.Name, argStr)
		e.regTypes[reg] = rType
		return reg
	case *ast.FieldExpr:
		return e.emitMethodCall(fn, expr, args, argStr)
	default:
		e.emitExpr(expr.Func)
		return "0"
	}
}

func (e *Emitter) emitMethodCall(fn *ast.FieldExpr, expr *ast.CallExpr, args []string, argStr string) string {
	// Method call: obj.method(args)
	var mangledName string
	prependReceiver := false // if true, prepend receiver as first arg (UFCS)
	if ident, ok := fn.X.(*ast.Ident); ok {
		isLower := len(ident.Name) > 0 && ident.Name[0] >= 'a' && ident.Name[0] <= 'z'
		if ident.Name == "self" && e.currentStruct != "" {
			// Inside impl/struct block: self.method() → CurrentStruct.method(self, ...)
			mangledName = e.currentStruct + "." + fn.Field
			prependReceiver = true
		} else if isLower {
			// Check if ident is a local variable in scope
			_, inScope := e.scope.lookup(ident.Name)
			if !inScope {
				// Not in scope → module prefix: io.println → println
				mangledName = fn.Field
			} else if typeName, ok := e.varTypes[ident.Name]; ok && len(typeName) > 0 && typeName[0] >= 'A' && typeName[0] <= 'Z' {
				// Known struct type: variable.method → Type.method(variable, args)
				mangledName = typeName + "." + fn.Field
				prependReceiver = true
			} else {
				// Lowercase type (string, etc.) or no tracked type → UFCS
				mangledName = fn.Field
				prependReceiver = true
			}
		} else {
			// Uppercase or other — Type.method() static call
			mangledName = ident.Name + "." + fn.Field
		}
	} else if callExpr, ok := fn.X.(*ast.CallExpr); ok {
		// Handle Type<Args>.Method() — extract the base type name
		if typeIdent, ok := callExpr.Func.(*ast.Ident); ok {
			mangledName = typeIdent.Name + "." + fn.Field
		} else {
			// Chained call: result_expr.method() — e.g., self.find(needle).is_some()
			chainedVal := e.emitExpr(fn.X)
			// Built-in methods on return values
			if fn.Field == "is_some" {
				reg := e.nextReg()
				e.emit("  %s = icmp ne i64 %s, 0", reg, chainedVal)
				reg2 := e.nextReg()
				e.emit("  %s = zext i1 %s to i64", reg2, reg)
				return reg2
			}
			mangledName = fn.Field
		}
	} else if innerField, ok := fn.X.(*ast.FieldExpr); ok {
		// Handle expr.field.method() — e.g., self.arena.alloc(), self.errors.push()
		// Try to resolve field type from struct definitions
		mangledName = fn.Field
		prependReceiver = true
		resolved := false
		if innerIdent, ok := innerField.X.(*ast.Ident); ok {
			// Determine the struct type of the inner identifier
			var structType string
			if innerIdent.Name == "self" && e.currentStruct != "" {
				structType = e.currentStruct
			} else if vt, ok := e.varTypes[innerIdent.Name]; ok {
				structType = vt
			}
			// Look up the field's type in struct definitions
			if structType != "" {
				if fields, ok := e.structFieldTypes[structType]; ok {
					if fieldType, ok := fields[innerField.Field]; ok && len(fieldType) > 0 && fieldType[0] >= 'A' && fieldType[0] <= 'Z' {
						mangledName = fieldType + "." + fn.Field
						resolved = true
					}
				}
			}
		}
		// Fallback: guess type from method name (bootstrap heuristic)
		if !resolved {
			if guessed := guessTypeFromMethod(fn.Field); guessed != "" {
				mangledName = guessed + "." + fn.Field
			}
		}
	} else {
		e.emitExpr(fn.X)
		mangledName = fn.Field
	}

	// If UFCS, prepend receiver value as first argument
	if prependReceiver {
		receiverVal := e.emitExpr(fn.X)
		receiverType := e.inferExprType(fn.X)
		// Coerce receiver if actual register type differs from inferred
		receiverVal = e.emitCoerce(receiverVal, receiverType, receiverType)
		rcvArg := receiverType + " " + receiverVal
		if argStr != "" {
			argStr = rcvArg + ", " + argStr
		} else {
			argStr = rcvArg
		}
	}

	rType := "i64"
	if rt, ok := e.funcTypes[mangledName]; ok {
		rType = rt
	}
	// Enum variant constructors: Type.Variant(val) — encode tag in low 8 bits.
	// Encoding: (payload << 8) | tag
	if isEnumConstructor(mangledName) {
		parts := strings.SplitN(mangledName, ".", 2)
		tagStr := e.getEnumOrdinal(parts[0], parts[1])
		if len(expr.Args) > 0 {
			val := e.emitExpr(expr.Args[0])
			valType := e.inferExprType(expr.Args[0])
			val = e.emitCoerce(val, valType, "i64")
			shifted := e.nextReg()
			e.emit("  %s = shl i64 %s, 8", shifted, val)
			result := e.nextReg()
			e.emit("  %s = or i64 %s, %s", result, shifted, tagStr)
			return result
		}
		return tagStr // nullary variant = just the tag
	}
	// Ensure cross-module functions get extern declarations.
	// String interpolation generates calls during codegen (after the pre-pass),
	// so we must ensure they are registered here.
	if _, defined := e.funcTypes[mangledName]; !defined {
		e.crossModuleFuncs[mangledName] = true
	}
	e.recordExternSig(mangledName, argStr, rType)
	if rType == "void" {
		e.emit("  call void @%s(%s)", mangledName, argStr)
		return "0"
	}
	reg := e.nextReg()
	e.emit("  %s = call %s @%s(%s)", reg, rType, mangledName, argStr)
	e.regTypes[reg] = rType
	return reg
}

// isListExpr checks if an expression is of List type, for distinguishing
// List[i] (needs List.__index) from raw array/slice[i] (raw GEP).
func (e *Emitter) isListExpr(expr ast.Expr) bool {
	switch x := expr.(type) {
	case *ast.Ident:
		// Check varTypes: e.g. local variable with type "List"
		if vt, ok := e.varTypes[x.Name]; ok {
			return vt == "List"
		}
	case *ast.FieldExpr:
		// self.tokens, self.errors, etc. — check struct field type
		if ident, ok := x.X.(*ast.Ident); ok {
			var structName string
			if ident.Name == "self" {
				structName = e.currentStruct
			} else if vt, ok := e.varTypes[ident.Name]; ok {
				structName = vt
			}
			if structName != "" {
				if fields, ok := e.structFieldList[structName]; ok {
					for _, f := range fields {
						if f.name == x.Field {
							// If the field's LLVM type is i64 or ptr, check
							// the original Vela type via structFieldVelaTypes
							return e.isFieldListType(structName, x.Field)
						}
					}
				}
			}
		}
	case *ast.CallExpr:
		// Check if return type of the call is known to be "List"
		if field, ok := x.Func.(*ast.FieldExpr); ok {
			if ident, ok := field.X.(*ast.Ident); ok {
				if ident.Name == "List" {
					return true
				}
			}
		}
	}
	return false
}

// isFieldListType checks if a struct field's Vela type is "List".
// This is a heuristic: for known struct types, check the field's type expression.
func (e *Emitter) isFieldListType(structName, fieldName string) bool {
	// Check the file's AST for the struct declaration
	for _, d := range e.currentFile.Decls {
		if sd, ok := d.(*ast.StructDecl); ok && sd.Name == structName {
			for _, f := range sd.Fields {
				if f.Name == fieldName {
					return isListTypeExpr(f.Type)
				}
			}
		}
	}
	return false
}

// isListTypeExpr checks if a type expression is "List" or "List<...>"
func isListTypeExpr(t ast.TypeExpr) bool {
	if t == nil {
		return false
	}
	switch t := t.(type) {
	case *ast.NamedType:
		return t.Name == "List"
	case *ast.GenericType:
		return t.Name == "List"
	case *ast.RefType:
		return isListTypeExpr(t.Elem)
	}
	return false
}
