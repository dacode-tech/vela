package codegen

import (
	"fmt"
	"strings"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
)

// --- Enum tag encoding helpers ---

// getEnumOrdinal returns the LLVM value (register or literal) for an enum variant's tag ordinal.
// For locally-defined enums, returns the literal ordinal. For cross-module, calls the accessor.
func (e *Emitter) getEnumOrdinal(enumName, variantName string) string {
	if variants, ok := e.enumVariants[enumName]; ok {
		if idx, ok := variants[variantName]; ok {
			return fmt.Sprintf("%d", idx)
		}
	}
	// Cross-module: call the accessor function @EnumName.VariantName()
	mangledName := enumName + "." + variantName
	reg := e.nextReg()
	e.emit("  %s = call i64 @%s()", reg, mangledName)
	e.crossModuleFuncs[mangledName] = true
	e.recordExternSig(mangledName, "", "i64")
	return reg
}

// --- Match Expression ---

// isStringMatch detects whether a match expression is matching on strings.
// We check the first non-wildcard arm's pattern: if it's a string literal, it's a string match.
func isStringMatch(expr *ast.MatchExpr) bool {
	for _, arm := range expr.Arms {
		if _, ok := arm.Pattern.(*ast.StringLit); ok {
			return true
		}
		// Skip wildcard / variable patterns
		if ident, ok := arm.Pattern.(*ast.Ident); ok && ident.Name == "_" {
			continue
		}
	}
	return false
}

// emitMatchExpr emits a match expression.
// For enum subjects: uses tag encoding (low 8 bits = tag, payload >> 8).
// For string subjects: uses strcmp for pattern comparison.
// For integer/other subjects: uses icmp eq directly.
func (e *Emitter) emitMatchExpr(expr *ast.MatchExpr) string {
	subject := e.emitExpr(expr.Subject)
	subjectType := e.inferExprType(expr.Subject)

	isStrMatch := isStringMatch(expr)

	var tagReg, payloadReg string
	if !isStrMatch {
		// Enum or integer match: coerce to i64, extract tag + payload
		subject = e.emitCoerce(subject, subjectType, "i64")
		tagReg = e.nextReg()
		e.emit("  %s = and i64 %s, 255", tagReg, subject)
		payloadReg = e.nextReg()
		e.emit("  %s = lshr i64 %s, 8", payloadReg, subject)
	} else {
		// For string match, subject must be a ptr
		subject = e.emitCoerce(subject, subjectType, "ptr")
	}

	endLabel := e.nextLabel("match.end")

	for i, arm := range expr.Arms {
		var nextLabel string
		if i < len(expr.Arms)-1 {
			nextLabel = e.nextLabel("match.next")
		} else {
			nextLabel = endLabel
		}
		armLabel := e.nextLabel("match.arm")

		switch pat := arm.Pattern.(type) {
		case *ast.CallExpr:
			// Payloaded variant: Type.Variant(binding) or Type<G>.Variant(binding)
			ordinal := e.matchPatternOrdinal(pat.Func)
			cmpReg := e.nextReg()
			e.emit("  %s = icmp eq i64 %s, %s", cmpReg, tagReg, ordinal)
			e.emit("  br i1 %s, label %%%s, label %%%s", cmpReg, armLabel, nextLabel)
			e.emit("%s:", armLabel)

			// Bind payload to pattern variable
			saved := e.scope
			e.scope = newScope(saved)
			if len(pat.Args) > 0 {
				if ident, ok := pat.Args[0].(*ast.Ident); ok {
					bindAddr := e.nextReg()
					e.emit("  %s = alloca i64", bindAddr)
					e.emit("  store i64 %s, ptr %s", payloadReg, bindAddr)
					e.scope.vars[ident.Name] = localVar{reg: bindAddr, llType: "i64", mutable: false}
					// Track the Vela type for the binding. Use the variant name as the type,
					// but map through resolveStructName to get the actual struct name.
					// e.g. TypeExpr.Named(n) → n is of type "NamedTypeExpr" (not "Named").
					// Skip generic wrappers: Some/None/Ok/Err don't map to real structs.
					if fe, ok := pat.Func.(*ast.FieldExpr); ok {
						variantName := fe.Field
						switch variantName {
						case "Some", "None", "Ok", "Err":
							// Generic wrapper — don't set varType; rely on field-level heuristics
							delete(e.varTypes, ident.Name)
						default:
							// Try qualified key first (e.g., "Expr.Slice" → "SliceExpr")
							var enumName string
							if receiver, ok := fe.X.(*ast.Ident); ok {
								enumName = receiver.Name
							}
							resolved := e.resolveStructName(variantName)
							if enumName != "" {
								qualKey := enumName + "." + variantName
								if mapped, ok := e.variantStructMap[qualKey]; ok {
									resolved = mapped
								}
							}
							e.varTypes[ident.Name] = resolved
						}
					}
				}
			}
			e.emitMatchArmBody(arm)
			e.emit("  br label %%%s", endLabel)
			e.scope = saved

		case *ast.FieldExpr:
			// Nullary variant: Type.Variant or enum field comparison
			ordinal := e.getEnumOrdinalFromField(pat)
			cmpReg := e.nextReg()
			e.emit("  %s = icmp eq i64 %s, %s", cmpReg, tagReg, ordinal)
			e.emit("  br i1 %s, label %%%s, label %%%s", cmpReg, armLabel, nextLabel)
			e.emit("%s:", armLabel)
			e.emitMatchArmBody(arm)
			e.emit("  br label %%%s", endLabel)

		case *ast.StringLit:
			// String literal pattern: use strcmp
			patVal := e.emitExpr(arm.Pattern) // emits @.str.N
			cmpResult := e.nextReg()
			e.emit("  %s = call i32 @strcmp(ptr %s, ptr %s)", cmpResult, subject, patVal)
			cmpReg := e.nextReg()
			e.emit("  %s = icmp eq i32 %s, 0", cmpReg, cmpResult)
			e.emit("  br i1 %s, label %%%s, label %%%s", cmpReg, armLabel, nextLabel)
			e.emit("%s:", armLabel)
			e.emitMatchArmBody(arm)
			e.emit("  br label %%%s", endLabel)

		case *ast.Ident:
			if pat.Name == "_" {
				// Wildcard — unconditional match
				e.emit("  br label %%%s", armLabel)
				e.emit("%s:", armLabel)
				e.emitMatchArmBody(arm)
				e.emit("  br label %%%s", endLabel)
			} else {
				// Variable binding — captures entire subject value
				saved := e.scope
				e.scope = newScope(saved)
				e.emit("  br label %%%s", armLabel)
				e.emit("%s:", armLabel)
				bindAddr := e.nextReg()
				bindType := "i64"
				if isStrMatch {
					bindType = "ptr"
				}
				e.emit("  %s = alloca %s", bindAddr, bindType)
				e.emit("  store %s %s, ptr %s", bindType, subject, bindAddr)
				e.scope.vars[pat.Name] = localVar{reg: bindAddr, llType: bindType, mutable: false}
				e.emitMatchArmBody(arm)
				e.emit("  br label %%%s", endLabel)
				e.scope = saved
			}

		default:
			// Literal pattern — compare subject directly against pattern value
			patVal := e.emitExpr(arm.Pattern)
			cmpReg := e.nextReg()
			e.emit("  %s = icmp eq i64 %s, %s", cmpReg, subject, patVal)
			e.emit("  br i1 %s, label %%%s, label %%%s", cmpReg, armLabel, nextLabel)
			e.emit("%s:", armLabel)
			e.emitMatchArmBody(arm)
			e.emit("  br label %%%s", endLabel)
		}

		if i < len(expr.Arms)-1 {
			e.emit("%s:", nextLabel)
		}
	}

	e.emit("%s:", endLabel)
	return "0"
}

// matchPatternOrdinal gets the enum ordinal from a match pattern's function expression.
// Handles: FieldExpr (Type.Variant), CallExpr with generic (Type<G>.Variant via inner call).
func (e *Emitter) matchPatternOrdinal(funcExpr ast.Expr) string {
	switch fn := funcExpr.(type) {
	case *ast.FieldExpr:
		return e.getEnumOrdinalFromField(fn)
	default:
		return "0"
	}
}

// getEnumOrdinalFromField extracts enum ordinal from a FieldExpr like Type.Variant.
func (e *Emitter) getEnumOrdinalFromField(f *ast.FieldExpr) string {
	switch x := f.X.(type) {
	case *ast.Ident:
		return e.getEnumOrdinal(x.Name, f.Field)
	case *ast.CallExpr:
		// Generic: Type<Args>.Variant → extract base type name
		if ident, ok := x.Func.(*ast.Ident); ok {
			return e.getEnumOrdinal(ident.Name, f.Field)
		}
	}
	return "0"
}

// emitMatchArmBody emits the body of a match arm (Block or expression).
func (e *Emitter) emitMatchArmBody(arm ast.MatchArm) {
	switch body := arm.Body.(type) {
	case *ast.Block:
		e.emitBlock(body, e.curRetType)
	case ast.Expr:
		e.emitExpr(body)
	}
}

// --- Compound Expression Emission (field access, if, propagate, fallback, struct literal) ---

// guessStructByField returns the struct type name that contains a field with the given name.
// If exactly one local struct has the field, returns it. Otherwise returns "".
// This is a bootstrap heuristic for variables without explicit type tracking.
func (e *Emitter) guessStructByField(fieldName string) string {
	var match string
	count := 0
	for structName, fields := range e.structFieldList {
		for _, f := range fields {
			if f.name == fieldName {
				match = structName
				count++
				break
			}
		}
	}
	if count == 1 {
		return match
	}
	return ""
}

func (e *Emitter) emitFieldExpr(expr *ast.FieldExpr) string {
	// Field access: expr.field
	// Handle Option<T>.None, Result<T,E>.Err, etc. — enum variant without args
	if call, ok := expr.X.(*ast.CallExpr); ok {
		if _, ok := call.Func.(*ast.Ident); ok {
			// This is Type<Args>.Variant — return 0 for nullary variants like None
			return "0"
		}
	}

	// --- Enum variant access: EnumType.Variant → ordinal integer ---
	if ident, ok := expr.X.(*ast.Ident); ok {
		// Check locally-defined enums first
		if variants, ok := e.enumVariants[ident.Name]; ok {
			if idx, ok := variants[expr.Field]; ok {
				return fmt.Sprintf("%d", idx)
			}
		}
		// Cross-module enum: uppercase type name, not a known struct or local variable
		if len(ident.Name) > 0 && ident.Name[0] >= 'A' && ident.Name[0] <= 'Z' {
			_, isStruct := e.structFieldList[ident.Name]
			_, isLocal := e.scope.lookup(ident.Name)
			if !isStruct && !isLocal {
				// Treat as cross-module enum variant: call @EnumName.Variant()
				mangledName := ident.Name + "." + expr.Field
				e.crossModuleFuncs[mangledName] = true
				e.recordExternSig(mangledName, "", "i64")
				reg := e.nextReg()
				e.emit("  %s = call i64 @%s()", reg, mangledName)
				return reg
			}
		}
	}

	// --- Struct field access via GEP ---
	if ident, ok := expr.X.(*ast.Ident); ok {
		// Determine the struct type of the receiver
		var structType string
		if ident.Name == "self" && e.currentStruct != "" {
			structType = e.currentStruct
		} else if vt, ok := e.varTypes[ident.Name]; ok {
			structType = vt
		}

		// If struct type still unknown, guess from field name:
		// find which known struct has a field with this name.
		if structType == "" {
			structType = e.guessStructByField(expr.Field)
		}

		// Special case: string.ptr = identity (strings are ptrs)
		if expr.Field == "ptr" {
			v, ok := e.scope.lookup(ident.Name)
			if ok {
				reg := e.nextReg()
				e.emit("  %s = load %s, ptr %s", reg, v.llType, v.reg)
				e.regTypes[reg] = v.llType
				return reg
			}
		}
		// Special case: string.len / slice.len = call strlen
		if expr.Field == "len" {
			v, ok := e.scope.lookup(ident.Name)
			if ok {
				ptrReg := e.nextReg()
				e.emit("  %s = load %s, ptr %s", ptrReg, v.llType, v.reg)
				if v.llType != "ptr" {
					tmp := e.nextReg()
					e.emit("  %s = inttoptr %s %s to ptr", tmp, v.llType, ptrReg)
					ptrReg = tmp
				}
				lenReg := e.nextReg()
				e.emit("  %s = call i64 @strlen(ptr %s)", lenReg, ptrReg)
				e.regTypes[lenReg] = "i64"
				return lenReg
			}
		}

		// Struct field access with GEP
		if structType != "" {
			if fields, ok := e.structFieldList[structType]; ok {
				for _, f := range fields {
					if f.name == expr.Field {
						v, ok := e.scope.lookup(ident.Name)
						if ok {
							var structPtr string
							if v.llType == "ptr" {
								// Variable stores a pointer to the struct — load it
								structPtr = e.nextReg()
								e.emit("  %s = load ptr, ptr %s", structPtr, v.reg)
							} else if intBits(v.llType) > 0 {
								// Variable stores an int that's really a struct pointer (from ?? unwrap)
								tmp := e.nextReg()
								e.emit("  %s = load %s, ptr %s", tmp, v.llType, v.reg)
								structPtr = e.nextReg()
								e.emit("  %s = inttoptr %s %s to ptr", structPtr, v.llType, tmp)
							} else {
								// Direct alloca of struct type — use register directly
								structPtr = v.reg
							}
							gepReg := e.nextReg()
							e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, structType, structPtr, f.index)
							loadReg := e.nextReg()
							e.emit("  %s = load %s, ptr %s", loadReg, f.llType, gepReg)
							e.regTypes[loadReg] = f.llType
							return loadReg
						}
					}
				}
			} else {
				// Cross-module struct field access: call @StructName.__field_get_fieldName()
				getterName := structType + ".__field_get_" + expr.Field
				v, ok := e.scope.lookup(ident.Name)
				if ok {
					val := e.nextReg()
					e.emit("  %s = load %s, ptr %s", val, v.llType, v.reg)
					selfArg := val
					if v.llType == "ptr" {
						selfArg = e.nextReg()
						e.emit("  %s = ptrtoint ptr %s to i64", selfArg, val)
					}
					rType := "i64"
					if rt, ok := e.funcTypes[getterName]; ok {
						rType = rt
					}
					e.crossModuleFuncs[getterName] = true
					e.recordExternSig(getterName, "i64 "+selfArg, rType)
					reg := e.nextReg()
					e.emit("  %s = call %s @%s(i64 %s)", reg, rType, getterName, selfArg)
					e.regTypes[reg] = rType
					return reg
				}
			}
		}

		// Fallback for variables without known struct type (e.g., match payload bindings):
		// Load the value and call cross-module field getter if appropriate.
		if structType == "" {
			v, ok := e.scope.lookup(ident.Name)
			if ok {
				val := e.nextReg()
				e.emit("  %s = load %s, ptr %s", val, v.llType, v.reg)
				e.regTypes[val] = v.llType
				return val
			}
		}
	}

	// Non-Ident receiver: handle .ptr / .len on expression results
	// (e.g. parts[i].len, some_call().ptr, etc.)
	if _, isIdent := expr.X.(*ast.Ident); !isIdent {
		val := e.emitExpr(expr.X)
		valType := e.inferExprType(expr.X)
		if expr.Field == "ptr" {
			// .ptr on a value that's already a ptr → return as-is
			if valType == "ptr" {
				return val
			}
			// inttoptr if needed
			reg := e.nextReg()
			e.emit("  %s = inttoptr %s %s to ptr", reg, valType, val)
			e.regTypes[reg] = "ptr"
			return reg
		}
		if expr.Field == "len" {
			// .len → call strlen on ptr
			var ptrReg string
			if valType == "ptr" {
				ptrReg = val
			} else {
				ptrReg = e.nextReg()
				e.emit("  %s = inttoptr %s %s to ptr", ptrReg, valType, val)
			}
			lenReg := e.nextReg()
			e.emit("  %s = call i64 @strlen(ptr %s)", lenReg, ptrReg)
			e.regTypes[lenReg] = "i64"
			return lenReg
		}
		// Struct field access on method/call return value
		// e.g. self.cur().kind, some_func().field
		if call, ok := expr.X.(*ast.CallExpr); ok {
			var calledFunc string
			if fieldFunc, ok := call.Func.(*ast.FieldExpr); ok {
				if ident, ok := fieldFunc.X.(*ast.Ident); ok {
					if ident.Name == "self" && e.currentStruct != "" {
						calledFunc = e.currentStruct + "." + fieldFunc.Field
					} else if vt, ok := e.varTypes[ident.Name]; ok {
						calledFunc = vt + "." + fieldFunc.Field
					} else {
						calledFunc = ident.Name + "." + fieldFunc.Field
					}
				}
			} else if ident, ok := call.Func.(*ast.Ident); ok {
				calledFunc = ident.Name
			}
			if retTypeName, ok := e.funcRetTypeNames[calledFunc]; ok {
				// val is a heap ptr to a struct of type retTypeName
				if fields, ok := e.structFieldList[retTypeName]; ok {
					// Local struct — GEP
					for _, f := range fields {
						if f.name == expr.Field {
							var structPtr string
							if valType == "ptr" {
								structPtr = val
							} else {
								structPtr = e.nextReg()
								e.emit("  %s = inttoptr %s %s to ptr", structPtr, valType, val)
							}
							gepReg := e.nextReg()
							e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, retTypeName, structPtr, f.index)
							loadReg := e.nextReg()
							e.emit("  %s = load %s, ptr %s", loadReg, f.llType, gepReg)
							e.regTypes[loadReg] = f.llType
							return loadReg
						}
					}
				} else {
					// Cross-module struct — use getter function
					getterName := retTypeName + ".__field_get_" + expr.Field
					var selfArg string
					if valType == "ptr" {
						selfArg = e.nextReg()
						e.emit("  %s = ptrtoint ptr %s to i64", selfArg, val)
					} else {
						selfArg = val
					}
					rType := "i64"
					if rt, ok := e.funcTypes[getterName]; ok {
						rType = rt
					}
					e.crossModuleFuncs[getterName] = true
					e.recordExternSig(getterName, "i64 "+selfArg, rType)
					reg := e.nextReg()
					e.emit("  %s = call %s @%s(i64 %s)", reg, rType, getterName, selfArg)
					e.regTypes[reg] = rType
					return reg
				}
			}
		}
		// Unknown field on non-Ident receiver: coerce to i64 for consistency
		if valType == "ptr" {
			reg := e.nextReg()
			e.emit("  %s = ptrtoint ptr %s to i64", reg, val)
			e.regTypes[reg] = "i64"
			return reg
		}
		return val
	}

	// Fallback: emit sub-expression (module-qualified identifiers, etc.)
	// Coerce to i64 for consistency with inferExprType default
	val := e.emitExpr(expr.X)
	valType := e.inferExprType(expr.X)
	if valType == "ptr" {
		reg := e.nextReg()
		e.emit("  %s = ptrtoint ptr %s to i64", reg, val)
		return reg
	}
	return val
}

func (e *Emitter) emitIfExpr(expr *ast.IfExpr) string {
	cond := e.emitExpr(expr.Cond)
	cond = e.ensureBool(cond, expr.Cond)
	thenLabel := e.nextLabel("if.then")
	elseLabel := e.nextLabel("if.else")
	endLabel := e.nextLabel("if.end")

	if expr.Else != nil {
		e.emit("  br i1 %s, label %%%s, label %%%s", cond, thenLabel, elseLabel)
	} else {
		e.emit("  br i1 %s, label %%%s, label %%%s", cond, thenLabel, endLabel)
	}

	e.emit("%s:", thenLabel)
	e.emitBlock(expr.Then, e.curRetType)
	e.emit("  br label %%%s", endLabel)

	if expr.Else != nil {
		e.emit("%s:", elseLabel)
		switch el := expr.Else.(type) {
		case *ast.Block:
			e.emitBlock(el, e.curRetType)
		case *ast.IfExpr:
			e.emitIfExpr(el)
		}
		e.emit("  br label %%%s", endLabel)
	}

	e.emit("%s:", endLabel)
	return "0"
}

func (e *Emitter) emitPropagateExpr(expr *ast.PropagateExpr) string {
	val := e.emitExpr(expr.X)
	// Bootstrap ?? : error-check + early return on error
	// In bootstrap codegen: Ok(struct) → 0, Err(string_ptr) → non-zero
	// So non-zero = error
	cmp := e.nextReg()
	okLabel := e.nextLabel("prop.ok")
	errLabel := e.nextLabel("prop.err")
	// Convert value to comparable form
	cmpVal := val
	if strings.HasPrefix(val, "ptr ") {
		tmp := e.nextReg()
		e.emit("  %s = ptrtoint %s to i64", tmp, val)
		cmpVal = tmp
	}
	e.emit("  %s = icmp ne i64 %s, 0", cmp, cmpVal)
	e.emit("  br i1 %s, label %%%s, label %%%s", cmp, errLabel, okLabel)
	e.emit("%s:", errLabel)
	if e.curRetType == "void" {
		e.emit("  ret void")
	} else {
		e.emit("  ret %s %s", e.curRetType, llvmZero(e.curRetType))
	}
	e.emit("%s:", okLabel)
	return val
}

func (e *Emitter) emitFallbackExpr(expr *ast.FallbackExpr) string {
	val := e.emitExpr(expr.X)
	// Bootstrap ?? { block } : error-check, fallback block on error
	// In bootstrap codegen: Ok(struct) → 0, Err(string_ptr) → non-zero
	// So non-zero = error
	cmp := e.nextReg()
	okLabel := e.nextLabel("fb.ok")
	errLabel := e.nextLabel("fb.err")
	cmpVal := val
	if strings.HasPrefix(val, "ptr ") {
		tmp := e.nextReg()
		e.emit("  %s = ptrtoint %s to i64", tmp, val)
		cmpVal = tmp
	}
	e.emit("  %s = icmp ne i64 %s, 0", cmp, cmpVal)
	e.emit("  br i1 %s, label %%%s, label %%%s", cmp, errLabel, okLabel)
	e.emit("%s:", errLabel)
	// Emit the fallback block (typically contains eprintln + exit)
	if block, ok := expr.Default.(*ast.Block); ok {
		e.emitBlock(block, e.curRetType)
	} else {
		e.emitExpr(expr.Default)
	}
	// If fallback block doesn't terminate (no exit/return), branch to ok
	e.emit("  br label %%%s", okLabel)
	e.emit("%s:", okLabel)
	return val
}

func (e *Emitter) emitStructLiteral(expr *ast.StructLiteral) string {
	// Special case: string{ ptr: X, len: Y } → __vela_string_from_ptr_len(X, Y)
	// In C-string mode, strings are just ptr; struct literals constructing strings
	// need to allocate a new null-terminated C string from source pointer + length.
	if expr.TypeName == "string" {
		var ptrVal, lenVal string
		for _, init := range expr.Fields {
			v := e.emitExpr(init.Value)
			if init.Name == "ptr" {
				ptrVal = v
			} else if init.Name == "len" {
				lenVal = v
			}
		}
		if ptrVal == "" {
			ptrVal = "null"
		}
		if lenVal == "" {
			lenVal = "0"
		}
		// Coerce ptr field to ptr type (may be i64 from pointer arithmetic)
		ptrType := "ptr"
		if rt, ok := e.regTypes[ptrVal]; ok {
			ptrType = rt
		} else if !strings.HasPrefix(ptrVal, "@") && ptrVal != "null" {
			ptrType = "i64" // default assumption for computed values
		}
		if ptrType != "ptr" {
			tmp := e.nextReg()
			e.emit("  %s = inttoptr %s %s to ptr", tmp, ptrType, ptrVal)
			ptrVal = tmp
		}
		e.crossModuleFuncs["__vela_string_from_ptr_len"] = true
		e.recordExternSig("__vela_string_from_ptr_len", "ptr "+ptrVal+", i64 "+lenVal, "ptr")
		result := e.nextReg()
		e.emit("  %s = call ptr @__vela_string_from_ptr_len(ptr %s, i64 %s)", result, ptrVal, lenVal)
		e.regTypes[result] = "ptr"
		return result
	}

	// Struct literal: Type { field: value, ... }
	if fields, ok := e.structFieldList[expr.TypeName]; ok {
		// Calculate struct size for heap allocation, accounting for LLVM alignment padding.
		// Each field is aligned to its natural alignment within the struct, so we track the
		// running offset to match LLVM's struct layout exactly.
		structSize := 0
		for _, f := range fields {
			var fieldAlign, fieldSize int
			switch f.llType {
			case "i1":
				fieldAlign, fieldSize = 1, 1
			case "i8":
				fieldAlign, fieldSize = 1, 1
			case "i16":
				fieldAlign, fieldSize = 2, 2
			case "i32":
				fieldAlign, fieldSize = 4, 4
			default:
				fieldAlign, fieldSize = 8, 8
			}
			// Align offset to field's natural alignment
			if rem := structSize % fieldAlign; rem != 0 {
				structSize += fieldAlign - rem
			}
			structSize += fieldSize
		}
		// Round up to 8-byte alignment, minimum 8
		structSize = (structSize + 7) & ^7
		if structSize < 8 {
			structSize = 8
		}
		// Heap-allocate the struct to prevent dangling stack pointers
		// when the struct's address is returned from a function.
		allocReg := e.nextReg()
		e.emit("  %s = call ptr @malloc(i64 %d)", allocReg, structSize)
		for _, init := range expr.Fields {
			for _, f := range fields {
				if f.name == init.Name {
					val := e.emitExpr(init.Value)
					valType := e.inferExprType(init.Value)
					val = e.emitCoerce(val, valType, f.llType)
					gepReg := e.nextReg()
					e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, expr.TypeName, allocReg, f.index)
					e.emit("  store %s %s, ptr %s", f.llType, val, gepReg)
					break
				}
			}
		}
		return allocReg
	}
	// Cross-module struct literal: allocate memory and store fields at known offsets.
	// In the bootstrap uniform representation, all fields are 8 bytes (i64 or ptr).
	numFields := len(expr.Fields)
	if numFields == 0 {
		numFields = 1
	}
	structSize := numFields * 8
	allocReg := e.nextReg()
	e.emit("  %s = call ptr @malloc(i64 %d)", allocReg, structSize)
	e.emit("  call void @llvm.memset.p0.i64(ptr %s, i8 0, i64 %d, i1 false)", allocReg, structSize)
	// Store each field value at its offset (field index * 8 bytes).
	// Field order matches the struct literal order, which must match the declaration order.
	for i, f := range expr.Fields {
		val := e.emitExpr(f.Value)
		valType := "i64"
		if rt, ok := e.regTypes[val]; ok {
			valType = rt
		} else if strings.HasPrefix(val, "@") || val == "null" {
			valType = "ptr"
		}
		gepReg := e.nextReg()
		if valType == "ptr" {
			// Store as ptr at offset i*8 (using i8-based GEP for raw offset)
			e.emit("  %s = getelementptr i8, ptr %s, i64 %d", gepReg, allocReg, i*8)
			e.emit("  store ptr %s, ptr %s", val, gepReg)
		} else {
			// Store as i64 at offset i*8
			// If value is i1 (bool), zero-extend to i64 first
			if valType == "i1" {
				extReg := e.nextReg()
				e.emit("  %s = zext i1 %s to i64", extReg, val)
				val = extReg
				valType = "i64"
			}
			e.emit("  %s = getelementptr i8, ptr %s, i64 %d", gepReg, allocReg, i*8)
			e.emit("  store i64 %s, ptr %s", val, gepReg)
		}
	}
	e.regTypes[allocReg] = "ptr"
	return allocReg
}
