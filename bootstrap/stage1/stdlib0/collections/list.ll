; collections/list.ll — Hand-written List<T> for stage1 bootstrap
; Replaces the compiled list.vl because the stage0 codegen cannot handle:
;   - .len field access on structs (uses strlen instead of GEP)
;   - Array indexing with non-ptr-sized elements
;   - Field assignment through references
;
; All elements are i64 (8 bytes) in the bootstrap's uniform representation.
; Layout: %List = { ptr data, i64 len, i64 cap }
; Callers pass self as i64 (ptrtoint), items as i64 or ptr (ABI-compatible).

; target datalayout removed — LLC infers from host target

%List = type { ptr, i64, i64 }

declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)
declare ptr @memset(ptr, i32, i64)

; --- List.new: create an empty list ---
define i64 @List.new() {
entry:
    %list = call ptr @malloc(i64 24)
    call ptr @memset(ptr %list, i32 0, i64 24)
    %result = ptrtoint ptr %list to i64
    ret i64 %result
}

; --- List.with_capacity: pre-allocate a list ---
define i64 @List.with_capacity(i64 %cap) {
entry:
    %list = call ptr @malloc(i64 24)
    ; Allocate data buffer: cap * 8 bytes
    %buf_size = mul i64 %cap, 8
    %buf = call ptr @malloc(i64 %buf_size)
    call ptr @memset(ptr %buf, i32 0, i64 %buf_size)
    ; data = buf
    %data_ptr = getelementptr %List, ptr %list, i32 0, i32 0
    store ptr %buf, ptr %data_ptr
    ; len = 0
    %len_ptr = getelementptr %List, ptr %list, i32 0, i32 1
    store i64 0, ptr %len_ptr
    ; cap = cap
    %cap_ptr = getelementptr %List, ptr %list, i32 0, i32 2
    store i64 %cap, ptr %cap_ptr
    %result = ptrtoint ptr %list to i64
    ret i64 %result
}

; --- List.push: append an item (i64) ---
; Params: self (List ptr as i64), item (i64)
; Returns: i64 (always 0, callers ignore)
define i64 @List.push(i64 %self_i64, i64 %item) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    ; Load len and cap
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %cap_ptr = getelementptr %List, ptr %self, i32 0, i32 2
    %cap = load i64, ptr %cap_ptr
    ; Check if we need to grow
    %need_grow = icmp uge i64 %len, %cap
    br i1 %need_grow, label %grow, label %store_item

grow:
    ; Double capacity, minimum 16
    %is_zero = icmp eq i64 %cap, 0
    %doubled = mul i64 %cap, 2
    %new_cap = select i1 %is_zero, i64 16, i64 %doubled
    %new_size = mul i64 %new_cap, 8
    %new_buf = call ptr @malloc(i64 %new_size)
    ; Copy old data if any
    %has_data = icmp ugt i64 %len, 0
    br i1 %has_data, label %copy_old, label %update_fields

copy_old:
    %data_ptr_old = getelementptr %List, ptr %self, i32 0, i32 0
    %old_data = load ptr, ptr %data_ptr_old
    %copy_size = mul i64 %len, 8
    call ptr @memcpy(ptr %new_buf, ptr %old_data, i64 %copy_size)
    br label %update_fields

update_fields:
    %data_ptr2 = getelementptr %List, ptr %self, i32 0, i32 0
    store ptr %new_buf, ptr %data_ptr2
    store i64 %new_cap, ptr %cap_ptr
    br label %store_item

store_item:
    ; Store item at data[len]
    %data_ptr3 = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr3
    %slot = getelementptr i64, ptr %data, i64 %len
    store i64 %item, ptr %slot
    ; Increment len
    %new_len = add i64 %len, 1
    store i64 %new_len, ptr %len_ptr
    ret i64 0
}

; --- List.get: return item at index (Option-encoded) ---
; Returns: Option.None (0) if OOB, Option.Some(val) = (val << 8) | 1
define i64 @List.get(i64 %self_i64, i64 %index) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %oob = icmp uge i64 %index, %len
    br i1 %oob, label %ret_none, label %ret_some

ret_none:
    ret i64 0

ret_some:
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr
    %slot = getelementptr i64, ptr %data, i64 %index
    %val = load i64, ptr %slot
    %shifted = shl i64 %val, 8
    %result = or i64 %shifted, 1
    ret i64 %result
}

; Generic helper used by stage0 codegen for `list.get(i)` calls when
; concrete monomorphized symbol names are erased at module boundaries.
define i64 @get(i64 %self_i64, i64 %index) {
entry:
    %val = call i64 @List.get(i64 %self_i64, i64 %index)
    ret i64 %val
}

; --- List.__index: unchecked raw index access (no Option wrapping) ---
; Used for list[i] syntax. Returns the raw i64 element.
define i64 @List.__index(i64 %self_i64, i64 %index) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr
    %slot = getelementptr i64, ptr %data, i64 %index
    %val = load i64, ptr %slot
    ret i64 %val
}

; --- List.len: return number of items ---
define i64 @List.len(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    ret i64 %len
}

; --- List.pop: remove and return last item (Option-encoded) ---
define i64 @List.pop(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %empty = icmp eq i64 %len, 0
    br i1 %empty, label %ret_none, label %do_pop

ret_none:
    ret i64 0

do_pop:
    %new_len = sub i64 %len, 1
    store i64 %new_len, ptr %len_ptr
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr
    %slot = getelementptr i64, ptr %data, i64 %new_len
    %val = load i64, ptr %slot
    %shifted = shl i64 %val, 8
    %result = or i64 %shifted, 1
    ret i64 %result
}

; --- List.is_empty ---
define i1 @List.is_empty(i64 %self_i64) {
entry:
    %len = call i64 @List.len(i64 %self_i64)
    %empty = icmp eq i64 %len, 0
    ret i1 %empty
}

; --- List.clear ---
define void @List.clear(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    store i64 0, ptr %len_ptr
    ret void
}

; --- List.last: return last item (Option-encoded) ---
define i64 @List.last(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %empty = icmp eq i64 %len, 0
    br i1 %empty, label %ret_none, label %ret_some

ret_none:
    ret i64 0

ret_some:
    %idx = sub i64 %len, 1
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr
    %slot = getelementptr i64, ptr %data, i64 %idx
    %val = load i64, ptr %slot
    %shifted = shl i64 %val, 8
    %result = or i64 %shifted, 1
    ret i64 %result
}

; --- List.first: return first item (Option-encoded) ---
define i64 @List.first(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %empty = icmp eq i64 %len, 0
    br i1 %empty, label %ret_none, label %ret_some

ret_none:
    ret i64 0

ret_some:
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr
    %val = load i64, ptr %data
    %shifted = shl i64 %val, 8
    %result = or i64 %shifted, 1
    ret i64 %result
}

; --- List.contains: check if item exists ---
define i1 @List.contains(i64 %self_i64, i64 %item) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr
    br label %loop

loop:
    %i = phi i64 [0, %entry], [%next_i, %loop_continue]
    %done = icmp uge i64 %i, %len
    br i1 %done, label %not_found, label %check

check:
    %slot = getelementptr i64, ptr %data, i64 %i
    %val = load i64, ptr %slot
    %eq = icmp eq i64 %val, %item
    br i1 %eq, label %found, label %loop_continue

loop_continue:
    %next_i = add i64 %i, 1
    br label %loop

found:
    ret i1 1

not_found:
    ret i1 0
}

; --- List.reverse: reverse the list in place ---
define void @List.reverse(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %too_short = icmp ult i64 %len, 2
    br i1 %too_short, label %done, label %init

init:
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %data = load ptr, ptr %data_ptr
    %hi_init = sub i64 %len, 1
    br label %loop

loop:
    %lo = phi i64 [0, %init], [%lo_next, %swap]
    %hi = phi i64 [%hi_init, %init], [%hi_next, %swap]
    %cond = icmp ult i64 %lo, %hi
    br i1 %cond, label %swap, label %done

swap:
    %lo_ptr = getelementptr i64, ptr %data, i64 %lo
    %hi_ptr = getelementptr i64, ptr %data, i64 %hi
    %lo_val = load i64, ptr %lo_ptr
    %hi_val = load i64, ptr %hi_ptr
    store i64 %hi_val, ptr %lo_ptr
    store i64 %lo_val, ptr %hi_ptr
    %lo_next = add i64 %lo, 1
    %hi_next = sub i64 %hi, 1
    br label %loop

done:
    ret void
}

; --- List.grow: internal, double the capacity ---
define void @List.grow(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %cap_ptr = getelementptr %List, ptr %self, i32 0, i32 2
    %cap = load i64, ptr %cap_ptr
    %is_zero = icmp eq i64 %cap, 0
    %doubled = mul i64 %cap, 2
    %new_cap = select i1 %is_zero, i64 16, i64 %doubled
    %new_size = mul i64 %new_cap, 8
    %new_buf = call ptr @malloc(i64 %new_size)
    ; Copy existing data
    %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %len = load i64, ptr %len_ptr
    %has_data = icmp ugt i64 %len, 0
    br i1 %has_data, label %copy, label %update

copy:
    %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %old_data = load ptr, ptr %data_ptr
    %copy_size = mul i64 %len, 8
    call ptr @memcpy(ptr %new_buf, ptr %old_data, i64 %copy_size)
    br label %update

update:
    %data_ptr2 = getelementptr %List, ptr %self, i32 0, i32 0
    store ptr %new_buf, ptr %data_ptr2
    store i64 %new_cap, ptr %cap_ptr
    ret void
}

; --- Field accessors (for cross-module struct access) ---
define ptr @List.__field_get_data(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %List, ptr %self, i32 0, i32 0
    %val = load ptr, ptr %ptr
    ret ptr %val
}

define i64 @List.__field_get_len(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %List, ptr %self, i32 0, i32 1
    %val = load i64, ptr %ptr
    ret i64 %val
}

define i64 @List.__field_get_cap(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %List, ptr %self, i32 0, i32 2
    %val = load i64, ptr %ptr
    ret i64 %val
}

define void @List.__field_set_data(i64 %self_i64, ptr %val) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %List, ptr %self, i32 0, i32 0
    store ptr %val, ptr %ptr
    ret void
}

define void @List.__field_set_len(i64 %self_i64, i64 %val) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %List, ptr %self, i32 0, i32 1
    store i64 %val, ptr %ptr
    ret void
}

define void @List.__field_set_cap(i64 %self_i64, i64 %val) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %List, ptr %self, i32 0, i32 2
    store i64 %val, ptr %ptr
    ret void
}
