package codegen

import (
	"fmt"
	"runtime"
	"strings"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
	"github.com/vela-lang/vela/bootstrap/stage0/types"
)

// --- LLVM Type Mapping ---

func velaTypeToLLVM(t types.Type) string {
	if t == nil {
		return "void"
	}
	switch t := t.(type) {
	case *types.PrimType:
		switch t.Name {
		case "i8", "u8", "byte":
			return "i8"
		case "i16", "u16":
			return "i16"
		case "i32", "u32":
			return "i32"
		case "i64", "u64":
			return "i64"
		case "f64":
			return "double"
		case "bool":
			return "i1"
		case "string":
			return "ptr"
		default:
			return "i64"
		}
	case *types.VoidType:
		return "void"
	case *types.RefType:
		return "ptr"
	case *types.StructType:
		return "ptr"
	default:
		return "i64"
	}
}

func velaTypeExprToLLVM(te ast.TypeExpr) string {
	if te == nil {
		return "void"
	}
	switch te := te.(type) {
	case *ast.NamedType:
		switch te.Name {
		case "i8", "u8", "byte":
			return "i8"
		case "i16", "u16":
			return "i16"
		case "i32", "u32":
			return "i32"
		case "i64", "u64":
			return "i64"
		case "f64":
			return "double"
		case "bool":
			return "i1"
		case "string":
			return "ptr"
		case "void":
			return "void"
		default:
			return "i64" // struct or unknown → treat as i64 for now
		}
	case *ast.RefType:
		return "ptr"
	default:
		return "i64"
	}
}

// --- Target Configuration ---

// llvmTarget returns the LLVM datalayout and target triple matching the
// current Go build target (runtime.GOARCH / runtime.GOOS).
func llvmTarget() (datalayout, triple string) {
	arch := runtime.GOARCH
	os := runtime.GOOS

	switch os {
	case "darwin":
		switch arch {
		case "arm64":
			return "e-m:o-i64:64-i128:128-n32:64-S128",
				"arm64-apple-macosx14.0.0"
		case "amd64":
			return "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-apple-macosx14.0.0"
		}
	case "linux":
		switch arch {
		case "amd64":
			return "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-unknown-linux-gnu"
		case "arm64":
			return "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128",
				"aarch64-unknown-linux-gnu"
		case "386":
			return "e-m:e-p:32:32-p270:32:32-p271:32:32-p272:64:64-i128:128-f64:32:64-f80:32-n8:16:32-S128",
				"i386-unknown-linux-gnu"
		case "riscv64":
			return "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128",
				"riscv64-unknown-linux-gnu"
		}
	case "windows":
		switch arch {
		case "amd64":
			return "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-pc-windows-msvc"
		case "386":
			return "e-m:x-p:32:32-p270:32:32-p271:32:32-p272:64:64-i128:128-f64:32:64-f80:32-n8:16:32-S128",
				"i386-pc-windows-msvc"
		case "arm64":
			return "e-m:w-p:64:64-i32:32-i64:64-i128:128-n32:64-S128",
				"aarch64-pc-windows-msvc"
		}
	case "freebsd":
		switch arch {
		case "amd64":
			return "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-unknown-freebsd"
		case "arm64":
			return "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128",
				"aarch64-unknown-freebsd"
		}
	}

	// Fallback: best-effort mapping for unknown combinations
	llArch := arch
	switch arch {
	case "amd64":
		llArch = "x86_64"
	case "arm64":
		llArch = "aarch64"
	case "386":
		llArch = "i386"
	}
	return "e-m:e-i64:64-n32:64-S128",
		fmt.Sprintf("%s-unknown-%s", llArch, os)
}

// --- Helper Functions ---

// isScreamingCase checks if a name follows SCREAMING_SNAKE_CASE convention.
// Used to distinguish constants from types (PascalCase) and functions (snake_case).
func isScreamingCase(name string) bool {
	if len(name) == 0 {
		return false
	}
	if name[0] < 'A' || name[0] > 'Z' {
		return false
	}
	for i := 1; i < len(name); i++ {
		c := name[i]
		if (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' {
			continue
		}
		return false
	}
	return true
}

// isEnumConstructor returns true for Type.Variant patterns where both parts
// start with an uppercase letter, indicating an enum variant constructor.
// These are identity wrappers in bootstrap codegen.
func isEnumConstructor(name string) bool {
	parts := strings.SplitN(name, ".", 2)
	if len(parts) != 2 {
		return false
	}
	return len(parts[0]) > 0 && parts[0][0] >= 'A' && parts[0][0] <= 'Z' &&
		len(parts[1]) > 0 && parts[1][0] >= 'A' && parts[1][0] <= 'Z'
}

// guessTypeFromMethod returns the likely owner type for a method name.
// Bootstrap heuristic: each method in stdlib0 is unique to its type.
func guessTypeFromMethod(method string) string {
	switch method {
	case "push", "pop", "get", "is_empty", "clear", "last", "first",
		"contains", "reverse":
		return "List"
	case "set", "contains_key", "remove", "keys", "values", "entries", "rehash":
		return "Map"
	case "alloc", "alloc_zeroed", "destroy", "bytes_allocated",
		"chunk_count", "grow":
		return "Arena"
	case "write", "write_byte", "write_i64", "write_u64", "write_string",
		"to_string", "ensure_capacity":
		return "StringBuilder"
	case "define", "lookup":
		return "Scope"
	case "intern":
		return "Interner"
	default:
		return ""
	}
}

// processVelaEscapes converts Vela-level escape sequences (\n, \t, \r, \0, \\, \", \{, \})
// in a raw source string to their actual byte values.
// For example, the two-character sequence `\n` becomes the single byte 0x0A.
func processVelaEscapes(s string) string {
	var b []byte
	for i := 0; i < len(s); i++ {
		if s[i] == '\\' && i+1 < len(s) {
			switch s[i+1] {
			case 'n':
				b = append(b, '\n')
				i++
				continue
			case 't':
				b = append(b, '\t')
				i++
				continue
			case 'r':
				b = append(b, '\r')
				i++
				continue
			case '0':
				b = append(b, 0)
				i++
				continue
			case '\\':
				b = append(b, '\\')
				i++
				continue
			case '"':
				b = append(b, '"')
				i++
				continue
			case '{':
				b = append(b, '{')
				i++
				continue
			case '}':
				b = append(b, '}')
				i++
				continue
			}
		}
		b = append(b, s[i])
	}
	return string(b)
}

func escapeIR(s string) string {
	var b strings.Builder
	for _, c := range s {
		if c == '\\' {
			b.WriteString("\\5C")
		} else if c == '"' {
			b.WriteString("\\22")
		} else if c < 32 || c > 126 {
			b.WriteString(fmt.Sprintf("\\%02X", c))
		} else {
			b.WriteRune(c)
		}
	}
	return b.String()
}

// --- String Interpolation ---

// containsInterpolation returns true if s contains unescaped {expr} sequences.
func containsInterpolation(s string) bool {
	for i := 0; i < len(s); i++ {
		if s[i] == '\\' {
			i++ // skip escaped char
			continue
		}
		if s[i] == '{' {
			return true
		}
	}
	return false
}

// interpolationPart represents one segment of an interpolated string.
type interpolationPart struct {
	text   string
	isExpr bool
}

// splitInterpolation splits a string literal into literal and expression parts.
func splitInterpolation(s string) []interpolationPart {
	var parts []interpolationPart
	var current strings.Builder
	inExpr := false

	for i := 0; i < len(s); i++ {
		if !inExpr {
			if s[i] == '\\' && i+1 < len(s) {
				next := s[i+1]
				switch next {
				case '{':
					current.WriteByte('{')
				case '}':
					current.WriteByte('}')
				case 'n':
					current.WriteByte('\n')
				case 't':
					current.WriteByte('\t')
				case 'r':
					current.WriteByte('\r')
				case '\\':
					current.WriteByte('\\')
				case '0':
					current.WriteByte(0)
				case '"':
					current.WriteByte('"')
				default:
					current.WriteByte('\\')
					current.WriteByte(next)
				}
				i++
			} else if s[i] == '{' {
				if current.Len() > 0 {
					parts = append(parts, interpolationPart{text: current.String(), isExpr: false})
					current.Reset()
				}
				inExpr = true
			} else {
				current.WriteByte(s[i])
			}
		} else {
			if s[i] == '}' {
				parts = append(parts, interpolationPart{text: current.String(), isExpr: true})
				current.Reset()
				inExpr = false
			} else {
				current.WriteByte(s[i])
			}
		}
	}
	if current.Len() > 0 {
		parts = append(parts, interpolationPart{text: current.String(), isExpr: false})
	}
	return parts
}

// makeStringConstant registers a string literal and emits a GEP instruction
// to get the data pointer from the length-prefixed constant.
// Layout: @.vstr.N = <{ i64 len, [K x i8] data\00 }>
// Returns a register pointing to the data portion (C-string compatible).
func (e *Emitter) makeStringConstant(s string) string {
	if _, ok := e.stringMap[s]; !ok {
		name := fmt.Sprintf(".vstr.%d", e.stringID)
		e.stringID++
		e.stringMap[s] = name
		e.deferredStrConsts = append(e.deferredStrConsts, stringConst{name: name, value: s})
	}
	return e.emitStringRef(e.stringMap[s])
}

// emitStringRef emits a GEP instruction to get the data pointer from a
// length-prefixed string constant. Returns a register of type ptr.
func (e *Emitter) emitStringRef(constName string) string {
	reg := e.nextReg()
	e.emit("  %s = getelementptr i8, ptr @%s, i64 8", reg, constName)
	e.regTypes[reg] = "ptr"
	return reg
}

// emitStringLen reads the length from a length-prefixed string pointer.
// String layout: length is at (ptr - 8).
func (e *Emitter) emitStringLen(strPtr string) string {
	gepReg := e.nextReg()
	e.emit("  %s = getelementptr i64, ptr %s, i64 -1", gepReg, strPtr)
	lenReg := e.nextReg()
	e.emit("  %s = load i64, ptr %s", lenReg, gepReg)
	e.regTypes[lenReg] = "i64"
	return lenReg
}

// emitWrapCString wraps a raw C-string (from LLVM APIs, __vela_i64_to_string etc.)
// into a length-prefixed Vela string. Calls strlen, then allocates {i64 len, [N+1 x i8] data}.
func (e *Emitter) emitWrapCString(cstrPtr string) string {
	lenReg := e.nextReg()
	e.emit("  %s = call i64 @strlen(ptr %s)", lenReg, cstrPtr)
	// Allocate 8 (length) + len + 1 (null terminator)
	allocSize := e.nextReg()
	e.emit("  %s = add i64 %s, 9", allocSize, lenReg)
	allocReg := e.nextReg()
	e.emit("  %s = call ptr @malloc(i64 %s)", allocReg, allocSize)
	// Store length at start of allocation
	e.emit("  store i64 %s, ptr %s", lenReg, allocReg)
	// Data starts at offset 8
	dataReg := e.nextReg()
	e.emit("  %s = getelementptr i8, ptr %s, i64 8", dataReg, allocReg)
	// Copy data including null terminator
	copyLen := e.nextReg()
	e.emit("  %s = add i64 %s, 1", copyLen, lenReg)
	e.emit("  call ptr @memcpy(ptr %s, ptr %s, i64 %s)", dataReg, cstrPtr, copyLen)
	e.regTypes[dataReg] = "ptr"
	return dataReg
}

// emitInterpolatedString handles a string with {expr} interpolation.
func (e *Emitter) emitInterpolatedString(s string) string {
	parts := splitInterpolation(s)
	if len(parts) == 0 {
		return e.makeStringConstant("")
	}

	var result string
	for _, part := range parts {
		var val string
		if part.isExpr {
			val = e.evaluateInterpolationExpr(part.text)
		} else {
			val = e.makeStringConstant(part.text)
		}
		if result == "" {
			result = val
		} else {
			reg := e.nextReg()
			e.emit("  %s = call ptr @__vela_string_concat(ptr %s, ptr %s)", reg, result, val)
			result = reg
		}
	}
	return result
}

// evaluateInterpolationExpr evaluates a simple expression from {expr} in strings.
// Handles: identifiers, dotted paths (a.b.c), method calls (a.b()),
// function calls with arguments (func(arg)), and arithmetic (a + b).
func (e *Emitter) evaluateInterpolationExpr(exprStr string) string {
	// Handle function calls with arguments: func_name(arg_expr)
	// Detect by looking for "identifier(" at the start where the paren isn't the last char
	if idx := strings.Index(exprStr, "("); idx > 0 {
		funcName := exprStr[:idx]
		// Only treat as a function call if funcName is a simple identifier (no dots)
		if !strings.Contains(funcName, ".") && strings.HasSuffix(exprStr, ")") {
			argStr := exprStr[idx+1 : len(exprStr)-1]
			// Recursively evaluate the argument (returns a string ptr)
			argVal := e.evaluateInterpolationExpr(argStr)
			// evaluateInterpolationExpr always returns a string (ptr) via valueToString
			argType := "ptr"
			// Emit call to the function — only register as extern if not locally defined
			mangledName := funcName
			if _, isLocal := e.funcTypes[mangledName]; !isLocal {
				e.crossModuleFuncs[mangledName] = true
				e.recordExternSig(mangledName, argType, "ptr")
			}
			reg := e.nextReg()
			e.emit("  %s = call ptr @%s(%s %s)", reg, mangledName, argType, argVal)
			e.regTypes[reg] = "ptr"
			return reg
		}
	}

	// Build a minimal AST from the expression string
	dotParts := strings.Split(exprStr, ".")
	var expr ast.Expr
	expr = &ast.Ident{Name: dotParts[0]}
	for _, part := range dotParts[1:] {
		// Check for method call: "method()" or "method(args)"
		if strings.HasSuffix(part, "()") {
			methodName := strings.TrimSuffix(part, "()")
			expr = &ast.CallExpr{
				Func: &ast.FieldExpr{X: expr, Field: methodName},
				Args: nil,
			}
		} else {
			expr = &ast.FieldExpr{X: expr, Field: part}
		}
	}

	val := e.emitExpr(expr)
	valType := e.inferExprType(expr)
	return e.valueToString(val, valType)
}

// valueToString converts a value to a VelaString pointer if it isn't one already.
// Runtime functions (__vela_i64_to_string, __vela_bool_to_string) return VelaString directly.
func (e *Emitter) valueToString(val string, valType string) string {
	if valType == "ptr" {
		return val
	}
	if valType == "i1" {
		reg := e.nextReg()
		e.emit("  %s = call ptr @__vela_bool_to_string(i1 %s)", reg, val)
		return reg
	}
	val = e.emitCoerce(val, valType, "i64")
	reg := e.nextReg()
	e.emit("  %s = call ptr @__vela_i64_to_string(i64 %s)", reg, val)
	return reg
}

// llvmZero returns the appropriate zero/null constant for an LLVM type.
func llvmZero(llType string) string {
	switch llType {
	case "ptr":
		return "null"
	case "double":
		return "0.0"
	case "void":
		return "" // should not be used
	default:
		return "0"
	}
}

func (e *Emitter) exprName(expr ast.Expr) string {
	if id, ok := expr.(*ast.Ident); ok {
		return id.Name
	}
	return ""
}

// --- Type Inference ---

// inferExprType returns the LLVM type for an expression based on its AST shape
// and scope info. Used for call argument typing.
func (e *Emitter) inferExprType(expr ast.Expr) string {
	switch expr := expr.(type) {
	case *ast.IntLit:
		return "i64"
	case *ast.FloatLit:
		return "double"
	case *ast.BoolLit:
		return "i1"
	case *ast.StringLit:
		return "ptr"
	case *ast.Ident:
		if v, ok := e.scope.lookup(expr.Name); ok {
			return v.llType
		}
		return "i64"
	case *ast.UnaryExpr:
		if expr.Op == token.Not {
			return "i1"
		}
		if expr.Op == token.Star {
			// Dereference always produces i64 (load i8 + zext to i64)
			return "i64"
		}
		return e.inferExprType(expr.X)
	case *ast.BinaryExpr:
		switch expr.Op {
		case token.Eq, token.NotEq, token.Lt, token.Gt, token.LtEq, token.GtEq,
			token.And, token.Or:
			return "i1"
		default:
			// Arithmetic: return the wider of the two operand types
			lt := e.inferExprType(expr.Left)
			rt := e.inferExprType(expr.Right)
			// String concatenation: ptr + ptr → returns ptr
			if expr.Op == token.Plus && lt == "ptr" && rt == "ptr" {
				return "ptr"
			}
			w := e.widenType(lt, rt)
			// ptr is lowered to i64 for arithmetic in emission
			if w == "ptr" {
				return "i64"
			}
			return w
		}
	case *ast.CallExpr:
		switch fn := expr.Func.(type) {
		case *ast.Ident:
			if rt, ok := e.funcTypes[fn.Name]; ok {
				return rt
			}
		case *ast.FieldExpr:
			if ident, ok := fn.X.(*ast.Ident); ok {
				isLower := len(ident.Name) > 0 && ident.Name[0] >= 'a' && ident.Name[0] <= 'z'
				if ident.Name == "self" && e.currentStruct != "" {
					if rt, ok := e.funcTypes[e.currentStruct+"."+fn.Field]; ok {
						return rt
					}
				} else if isLower {
					// UFCS: check same-file function first
					if rt, ok := e.funcTypes[fn.Field]; ok {
						return rt
					}
					// Then check type-qualified
					if typeName, ok := e.varTypes[ident.Name]; ok {
						if rt, ok := e.funcTypes[typeName+"."+fn.Field]; ok {
							return rt
						}
					}
				} else {
					if rt, ok := e.funcTypes[ident.Name+"."+fn.Field]; ok {
						return rt
					}
				}
			} else if call, ok := fn.X.(*ast.CallExpr); ok {
				if typeIdent, ok := call.Func.(*ast.Ident); ok {
					if rt, ok := e.funcTypes[typeIdent.Name+"."+fn.Field]; ok {
						return rt
					}
				}
			}
		}
		return "i64"
	case *ast.StructLiteral:
		return "ptr" // struct literals produce pointers to stack-allocated structs
	case *ast.FieldExpr:
		// Try to determine field type for struct field access
		if ident, ok := expr.X.(*ast.Ident); ok {
			var structType string
			if ident.Name == "self" && e.currentStruct != "" {
				structType = e.currentStruct
			} else if vt, ok := e.varTypes[ident.Name]; ok {
				structType = vt
			}
			// Fallback: guess struct from field name
			if structType == "" {
				structType = e.guessStructByField(expr.Field)
			}
			if structType != "" {
				if fields, ok := e.structFieldList[structType]; ok {
					for _, f := range fields {
						if f.name == expr.Field {
							return f.llType
						}
					}
				}
			}
		}
		// .ptr on any expression returns ptr
		if expr.Field == "ptr" {
			return "ptr"
		}
		// .len on any expression returns i64
		if expr.Field == "len" {
			return "i64"
		}
		return "i64"
	case *ast.IndexExpr:
		return "i64" // bootstrap: all elements are i64-sized
	default:
		return "i64"
	}
}

// --- Type Coercion ---

// intBits returns the bit width if llType is an integer type, 0 otherwise.
func intBits(llType string) int {
	switch llType {
	case "i1":
		return 1
	case "i8":
		return 8
	case "i16":
		return 16
	case "i32":
		return 32
	case "i64":
		return 64
	default:
		return 0
	}
}

// emitCoerce inserts a type conversion instruction if needed to convert val
// from srcType to dstType. Returns the (possibly new) register name.
func (e *Emitter) emitCoerce(val, srcType, dstType string) string {
	// If we have a recorded actual type for this register, use it instead
	// of the caller's srcType (which may be wrong due to inferExprType limitations).
	if actual, ok := e.regTypes[val]; ok && actual != srcType {
		srcType = actual
	}
	if srcType == dstType {
		return val
	}
	srcBits := intBits(srcType)
	dstBits := intBits(dstType)
	if srcBits > 0 && dstBits > 0 {
		reg := e.nextReg()
		if srcBits > dstBits {
			e.emit("  %s = trunc %s %s to %s", reg, srcType, val, dstType)
		} else {
			e.emit("  %s = sext %s %s to %s", reg, srcType, val, dstType)
		}
		e.regTypes[reg] = dstType
		return reg
	}
	// ptr <-> int coercions
	if srcType == "ptr" && dstBits > 0 {
		// ptrtoint only supports pointer-width integer targets; for smaller types,
		// go through i64 first then truncate.
		if dstBits < 64 {
			tmp := e.nextReg()
			e.emit("  %s = ptrtoint ptr %s to i64", tmp, val)
			e.regTypes[tmp] = "i64"
			reg := e.nextReg()
			e.emit("  %s = trunc i64 %s to %s", reg, tmp, dstType)
			e.regTypes[reg] = dstType
			return reg
		}
		reg := e.nextReg()
		e.emit("  %s = ptrtoint ptr %s to %s", reg, val, dstType)
		e.regTypes[reg] = dstType
		return reg
	}
	if dstType == "ptr" && srcBits > 0 {
		reg := e.nextReg()
		e.emit("  %s = inttoptr %s %s to ptr", reg, srcType, val)
		e.regTypes[reg] = "ptr"
		return reg
	}
	return val
}

// widenType returns the wider of two integer types, defaulting to i64 for
// non-integer or mismatched type kinds.
func (e *Emitter) widenType(a, b string) string {
	if a == b {
		return a
	}
	aBits := intBits(a)
	bBits := intBits(b)
	if aBits > 0 && bBits > 0 {
		if aBits >= bBits {
			return a
		}
		return b
	}
	// If either is ptr, use ptr
	if a == "ptr" || b == "ptr" {
		return "ptr"
	}
	// If either is double, use double
	if a == "double" || b == "double" {
		return "double"
	}
	return "i64"
}

// ensureBool coerces val to i1 if it isn't already. Used before br instructions.
func (e *Emitter) ensureBool(val string, expr ast.Expr) string {
	valType := e.inferExprType(expr)
	if valType == "i1" {
		return val
	}
	return e.emitCoerce(val, valType, "i1")
}
