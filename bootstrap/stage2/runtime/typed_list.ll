; runtime/typed_list.ll — Typed List<T> runtime support for monomorphized lists.
;
; Layout: { ptr data, i64 len, i64 cap }
;   - On 64-bit: header = 24 bytes (3 × 8)
;   - On 32-bit: header = 12 bytes (3 × 4) [future target]
;   - data points to cap * elem_size bytes of typed storage
;
; All functions accept/return i64 to match velac2's ABI. Pointers are
; passed as i64 (inttoptr conversion done internally).

declare ptr @malloc(i64)
declare ptr @realloc(ptr, i64)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias, ptr noalias, i64, i1)

; __typed_list_new(elem_size: i64, initial_cap: i64) -> i64 (ptr as i64)
; Allocates a typed list header + initial data buffer.
define i64 @__typed_list_new(i64 %elem_size, i64 %initial_cap) {
entry:
  ; Allocate header: 3 * 8 = 24 bytes on 64-bit
  %header = call ptr @malloc(i64 24)
  ; Allocate data buffer: initial_cap * elem_size
  %data_size = mul i64 %initial_cap, %elem_size
  %has_cap = icmp sgt i64 %initial_cap, 0
  br i1 %has_cap, label %alloc_data, label %zero_data

alloc_data:
  %data = call ptr @malloc(i64 %data_size)
  br label %init

zero_data:
  br label %init

init:
  %data_ptr = phi ptr [ %data, %alloc_data ], [ null, %zero_data ]
  ; Store fields: data, len=0, cap
  %data_field = getelementptr { ptr, i64, i64 }, ptr %header, i32 0, i32 0
  store ptr %data_ptr, ptr %data_field
  %len_field = getelementptr { ptr, i64, i64 }, ptr %header, i32 0, i32 1
  store i64 0, ptr %len_field
  %cap_field = getelementptr { ptr, i64, i64 }, ptr %header, i32 0, i32 2
  store i64 %initial_cap, ptr %cap_field
  %result = ptrtoint ptr %header to i64
  ret i64 %result
}

; __typed_list_grow(list_i64: i64, elem_size: i64)
; Doubles the capacity. If cap is 0, sets to 4 (minimum).
define void @__typed_list_grow(i64 %list_i64, i64 %elem_size) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %cap_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 2
  %old_cap = load i64, ptr %cap_field
  %is_zero = icmp eq i64 %old_cap, 0
  br i1 %is_zero, label %use_default, label %double

use_default:
  br label %do_grow

double:
  %doubled = mul i64 %old_cap, 2
  br label %do_grow

do_grow:
  %new_cap = phi i64 [ 4, %use_default ], [ %doubled, %double ]
  %new_size = mul i64 %new_cap, %elem_size
  ; Load current data pointer
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %old_data = load ptr, ptr %data_field
  ; Realloc or malloc
  %has_old = icmp ne ptr %old_data, null
  br i1 %has_old, label %realloc_data, label %malloc_data

realloc_data:
  %new_data_r = call ptr @realloc(ptr %old_data, i64 %new_size)
  br label %store_new

malloc_data:
  %new_data_m = call ptr @malloc(i64 %new_size)
  br label %store_new

store_new:
  %new_data = phi ptr [ %new_data_r, %realloc_data ], [ %new_data_m, %malloc_data ]
  store ptr %new_data, ptr %data_field
  store i64 %new_cap, ptr %cap_field
  ret void
}

; __typed_list_push_1(list_i64: i64, val: i64)
; Push a 1-byte element (low 8 bits of val). Grows if needed.
define void @__typed_list_push_1(i64 %list_i64, i64 %val_i64) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %val = trunc i64 %val_i64 to i8
  %len_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 1
  %cap_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 2
  %len = load i64, ptr %len_field
  %cap = load i64, ptr %cap_field
  %need_grow = icmp sge i64 %len, %cap
  br i1 %need_grow, label %grow, label %push

grow:
  call void @__typed_list_grow(i64 %list_i64, i64 1)
  br label %push

push:
  %len2 = load i64, ptr %len_field
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %data = load ptr, ptr %data_field
  %elem_ptr = getelementptr i8, ptr %data, i64 %len2
  store i8 %val, ptr %elem_ptr
  %new_len = add i64 %len2, 1
  store i64 %new_len, ptr %len_field
  ret void
}

; __typed_list_push_4(list_i64: i64, val: i64)
; Push a 4-byte element (low 32 bits of val). Grows if needed.
define void @__typed_list_push_4(i64 %list_i64, i64 %val_i64) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %val = trunc i64 %val_i64 to i32
  %len_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 1
  %cap_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 2
  %len = load i64, ptr %len_field
  %cap = load i64, ptr %cap_field
  %need_grow = icmp sge i64 %len, %cap
  br i1 %need_grow, label %grow, label %push

grow:
  call void @__typed_list_grow(i64 %list_i64, i64 4)
  br label %push

push:
  %len2 = load i64, ptr %len_field
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %data = load ptr, ptr %data_field
  %byte_offset = mul i64 %len2, 4
  %elem_ptr = getelementptr i8, ptr %data, i64 %byte_offset
  store i32 %val, ptr %elem_ptr, align 4
  %new_len = add i64 %len2, 1
  store i64 %new_len, ptr %len_field
  ret void
}

; __typed_list_push_8(list_i64: i64, val: i64)
; Push an 8-byte element. Grows if needed.
define void @__typed_list_push_8(i64 %list_i64, i64 %val) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %len_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 1
  %cap_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 2
  %len = load i64, ptr %len_field
  %cap = load i64, ptr %cap_field
  %need_grow = icmp sge i64 %len, %cap
  br i1 %need_grow, label %grow, label %push

grow:
  call void @__typed_list_grow(i64 %list_i64, i64 8)
  br label %push

push:
  %len2 = load i64, ptr %len_field
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %data = load ptr, ptr %data_field
  %byte_offset = mul i64 %len2, 8
  %elem_ptr = getelementptr i8, ptr %data, i64 %byte_offset
  store i64 %val, ptr %elem_ptr, align 8
  %new_len = add i64 %len2, 1
  store i64 %new_len, ptr %len_field
  ret void
}

; __typed_list_get_1(list_i64: i64, index: i64) -> i64
; Load a 1-byte element at index, zero-extended to i64.
define i64 @__typed_list_get_1(i64 %list_i64, i64 %index) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %data = load ptr, ptr %data_field
  %elem_ptr = getelementptr i8, ptr %data, i64 %index
  %val = load i8, ptr %elem_ptr
  %result = zext i8 %val to i64
  ret i64 %result
}

; __typed_list_get_4(list_i64: i64, index: i64) -> i64
; Load a 4-byte element at index, sign-extended to i64.
define i64 @__typed_list_get_4(i64 %list_i64, i64 %index) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %data = load ptr, ptr %data_field
  %byte_offset = mul i64 %index, 4
  %elem_ptr = getelementptr i8, ptr %data, i64 %byte_offset
  %val = load i32, ptr %elem_ptr, align 4
  %result = sext i32 %val to i64
  ret i64 %result
}

; __typed_list_get_8(list_i64: i64, index: i64) -> i64
; Load an 8-byte element at index.
define i64 @__typed_list_get_8(i64 %list_i64, i64 %index) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %data = load ptr, ptr %data_field
  %byte_offset = mul i64 %index, 8
  %elem_ptr = getelementptr i8, ptr %data, i64 %byte_offset
  %val = load i64, ptr %elem_ptr, align 8
  ret i64 %val
}

; __typed_list_len(list_i64: i64) -> i64
define i64 @__typed_list_len(i64 %list_i64) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %len_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 1
  %len = load i64, ptr %len_field
  ret i64 %len
}

; __typed_list_cap(list_i64: i64) -> i64
define i64 @__typed_list_cap(i64 %list_i64) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %cap_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 2
  %cap = load i64, ptr %cap_field
  ret i64 %cap
}

; __typed_list_data_ptr(list_i64: i64) -> i64 (ptr as i64)
define i64 @__typed_list_data_ptr(i64 %list_i64) {
entry:
  %list = inttoptr i64 %list_i64 to ptr
  %data_field = getelementptr { ptr, i64, i64 }, ptr %list, i32 0, i32 0
  %data = load ptr, ptr %data_field
  %result = ptrtoint ptr %data to i64
  ret i64 %result
}

; __typed_list_header_size() -> i64
; Returns the header size in bytes for the current target.
; On 64-bit: 24 (3 × 8). On 32-bit: 12 (3 × 4).
define i64 @__typed_list_header_size() {
entry:
  ; sizeof(ptr) + sizeof(i64) + sizeof(i64) = 8 + 8 + 8 = 24 on 64-bit
  ret i64 24
}
