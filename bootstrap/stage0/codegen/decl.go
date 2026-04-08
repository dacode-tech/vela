package codegen

import (
	"fmt"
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
	if strLit, ok := d.Value.(*ast.StringLit); ok {
		// String consts: keep as global char arrays (referenced via stringMap)
		val := strLit.Value
		if !strLit.Raw {
			val = processVelaEscapes(val)
		}
		escaped := escapeIR(val)
		e.emit(`@%s = private unnamed_addr constant [%d x i8] c"%s\00"`, d.Name, len(val)+1, escaped)
		return
	}
	// All non-string consts (int, bool, enum constructors, etc.):
	// emit as accessor function so cross-module imports can call @NAME().
	e.emitConstAccessor(d)
}

// emitConstAccessor emits a top-level const as a zero-arg function that
// evaluates and returns the const expression. This enables cross-module
// constant access via `call i64 @NAME()` instead of `load i64, ptr @NAME`.
func (e *Emitter) emitConstAccessor(d *ast.ConstDecl) {
	// Save emitter state (we're in the globals section, not inside a function)
	savedRegCount := e.regCount
	savedLabelCount := e.labelCount
	savedScope := e.scope
	savedRegTypes := e.regTypes
	savedCurRetType := e.curRetType

	// Set up clean function state
	e.regCount = 0
	e.labelCount = 0
	e.scope = newScope(nil)
	e.regTypes = make(map[string]string)
	e.curRetType = "i64"

	linkage := "define internal"
	if d.Pub {
		linkage = "define"
	}
	e.emit("%s i64 @%s() {", linkage, d.Name)
	e.emit("entry:")

	val := e.emitExpr(d.Value)
	// BoolLit returns "1"/"0" which are valid i64 literals — skip coerce
	// to avoid sext i1 1 → -1. For other types, coerce to i64.
	if _, isBool := d.Value.(*ast.BoolLit); !isBool {
		valType := e.inferExprType(d.Value)
		val = e.emitCoerce(val, valType, "i64")
	}
	e.emit("  ret i64 %s", val)
	e.emit("}")
	e.emitRaw("")

	// Register so pre-pass doesn't add to crossModuleFuncs
	e.funcTypes[d.Name] = "i64"
	// Register so Ident references call this accessor
	e.moduleConsts[d.Name] = true

	// Restore emitter state
	e.regCount = savedRegCount
	e.labelCount = savedLabelCount
	e.scope = savedScope
	e.regTypes = savedRegTypes
	e.curRetType = savedCurRetType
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
	realRetType := velaTypeExprToLLVM(d.RetType)
	retType := realRetType

	// In runtime ABI mode, pub functions use i64 for params and return.
	// This allows compiled .vl files to link with velac1 (i64 ABI) code.
	useRuntimeABI := e.runtimeABI && d.Pub && d.Name != "main"
	if useRuntimeABI && retType != "void" {
		retType = "i64"
	}

	var params []string
	var realParamTypes []string
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		realParamTypes = append(realParamTypes, pType)
		abiType := pType
		if useRuntimeABI {
			abiType = "i64"
		}
		params = append(params, fmt.Sprintf("%s %%%s", abiType, p.Name))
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
	// Allocate parameter shadow copies, coercing from i64 if in runtime ABI mode
	for i, p := range d.Params {
		pType := realParamTypes[i]
		reg := "%" + p.Name + ".addr"
		e.emit("  %s = alloca %s", reg, pType)
		if useRuntimeABI && pType != "i64" {
			// Coerce i64 ABI param to declared type before storing
			coerced := e.emitCoerce("%"+p.Name, "i64", pType)
			e.emit("  store %s %s, ptr %s", pType, coerced, reg)
		} else {
			e.emit("  store %s %%%s, ptr %s", pType, p.Name, reg)
		}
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
