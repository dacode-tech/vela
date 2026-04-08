package codegen

import (
	"fmt"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
)

// --- String Constant Collection ---

type stringConst struct {
	name  string
	value string
}

func (e *Emitter) collectStrings(file *ast.File, out *[]stringConst) {
	e.stringMap = make(map[string]string)
	e.stringID = 0
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			if d.Body != nil {
				e.collectStringsInBlock(d.Body, out)
			}
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				if m.Body != nil {
					e.collectStringsInBlock(m.Body, out)
				}
			}
		case *ast.StructDecl:
			for _, m := range d.Methods {
				if m.Body != nil {
					e.collectStringsInBlock(m.Body, out)
				}
			}
		}
	}
}

func (e *Emitter) collectStringsInBlock(b *ast.Block, out *[]stringConst) {
	if b == nil {
		return
	}
	for _, s := range b.Stmts {
		e.collectStringsInStmt(s, out)
	}
}

func (e *Emitter) collectStringsInStmt(s ast.Stmt, out *[]stringConst) {
	switch s := s.(type) {
	case *ast.ExprStmt:
		e.collectStringsInExpr(s.X, out)
	case *ast.ReturnStmt:
		if s.Value != nil {
			e.collectStringsInExpr(s.Value, out)
		}
	case *ast.VarDecl:
		if s.Value != nil {
			e.collectStringsInExpr(s.Value, out)
		}
	case *ast.ConstDecl:
		if s.Value != nil {
			e.collectStringsInExpr(s.Value, out)
		}
	case *ast.AssignStmt:
		e.collectStringsInExpr(s.Target, out)
		e.collectStringsInExpr(s.Value, out)
	case *ast.ForStmt:
		if s.Cond != nil {
			e.collectStringsInExpr(s.Cond, out)
		}
		if s.Range != nil {
			e.collectStringsInExpr(s.Range.Start, out)
			e.collectStringsInExpr(s.Range.End, out)
		}
		e.collectStringsInBlock(s.Body, out)
	case *ast.DeferStmt:
		e.collectStringsInExpr(s.Call, out)
	case *ast.ErrdeferStmt:
		e.collectStringsInExpr(s.Call, out)
	}
}

func (e *Emitter) collectStringsInExpr(expr ast.Expr, out *[]stringConst) {
	if expr == nil {
		return
	}
	switch expr := expr.(type) {
	case *ast.StringLit:
		val := expr.Value
		// Skip interpolated strings — they'll be handled dynamically during emission
		// Raw strings are never interpolated
		if !expr.Raw && containsInterpolation(val) {
			return
		}
		// Process Vela escape sequences (\n → 0x0A, etc.) for non-raw strings
		if !expr.Raw {
			val = processVelaEscapes(val)
		}
		if _, exists := e.stringMap[val]; !exists {
			name := fmt.Sprintf(".vstr.%d", e.stringID)
			e.stringID++
			e.stringMap[val] = name
			*out = append(*out, stringConst{name: name, value: val})
		}
	case *ast.CallExpr:
		e.collectStringsInExpr(expr.Func, out)
		for _, a := range expr.Args {
			e.collectStringsInExpr(a, out)
		}
	case *ast.BinaryExpr:
		e.collectStringsInExpr(expr.Left, out)
		e.collectStringsInExpr(expr.Right, out)
	case *ast.UnaryExpr:
		e.collectStringsInExpr(expr.X, out)
	case *ast.IfExpr:
		e.collectStringsInExpr(expr.Cond, out)
		e.collectStringsInBlock(expr.Then, out)
		if expr.Else != nil {
			switch el := expr.Else.(type) {
			case *ast.Block:
				e.collectStringsInBlock(el, out)
			case *ast.IfExpr:
				e.collectStringsInExpr(el, out)
			}
		}
	case *ast.FallbackExpr:
		e.collectStringsInExpr(expr.X, out)
		e.collectStringsInExpr(expr.Default, out)
	case *ast.PropagateExpr:
		e.collectStringsInExpr(expr.X, out)
	case *ast.StructLiteral:
		for _, f := range expr.Fields {
			e.collectStringsInExpr(f.Value, out)
		}
	case *ast.ArrayLiteral:
		for _, el := range expr.Elems {
			e.collectStringsInExpr(el, out)
		}
	case *ast.FieldExpr:
		e.collectStringsInExpr(expr.X, out)
	case *ast.IndexExpr:
		e.collectStringsInExpr(expr.X, out)
		e.collectStringsInExpr(expr.Index, out)
	case *ast.MatchExpr:
		e.collectStringsInExpr(expr.Subject, out)
		for _, arm := range expr.Arms {
			e.collectStringsInExpr(arm.Pattern, out)
			switch b := arm.Body.(type) {
			case *ast.Block:
				e.collectStringsInBlock(b, out)
			case ast.Expr:
				e.collectStringsInExpr(b, out)
			}
		}
	case *ast.Block:
		e.collectStringsInBlock(expr, out)
	case *ast.SpreadExpr:
		e.collectStringsInExpr(expr.X, out)
	}
}

// --- Called Function Collection ---

// collectCalledFuncs walks the AST to collect all function names referenced in call expressions.
func (e *Emitter) collectCalledFuncs(file *ast.File, out map[string]bool) {
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			e.currentStruct = ""
			e.populateVarTypes(d)
			e.collectCallsInBlock(d.Body, out)
		case *ast.ImplDecl:
			e.currentStruct = d.TypeName
			for _, m := range d.Methods {
				e.populateVarTypes(m)
				e.collectCallsInBlock(m.Body, out)
			}
			e.currentStruct = ""
		case *ast.StructDecl:
			e.currentStruct = d.Name
			for _, m := range d.Methods {
				e.populateVarTypes(m)
				e.collectCallsInBlock(m.Body, out)
			}
			e.currentStruct = ""
		}
	}
}

func (e *Emitter) collectCallsInBlock(b *ast.Block, out map[string]bool) {
	if b == nil {
		return
	}
	for _, s := range b.Stmts {
		e.collectCallsInStmt(s, out)
	}
}

func (e *Emitter) collectCallsInStmt(s ast.Stmt, out map[string]bool) {
	switch s := s.(type) {
	case *ast.ExprStmt:
		e.collectCallsInExpr(s.X, out)
	case *ast.ReturnStmt:
		if s.Value != nil {
			e.collectCallsInExpr(s.Value, out)
		}
	case *ast.VarDecl:
		if s.Value != nil {
			e.collectCallsInExpr(s.Value, out)
		}
		// Track variable type for UFCS resolution during collection
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			}
		}
	case *ast.ConstDecl:
		if s.Value != nil {
			e.collectCallsInExpr(s.Value, out)
		}
		// Track variable type for UFCS resolution during collection
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			}
		}
	case *ast.AssignStmt:
		e.collectCallsInExpr(s.Target, out)
		e.collectCallsInExpr(s.Value, out)
	case *ast.ForStmt:
		if s.Cond != nil {
			e.collectCallsInExpr(s.Cond, out)
		}
		if s.Range != nil {
			e.collectCallsInExpr(s.Range.Start, out)
			e.collectCallsInExpr(s.Range.End, out)
		}
		if s.Iter != nil {
			e.collectCallsInExpr(s.Iter.Expr, out)
		}
		e.collectCallsInBlock(s.Body, out)
	case *ast.DeferStmt:
		e.collectCallsInExpr(s.Call, out)
	case *ast.ErrdeferStmt:
		e.collectCallsInExpr(s.Call, out)
	}
}

func (e *Emitter) collectCallsInExpr(expr ast.Expr, out map[string]bool) {
	if expr == nil {
		return
	}
	switch expr := expr.(type) {
	case *ast.CallExpr:
		switch fn := expr.Func.(type) {
		case *ast.Ident:
			out[fn.Name] = true
		case *ast.FieldExpr:
			if ident, ok := fn.X.(*ast.Ident); ok {
				isLower := len(ident.Name) > 0 && ident.Name[0] >= 'a' && ident.Name[0] <= 'z'
				if ident.Name == "self" && e.currentStruct != "" {
					out[e.currentStruct+"."+fn.Field] = true
				} else if isLower {
					// Check if ident is a known variable (in varTypes = has param or tracked init)
					_, isKnownVar := e.varTypes[ident.Name]
					if !isKnownVar && ident.Name != "self" {
						// Not a known variable → module prefix: io.println → println
						out[fn.Field] = true
					} else if typeName, ok := e.varTypes[ident.Name]; ok && len(typeName) > 0 && typeName[0] >= 'A' && typeName[0] <= 'Z' {
						// Known struct type: Type.method
						out[typeName+"."+fn.Field] = true
					} else {
						// UFCS: lowercase type or self in free function
						out[fn.Field] = true
					}
				} else {
					out[ident.Name+"."+fn.Field] = true
				}
			} else if call, ok := fn.X.(*ast.CallExpr); ok {
				// Handle Type<Args>.Method() — extract the base type name
				if typeIdent, ok := call.Func.(*ast.Ident); ok {
					out[typeIdent.Name+"."+fn.Field] = true
				} else {
					// Chained call: expr().method() — e.g., self.find(needle).is_some()
					out[fn.Field] = true
				}
			} else if innerField, ok := fn.X.(*ast.FieldExpr); ok {
				// Handle expr.field.method() — e.g., self.arena.alloc()
				qualifiedName := fn.Field
				if innerIdent, ok := innerField.X.(*ast.Ident); ok {
					var structType string
					if innerIdent.Name == "self" && e.currentStruct != "" {
						structType = e.currentStruct
					} else if vt, ok := e.varTypes[innerIdent.Name]; ok {
						structType = vt
					}
					if structType != "" {
						if fields, ok := e.structFieldTypes[structType]; ok {
							if fieldType, ok := fields[innerField.Field]; ok && len(fieldType) > 0 && fieldType[0] >= 'A' && fieldType[0] <= 'Z' {
								qualifiedName = fieldType + "." + fn.Field
							}
						}
					}
				}
				// Fallback: guess type from method name
				if qualifiedName == fn.Field {
					if guessed := guessTypeFromMethod(fn.Field); guessed != "" {
						qualifiedName = guessed + "." + fn.Field
					}
				}
				out[qualifiedName] = true
			} else {
				out[fn.Field] = true
			}
		}
		for _, a := range expr.Args {
			e.collectCallsInExpr(a, out)
		}
		// Don't recurse into expr.Func for FieldExpr — we already collected the qualified name
		if _, isField := expr.Func.(*ast.FieldExpr); !isField {
			e.collectCallsInExpr(expr.Func, out)
		}
	case *ast.BinaryExpr:
		e.collectCallsInExpr(expr.Left, out)
		e.collectCallsInExpr(expr.Right, out)
	case *ast.UnaryExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.IfExpr:
		e.collectCallsInExpr(expr.Cond, out)
		e.collectCallsInBlock(expr.Then, out)
		if expr.Else != nil {
			switch el := expr.Else.(type) {
			case *ast.Block:
				e.collectCallsInBlock(el, out)
			case *ast.IfExpr:
				e.collectCallsInExpr(el, out)
			}
		}
	case *ast.MatchExpr:
		e.collectCallsInExpr(expr.Subject, out)
		for _, arm := range expr.Arms {
			e.collectCallsInExpr(arm.Pattern, out)
			switch b := arm.Body.(type) {
			case *ast.Block:
				e.collectCallsInBlock(b, out)
			case ast.Expr:
				e.collectCallsInExpr(b, out)
			case ast.Stmt:
				e.collectCallsInStmt(b, out)
			}
		}
	case *ast.FieldExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.IndexExpr:
		e.collectCallsInExpr(expr.X, out)
		e.collectCallsInExpr(expr.Index, out)
	case *ast.PropagateExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.FallbackExpr:
		e.collectCallsInExpr(expr.X, out)
		e.collectCallsInExpr(expr.Default, out)
	case *ast.StructLiteral:
		for _, f := range expr.Fields {
			e.collectCallsInExpr(f.Value, out)
		}
	case *ast.ArrayLiteral:
		for _, el := range expr.Elems {
			e.collectCallsInExpr(el, out)
		}
	case *ast.Block:
		e.collectCallsInBlock(expr, out)
	case *ast.SpreadExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.SliceExpr:
		e.collectCallsInExpr(expr.X, out)
		if expr.Low != nil {
			e.collectCallsInExpr(expr.Low, out)
		}
		if expr.High != nil {
			e.collectCallsInExpr(expr.High, out)
		}
	}
}
