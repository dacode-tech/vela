; test_struct_provider.ll — Cross-module struct creation/access for P-LIVE-022 testing
; Provides external functions that create and return multi-field structs

; Struct layout: { i64, i64, i64 } (3-field struct, all i64)
; Simulates what velac2 generates for user-defined structs

; make_ext_triple — create a 3-field struct and return pointer as i64
define i64 @make_ext_triple(i64 %a, i64 %b, i64 %c) {
entry:
    ; Allocate 24 bytes (3 x i64)
    %ptr = call ptr @malloc(i64 24)
    ; Store field 0
    %f0 = getelementptr inbounds { i64, i64, i64 }, ptr %ptr, i32 0, i32 0
    store i64 %a, ptr %f0
    ; Store field 1
    %f1 = getelementptr inbounds { i64, i64, i64 }, ptr %ptr, i32 0, i32 1
    store i64 %b, ptr %f1
    ; Store field 2
    %f2 = getelementptr inbounds { i64, i64, i64 }, ptr %ptr, i32 0, i32 2
    store i64 %c, ptr %f2
    ; Return as i64 (matches velac2's ptrtoint ABI)
    %result = ptrtoint ptr %ptr to i64
    ret i64 %result
}

; get_ext_field0 — read first field from struct pointer
define i64 @get_ext_field0(i64 %struct_i64) {
entry:
    %ptr = inttoptr i64 %struct_i64 to ptr
    %f0 = getelementptr inbounds { i64, i64, i64 }, ptr %ptr, i32 0, i32 0
    %val = load i64, ptr %f0
    ret i64 %val
}

; get_ext_field1 — read second field
define i64 @get_ext_field1(i64 %struct_i64) {
entry:
    %ptr = inttoptr i64 %struct_i64 to ptr
    %f1 = getelementptr inbounds { i64, i64, i64 }, ptr %ptr, i32 0, i32 1
    %val = load i64, ptr %f1
    ret i64 %val
}

; get_ext_field2 — read third field
define i64 @get_ext_field2(i64 %struct_i64) {
entry:
    %ptr = inttoptr i64 %struct_i64 to ptr
    %f2 = getelementptr inbounds { i64, i64, i64 }, ptr %ptr, i32 0, i32 2
    %val = load i64, ptr %f2
    ret i64 %val
}

; set_ext_field1 — write second field (for mutation test)
define void @set_ext_field1(i64 %struct_i64, i64 %val) {
entry:
    %ptr = inttoptr i64 %struct_i64 to ptr
    %f1 = getelementptr inbounds { i64, i64, i64 }, ptr %ptr, i32 0, i32 1
    store i64 %val, ptr %f1
    ret void
}

declare ptr @malloc(i64)
