package codegen

import (
	"fmt"
	"strconv"
	"strings"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
)

// --- Struct/Enum/Global Emission ---

func (e *Emitter) emitStructType(d *ast.StructDecl) {
	var fieldTypes []string
	var fieldList []structFieldEntry
	for i, f := range d.Fields {
		lt := velaTypeExprToLLVM(f.Type)
		fieldTypes = append(fieldTypes, lt)
		fieldList = append(fieldList, structFieldEntry{name: f.Name, llType: lt, index: i})
	}
	if len(fieldTypes) == 0 {
		fieldTypes = append(fieldTypes, "i8") // empty struct placeholder
	}
	e.emit("%%%s = type { %s }", d.Name, strings.Join(fieldTypes, ", "))
	e.knownStructs[d.Name] = true
	e.structFieldList[d.Name] = fieldList
}

// emitStructAccessors emits getter and setter functions for each struct field,
// enabling cross-module struct field access via function calls.
func (e *Emitter) emitStructAccessors(d *ast.StructDecl) {
	fields := e.structFieldList[d.Name]
	if fields == nil {
		return
	}
	for _, f := range fields {
		// Getter: @StructName.__field_get_fieldName(ptr %self) -> fieldType
		getterName := d.Name + ".__field_get_" + f.name
		e.emit("define %s @%s(i64 %%self) {", f.llType, getterName)
		e.emit("  %%ptr = inttoptr i64 %%self to ptr")
		e.emit("  %%gep = getelementptr %%%s, ptr %%ptr, i32 0, i32 %d", d.Name, f.index)
		e.emit("  %%val = load %s, ptr %%gep", f.llType)
		e.emit("  ret %s %%val", f.llType)
		e.emit("}")
		e.emitRaw("")
		// Register in funcTypes so cross-module users can find the return type
		e.funcTypes[getterName] = f.llType

		// Setter: @StructName.__field_set_fieldName(ptr %self, fieldType %val)
		setterName := d.Name + ".__field_set_" + f.name
		e.emit("define void @%s(i64 %%self, %s %%val) {", setterName, f.llType)
		e.emit("  %%ptr = inttoptr i64 %%self to ptr")
		e.emit("  %%gep = getelementptr %%%s, ptr %%ptr, i32 0, i32 %d", d.Name, f.index)
		e.emit("  store %s %%val, ptr %%gep", f.llType)
		e.emit("  ret void")
		e.emit("}")
		e.emitRaw("")
		e.funcTypes[setterName] = "void"
	}
}

func (e *Emitter) emitEnumType(d *ast.EnumDecl) {
	// Tagged union: i8 tag + largest payload
	maxPayload := 0
	for _, v := range d.Variants {
		sz := len(v.Types) * 8 // rough: 8 bytes per type
		if sz > maxPayload {
			maxPayload = sz
		}
	}
	if maxPayload == 0 {
		e.emit("%%%s = type { i8 }", d.Name) // simple enum
	} else {
		e.emit("%%%s = type { i8, [%d x i8] }", d.Name, maxPayload)
	}
	// Record variant ordinals for EnumType.Variant resolution
	variants := make(map[string]int)
	for i, v := range d.Variants {
		variants[v.Name] = i
		// Register accessor function in funcTypes so the cross-module
		// pre-pass doesn't try to emit a duplicate declare.
		e.funcTypes[d.Name+"."+v.Name] = "i64"
	}
	e.enumVariants[d.Name] = variants

	// Build variant name → payload struct name mapping.
	// e.g. enum Expr { Ident(IdentExpr) } → variantStructMap["Ident"] = "IdentExpr"
	for _, v := range d.Variants {
		if len(v.Types) == 1 {
			if nt, ok := v.Types[0].(*ast.NamedType); ok {
				if nt.Name != v.Name {
					e.variantStructMap[v.Name] = nt.Name
				}
			}
		}
	}
}

// emitEnumAccessors emits tiny getter functions for each enum variant, so
// other modules can resolve EnumType.Variant via cross-module calls.
func (e *Emitter) emitEnumAccessors(d *ast.EnumDecl) {
	for i, v := range d.Variants {
		e.emit("define i64 @%s.%s() {", d.Name, v.Name)
		e.emit("  ret i64 %d", i)
		e.emit("}")
		e.emitRaw("")
	}
}

func (e *Emitter) emitGlobalConst(d *ast.ConstDecl) {
	llType := "i64"
	if d.Type != nil {
		llType = velaTypeExprToLLVM(d.Type)
	}
	// For bootstrap, emit as global with initializer placeholder
	if intLit, ok := d.Value.(*ast.IntLit); ok {
		val := intLit.Value
		if strings.HasPrefix(val, "0x") || strings.HasPrefix(val, "0X") ||
			strings.HasPrefix(val, "0o") || strings.HasPrefix(val, "0O") ||
			strings.HasPrefix(val, "0b") || strings.HasPrefix(val, "0B") {
			cleaned := strings.ReplaceAll(val, "_", "")
			n, err := strconv.ParseInt(cleaned, 0, 64)
			if err == nil {
				val = fmt.Sprintf("%d", n)
			}
		} else {
			val = strings.ReplaceAll(val, "_", "")
		}
		e.emit("@%s = private constant %s %s", d.Name, llType, val)
	} else if strLit, ok := d.Value.(*ast.StringLit); ok {
		escaped := escapeIR(strLit.Value)
		e.emit(`@%s = private unnamed_addr constant [%d x i8] c"%s\00"`, d.Name, len(strLit.Value)+1, escaped)
	} else {
		e.emit("@%s = private constant %s 0", d.Name, llType)
	}
}

func (e *Emitter) emitGlobalVar(d *ast.VarDecl) {
	llType := "i64"
	if d.Type != nil {
		llType = velaTypeExprToLLVM(d.Type)
	}
	e.emit("@%s = global %s 0", d.Name, llType)
}

// --- Function Emission ---

func (e *Emitter) emitFnDeclAs(d *ast.FnDecl, name string) {
	e.populateVarTypes(d)
	retType := velaTypeExprToLLVM(d.RetType)
	var params []string
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		params = append(params, fmt.Sprintf("%s %%%s", pType, p.Name))
	}
	paramStr := strings.Join(params, ", ")

	e.regCount = 0
	e.labelCount = 0
	e.scope = newScope(nil)
	e.regTypes = make(map[string]string)

	e.curRetType = retType
	e.emit("define %s @%s(%s) {", retType, name, paramStr)
	e.emit("entry:")

	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		reg := "%" + p.Name + ".addr"
		e.emit("  %s = alloca %s", reg, pType)
		e.emit("  store %s %%%s, ptr %s", pType, p.Name, reg)
		e.scope.vars[p.Name] = localVar{reg: reg, llType: pType, mutable: false}
	}

	e.emitBlock(d.Body, retType)

	if retType == "void" {
		e.emit("  ret void")
	} else {
		e.emit("  ret %s %s", retType, llvmZero(retType))
	}
	e.emit("}")
}

func (e *Emitter) emitFnDecl(d *ast.FnDecl) {
	e.populateVarTypes(d)
	retType := velaTypeExprToLLVM(d.RetType)
	var params []string
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		params = append(params, fmt.Sprintf("%s %%%s", pType, p.Name))
	}
	paramStr := strings.Join(params, ", ")

	e.regCount = 0
	e.labelCount = 0
	e.scope = newScope(nil)
	e.regTypes = make(map[string]string)

	// Determine linkage and symbol name.
	// User's fn main() is emitted as @__vela_user_main so that
	// the runtime entry point (entry.ll) can own the @main symbol
	// and initialise the Vela runtime before calling user code.
	symbolName := d.Name
	if d.Name == "main" {
		symbolName = "__vela_user_main"
	}
	linkage := "define"
	if !d.Pub && d.Name != "main" {
		linkage = "define internal"
	}
	e.emit("%s %s @%s(%s) {", linkage, retType, symbolName, paramStr)
	e.emit("entry:")

	e.curRetType = retType
	// Allocate parameter shadow copies
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		reg := "%" + p.Name + ".addr"
		e.emit("  %s = alloca %s", reg, pType)
		e.emit("  store %s %%%s, ptr %s", pType, p.Name, reg)
		e.scope.vars[p.Name] = localVar{reg: reg, llType: pType, mutable: false}
	}

	e.emitBlock(d.Body, retType)

	// Ensure function has a terminator
	if retType == "void" {
		e.emit("  ret void")
	} else {
		e.emit("  ret %s %s", retType, llvmZero(retType))
	}
	e.emit("}")
}
