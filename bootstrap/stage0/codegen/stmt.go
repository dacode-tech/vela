package codegen

import (
	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

func (e *Emitter) emitBlock(b *ast.Block, retType string) {
	if b == nil {
		return
	}
	for _, s := range b.Stmts {
		e.emitStmt(s, retType)
	}
}

// --- Statement Emission ---

func (e *Emitter) emitStmt(s ast.Stmt, retType string) {
	switch s := s.(type) {
	case *ast.ReturnStmt:
		if s.Value != nil {
			val := e.emitExpr(s.Value)
			valType := e.inferExprType(s.Value)
			val = e.emitCoerce(val, valType, retType)
			e.emit("  ret %s %s", retType, val)
		} else {
			e.emit("  ret void")
		}

	case *ast.VarDecl:
		llType := "i64"
		if s.Type != nil {
			llType = velaTypeExprToLLVM(s.Type)
		} else if s.Value != nil {
			llType = e.inferExprType(s.Value)
		}
		reg := e.nextReg()
		e.emit("  %s = alloca %s", reg, llType)
		if s.Value != nil {
			val := e.emitExpr(s.Value)
			val = e.emitCoerce(val, e.inferExprType(s.Value), llType)
			e.emit("  store %s %s, ptr %s", llType, val, reg)
		}
		e.scope.vars[s.Name] = localVar{reg: reg, llType: llType, mutable: true}
		// Track variable type for UFCS resolution
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			} else {
				e.resolveCallRetType(s.Name, s.Value)
			}
		}

	case *ast.ConstDecl:
		llType := "i64"
		if s.Type != nil {
			llType = velaTypeExprToLLVM(s.Type)
		} else if s.Value != nil {
			llType = e.inferExprType(s.Value)
		}
		val := e.emitExpr(s.Value)
		val = e.emitCoerce(val, e.inferExprType(s.Value), llType)
		reg := e.nextReg()
		e.emit("  %s = alloca %s", reg, llType)
		e.emit("  store %s %s, ptr %s", llType, val, reg)
		e.scope.vars[s.Name] = localVar{reg: reg, llType: llType, mutable: false}
		// Track variable type for UFCS resolution
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			} else {
				e.resolveCallRetType(s.Name, s.Value)
			}
		}

	case *ast.AssignStmt:
		// Handle pointer dereference assignment: *(ptr + offset) = val
		if unary, ok := s.Target.(*ast.UnaryExpr); ok && unary.Op == token.Star {
			ptrVal := e.emitExpr(unary.X)
			ptrValType := e.inferExprType(unary.X)
			val := e.emitExpr(s.Value)
			valType := e.inferExprType(s.Value)
			// If inner expression is already ptr, use directly; otherwise inttoptr
			var ptrReg string
			if ptrValType == "ptr" {
				ptrReg = ptrVal
			} else {
				ptrReg = e.nextReg()
				e.emit("  %s = inttoptr i64 %s to ptr", ptrReg, ptrVal)
			}
			// Use the value's actual type for the store.
			// i64 values (List elements, integers) → store i64.
			// i8/u8 (byte buffers) → store i8.
			storeType := valType
			if storeType == "" || storeType == "ptr" {
				storeType = "i64"
			}
			val = e.emitCoerce(val, valType, storeType)
			e.emit("  store %s %s, ptr %s", storeType, val, ptrReg)
			return
		}
		// Handle index assignment: data[idx] = value, data[idx] += value
		if idxExpr, ok := s.Target.(*ast.IndexExpr); ok {
			base := e.emitExpr(idxExpr.X)
			baseType := e.inferExprType(idxExpr.X)
			idx := e.emitExpr(idxExpr.Index)
			idxType := e.inferExprType(idxExpr.Index)
			val := e.emitExpr(s.Value)
			valType := e.inferExprType(s.Value)
			// Coerce base to ptr
			var basePtr string
			if baseType == "ptr" {
				basePtr = base
			} else {
				basePtr = e.nextReg()
				e.emit("  %s = inttoptr %s %s to ptr", basePtr, baseType, base)
			}
			idx = e.emitCoerce(idx, idxType, "i64")
			// Element-level GEP (i64 elements in bootstrap)
			gepReg := e.nextReg()
			e.emit("  %s = getelementptr i64, ptr %s, i64 %s", gepReg, basePtr, idx)
			elemType := "i64"
			val = e.emitCoerce(val, valType, elemType)
			if s.Op == token.Assign {
				e.emit("  store %s %s, ptr %s", elemType, val, gepReg)
			} else {
				cur := e.nextReg()
				e.emit("  %s = load %s, ptr %s", cur, elemType, gepReg)
				res := e.nextReg()
				switch s.Op {
				case token.PlusEq:
					e.emit("  %s = add %s %s, %s", res, elemType, cur, val)
				case token.MinusEq:
					e.emit("  %s = sub %s %s, %s", res, elemType, cur, val)
				case token.StarEq:
					e.emit("  %s = mul %s %s, %s", res, elemType, cur, val)
				case token.SlashEq:
					e.emit("  %s = sdiv %s %s, %s", res, elemType, cur, val)
				case token.PercentEq:
					e.emit("  %s = srem %s %s, %s", res, elemType, cur, val)
				case token.AmpEq:
					e.emit("  %s = and %s %s, %s", res, elemType, cur, val)
				case token.PipeEq:
					e.emit("  %s = or %s %s, %s", res, elemType, cur, val)
				case token.CaretEq:
					e.emit("  %s = xor %s %s, %s", res, elemType, cur, val)
				case token.ShlEq:
					e.emit("  %s = shl %s %s, %s", res, elemType, cur, val)
				case token.ShrEq:
					e.emit("  %s = ashr %s %s, %s", res, elemType, cur, val)
				default:
					e.emit("  %s = add %s %s, %s", res, elemType, cur, val)
				}
				e.emit("  store %s %s, ptr %s", elemType, res, gepReg)
			}
			return
		}
		// Handle struct field assignment: self.field = value, obj.field = value
		if fieldExpr, ok := s.Target.(*ast.FieldExpr); ok {
			e.emitFieldAssign(fieldExpr, s.Op, s.Value)
			return
		}
		v, ok := e.scope.lookup(e.exprName(s.Target))
		if !ok {
			return
		}
		val := e.emitExpr(s.Value)
		if s.Op == token.Assign {
			valType := e.inferExprType(s.Value)
			val = e.emitCoerce(val, valType, v.llType)
			e.emit("  store %s %s, ptr %s", v.llType, val, v.reg)
		} else {
			cur := e.nextReg()
			e.emit("  %s = load %s, ptr %s", cur, v.llType, v.reg)
			// Coerce RHS value to the variable's type for compound ops
			valType := e.inferExprType(s.Value)
			val = e.emitCoerce(val, valType, v.llType)
			res := e.nextReg()
			switch s.Op {
			case token.PlusEq:
				e.emit("  %s = add %s %s, %s", res, v.llType, cur, val)
			case token.MinusEq:
				e.emit("  %s = sub %s %s, %s", res, v.llType, cur, val)
			case token.StarEq:
				e.emit("  %s = mul %s %s, %s", res, v.llType, cur, val)
			case token.SlashEq:
				e.emit("  %s = sdiv %s %s, %s", res, v.llType, cur, val)
			case token.PercentEq:
				e.emit("  %s = srem %s %s, %s", res, v.llType, cur, val)
			case token.AmpEq:
				e.emit("  %s = and %s %s, %s", res, v.llType, cur, val)
			case token.PipeEq:
				e.emit("  %s = or %s %s, %s", res, v.llType, cur, val)
			case token.CaretEq:
				e.emit("  %s = xor %s %s, %s", res, v.llType, cur, val)
			case token.ShlEq:
				e.emit("  %s = shl %s %s, %s", res, v.llType, cur, val)
			case token.ShrEq:
				e.emit("  %s = ashr %s %s, %s", res, v.llType, cur, val)
			default:
				e.emit("  %s = add %s %s, %s", res, v.llType, cur, val)
			}
			e.emit("  store %s %s, ptr %s", v.llType, res, v.reg)
		}

	case *ast.ExprStmt:
		e.emitExpr(s.X)

	case *ast.ForStmt:
		if s.Cond != nil {
			e.emitWhileLoop(s, retType)
		} else if s.Range != nil {
			e.emitForRange(s, retType)
		} else if s.Iter != nil {
			e.emitForIn(s, retType)
		} else {
			// infinite loop
			loopLabel := e.nextLabel("loop")
			endLabel := e.nextLabel("loop.end")
			e.breakLabels = append(e.breakLabels, endLabel)
			e.continueLabels = append(e.continueLabels, loopLabel)
			e.emit("  br label %%%s", loopLabel)
			e.emit("%s:", loopLabel)
			e.emitBlock(s.Body, retType)
			e.emit("  br label %%%s", loopLabel)
			e.emit("%s:", endLabel)
			e.breakLabels = e.breakLabels[:len(e.breakLabels)-1]
			e.continueLabels = e.continueLabels[:len(e.continueLabels)-1]
		}

	case *ast.BreakStmt:
		if len(e.breakLabels) > 0 {
			e.emit("  br label %%%s", e.breakLabels[len(e.breakLabels)-1])
		}

	case *ast.DeferStmt:
		// For bootstrap, emit as a regular call at point of defer (simplified)
		e.emitExpr(s.Call)

	case *ast.ErrdeferStmt:
		// For bootstrap, emit as a regular call (simplified errdefer)
		e.emitExpr(s.Call)

	case *ast.ContinueStmt:
		if len(e.continueLabels) > 0 {
			e.emit("  br label %%%s", e.continueLabels[len(e.continueLabels)-1])
		}
	}
}

func (e *Emitter) emitWhileLoop(s *ast.ForStmt, retType string) {
	condLabel := e.nextLabel("loop.cond")
	bodyLabel := e.nextLabel("loop.body")
	endLabel := e.nextLabel("loop.end")
	e.breakLabels = append(e.breakLabels, endLabel)
	e.continueLabels = append(e.continueLabels, condLabel)

	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", condLabel)
	cond := e.emitExpr(s.Cond)
	cond = e.ensureBool(cond, s.Cond)
	e.emit("  br i1 %s, label %%%s, label %%%s", cond, bodyLabel, endLabel)
	e.emit("%s:", bodyLabel)
	e.emitBlock(s.Body, retType)
	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", endLabel)
	e.breakLabels = e.breakLabels[:len(e.breakLabels)-1]
	e.continueLabels = e.continueLabels[:len(e.continueLabels)-1]
}

func (e *Emitter) emitForRange(s *ast.ForStmt, retType string) {
	// Allocate loop variable
	iReg := e.nextReg()
	e.emit("  %s = alloca i64", iReg)
	startVal := e.emitExpr(s.Range.Start)
	e.emit("  store i64 %s, ptr %s", startVal, iReg)

	saved := e.scope
	e.scope = newScope(saved)
	e.scope.vars[s.Range.Name] = localVar{reg: iReg, llType: "i64", mutable: true}

	condLabel := e.nextLabel("range.cond")
	bodyLabel := e.nextLabel("range.body")
	endLabel := e.nextLabel("range.end")
	e.breakLabels = append(e.breakLabels, endLabel)
	e.continueLabels = append(e.continueLabels, condLabel)

	endVal := e.emitExpr(s.Range.End)

	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", condLabel)
	cur := e.nextReg()
	e.emit("  %s = load i64, ptr %s", cur, iReg)
	cmp := e.nextReg()
	if s.Range.Inclusive {
		e.emit("  %s = icmp sle i64 %s, %s", cmp, cur, endVal)
	} else {
		e.emit("  %s = icmp slt i64 %s, %s", cmp, cur, endVal)
	}
	e.emit("  br i1 %s, label %%%s, label %%%s", cmp, bodyLabel, endLabel)
	e.emit("%s:", bodyLabel)

	e.emitBlock(s.Body, retType)

	// Increment
	next := e.nextReg()
	curAgain := e.nextReg()
	e.emit("  %s = load i64, ptr %s", curAgain, iReg)
	e.emit("  %s = add i64 %s, 1", next, curAgain)
	e.emit("  store i64 %s, ptr %s", next, iReg)
	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", endLabel)
	e.breakLabels = e.breakLabels[:len(e.breakLabels)-1]
	e.continueLabels = e.continueLabels[:len(e.continueLabels)-1]

	e.scope = saved
}

// emitFieldAssign handles assignments to struct fields: self.field = value,
// obj.field = value, obj.field += value, etc.
func (e *Emitter) emitFieldAssign(fieldExpr *ast.FieldExpr, op token.Type, value ast.Expr) {
	// Resolve the receiver (struct pointer)
	ident, ok := fieldExpr.X.(*ast.Ident)
	if !ok {
		// Nested field: self.inner.field = val — emit inner first, then GEP
		innerVal := e.emitExpr(fieldExpr.X)
		innerType := e.inferExprType(fieldExpr.X)
		// Resolve the struct type of the inner expression
		var innerStructType string
		if innerField, ok := fieldExpr.X.(*ast.FieldExpr); ok {
			if innerIdent, ok := innerField.X.(*ast.Ident); ok {
				var ownerType string
				if innerIdent.Name == "self" && e.currentStruct != "" {
					ownerType = e.currentStruct
				} else if vt, ok := e.varTypes[innerIdent.Name]; ok {
					ownerType = vt
				}
				if ownerType != "" {
					if fields, ok := e.structFieldTypes[ownerType]; ok {
						if ft, ok := fields[innerField.Field]; ok {
							innerStructType = ft
						}
					}
				}
			}
		}
		if innerStructType != "" {
			if fields, ok := e.structFieldList[innerStructType]; ok {
				for _, f := range fields {
					if f.name == fieldExpr.Field {
						var structPtr string
						if innerType == "ptr" {
							structPtr = innerVal
						} else {
							structPtr = e.nextReg()
							e.emit("  %s = inttoptr %s %s to ptr", structPtr, innerType, innerVal)
						}
						val := e.emitExpr(value)
						valType := e.inferExprType(value)
						val = e.emitCoerce(val, valType, f.llType)
						if op == token.Assign {
							gepReg := e.nextReg()
							e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, innerStructType, structPtr, f.index)
							e.emit("  store %s %s, ptr %s", f.llType, val, gepReg)
						} else {
							gepReg := e.nextReg()
							e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, innerStructType, structPtr, f.index)
							cur := e.nextReg()
							e.emit("  %s = load %s, ptr %s", cur, f.llType, gepReg)
							res := e.nextReg()
							e.emitCompoundOp(res, f.llType, cur, val, op)
							e.emit("  store %s %s, ptr %s", f.llType, res, gepReg)
						}
						return
					}
				}
			}
		}
		return
	}

	// Determine struct type of receiver
	var structType string
	if ident.Name == "self" && e.currentStruct != "" {
		structType = e.currentStruct
	} else if vt, ok := e.varTypes[ident.Name]; ok {
		structType = vt
	}
	if structType == "" {
		return
	}

	// Find the field in the struct's field list
	fields, ok := e.structFieldList[structType]
	if !ok {
		return
	}
	for _, f := range fields {
		if f.name != fieldExpr.Field {
			continue
		}
		// Get the struct pointer from the variable
		v, ok := e.scope.lookup(ident.Name)
		if !ok {
			return
		}
		var structPtr string
		if v.llType == "ptr" {
			structPtr = e.nextReg()
			e.emit("  %s = load ptr, ptr %s", structPtr, v.reg)
		} else if intBits(v.llType) > 0 {
			tmp := e.nextReg()
			e.emit("  %s = load %s, ptr %s", tmp, v.llType, v.reg)
			structPtr = e.nextReg()
			e.emit("  %s = inttoptr %s %s to ptr", structPtr, v.llType, tmp)
		} else {
			structPtr = v.reg
		}
		gepReg := e.nextReg()
		e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, structType, structPtr, f.index)

		val := e.emitExpr(value)
		valType := e.inferExprType(value)
		val = e.emitCoerce(val, valType, f.llType)

		if op == token.Assign {
			e.emit("  store %s %s, ptr %s", f.llType, val, gepReg)
		} else {
			// Compound assignment: load current, operate, store back
			cur := e.nextReg()
			e.emit("  %s = load %s, ptr %s", cur, f.llType, gepReg)
			res := e.nextReg()
			e.emitCompoundOp(res, f.llType, cur, val, op)
			e.emit("  store %s %s, ptr %s", f.llType, res, gepReg)
		}
		return
	}
}

// emitCompoundOp emits a single arithmetic/bitwise instruction for compound assignment operators.
func (e *Emitter) emitCompoundOp(res, llType, cur, val string, op token.Type) {
	switch op {
	case token.PlusEq:
		e.emit("  %s = add %s %s, %s", res, llType, cur, val)
	case token.MinusEq:
		e.emit("  %s = sub %s %s, %s", res, llType, cur, val)
	case token.StarEq:
		e.emit("  %s = mul %s %s, %s", res, llType, cur, val)
	case token.SlashEq:
		e.emit("  %s = sdiv %s %s, %s", res, llType, cur, val)
	case token.PercentEq:
		e.emit("  %s = srem %s %s, %s", res, llType, cur, val)
	case token.AmpEq:
		e.emit("  %s = and %s %s, %s", res, llType, cur, val)
	case token.PipeEq:
		e.emit("  %s = or %s %s, %s", res, llType, cur, val)
	case token.CaretEq:
		e.emit("  %s = xor %s %s, %s", res, llType, cur, val)
	case token.ShlEq:
		e.emit("  %s = shl %s %s, %s", res, llType, cur, val)
	case token.ShrEq:
		e.emit("  %s = ashr %s %s, %s", res, llType, cur, val)
	default:
		e.emit("  %s = add %s %s, %s", res, llType, cur, val)
	}
}

// emitForIn compiles `for <name> in <expr> { body }` as a while loop
// over List.len() and List.get() calls.
func (e *Emitter) emitForIn(s *ast.ForStmt, retType string) {
	// Evaluate the collection expression once
	listVal := e.emitExpr(s.Iter.Expr)
	listType := e.inferExprType(s.Iter.Expr)

	// Ensure List.len and List.get are declared as externs
	lenSig := listType
	getSig := listType + ", i64"
	e.crossModuleFuncs["List.len"] = true
	e.crossModuleFuncs["List.get"] = true
	e.recordExternSig("List.len", lenSig, "i64")
	e.recordExternSig("List.get", getSig, "i64")

	// Get length: call List.len(list)
	lenReg := e.nextReg()
	if listType == "ptr" {
		e.emit("  %s = call i64 @List.len(ptr %s)", lenReg, listVal)
	} else {
		e.emit("  %s = call i64 @List.len(i64 %s)", lenReg, listVal)
	}

	// Allocate index variable
	idxReg := e.nextReg()
	e.emit("  %s = alloca i64", idxReg)
	e.emit("  store i64 0, ptr %s", idxReg)

	condLabel := e.nextLabel("forin.cond")
	bodyLabel := e.nextLabel("forin.body")
	endLabel := e.nextLabel("forin.end")

	e.breakLabels = append(e.breakLabels, endLabel)
	e.continueLabels = append(e.continueLabels, condLabel)

	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", condLabel)

	curIdx := e.nextReg()
	e.emit("  %s = load i64, ptr %s", curIdx, idxReg)
	cmpReg := e.nextReg()
	e.emit("  %s = icmp slt i64 %s, %s", cmpReg, curIdx, lenReg)
	e.emit("  br i1 %s, label %%%s, label %%%s", cmpReg, bodyLabel, endLabel)

	e.emit("%s:", bodyLabel)

	// Get item at index: call List.get(list, idx)
	itemReg := e.nextReg()
	if listType == "ptr" {
		e.emit("  %s = call i64 @List.get(ptr %s, i64 %s)", itemReg, listVal, curIdx)
	} else {
		e.emit("  %s = call i64 @List.get(i64 %s, i64 %s)", itemReg, listVal, curIdx)
	}

	// Bind item to loop variable in a new scope
	saved := e.scope
	e.scope = newScope(saved)
	itemAddr := e.nextReg()
	e.emit("  %s = alloca i64", itemAddr)
	e.emit("  store i64 %s, ptr %s", itemReg, itemAddr)
	e.scope.vars[s.Iter.Name] = localVar{reg: itemAddr, llType: "i64", mutable: false}

	// Clear any stale varType from a prior scope (e.g. a different match arm
	// that happened to bind the same variable name to a different type).
	delete(e.varTypes, s.Iter.Name)

	// Emit body
	e.emitBlock(s.Body, retType)

	// Increment index
	curAgain := e.nextReg()
	e.emit("  %s = load i64, ptr %s", curAgain, idxReg)
	nextIdx := e.nextReg()
	e.emit("  %s = add i64 %s, 1", nextIdx, curAgain)
	e.emit("  store i64 %s, ptr %s", nextIdx, idxReg)
	e.emit("  br label %%%s", condLabel)

	e.emit("%s:", endLabel)

	e.breakLabels = e.breakLabels[:len(e.breakLabels)-1]
	e.continueLabels = e.continueLabels[:len(e.continueLabels)-1]
	e.scope = saved
}
