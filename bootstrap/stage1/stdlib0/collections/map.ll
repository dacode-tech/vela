; collections/map.ll — Hand-written Map<K,V> for stage1 bootstrap
; Replaces the compiled map.vl because the stage0 codegen cannot handle:
;   - .len field access on structs (uses strlen instead of GEP)
;   - Array indexing with non-ptr-sized elements
;   - Field assignment through indexed references
;   - &expr[idx] address-of patterns
;
; All keys are string pointers, compared with strcmp, hashed with FNV-1a.
; All values are i64 in the bootstrap's uniform representation.
; Callers pass self as i64 (ptrtoint); keys as i64/ptr (ABI-compatible).
;
; Layout: %Map = { ptr entries, i64 cap, i64 len, i64 mask }
; Entry:  %MapEntry = { i64 hash, i64 key, i64 value, i64 occupied }
;         Each entry is 32 bytes (4 x i64).

; target datalayout removed — LLC infers from host target

%MapEntry = type { i64, i64, i64, i64 }
%Map = type { ptr, i64, i64, i64 }

declare ptr @malloc(i64)
declare ptr @memset(ptr, i32, i64)
declare i64 @strlen(ptr)
declare i32 @strcmp(ptr, ptr)

; Need List.new and List.push for keys()/values()
declare i64 @List.new()
declare i64 @List.push(i64, i64)

; --- Internal: FNV-1a hash for a C string ---
define internal i64 @__map_hash_str(ptr %str) {
entry:
    %null = icmp eq ptr %str, null
    br i1 %null, label %ret_zero, label %init
ret_zero:
    ret i64 0
init:
    br label %loop
loop:
    %idx = phi i64 [0, %init], [%next_idx, %hash_byte]
    %hash = phi i64 [14695981039346656037, %init], [%new_hash, %hash_byte]
    %byte_ptr = getelementptr i8, ptr %str, i64 %idx
    %byte = load i8, ptr %byte_ptr
    %is_zero = icmp eq i8 %byte, 0
    br i1 %is_zero, label %done, label %hash_byte
hash_byte:
    %byte_ext = zext i8 %byte to i64
    %xored = xor i64 %hash, %byte_ext
    %new_hash = mul i64 %xored, 1099511628211
    %next_idx = add i64 %idx, 1
    br label %loop
done:
    ret i64 %hash
}

; --- Internal: compare two keys (string pointers) ---
define internal i1 @__map_keys_eq(i64 %a, i64 %b) {
entry:
    %ap = inttoptr i64 %a to ptr
    %bp = inttoptr i64 %b to ptr
    ; Handle null cases
    %a_null = icmp eq ptr %ap, null
    %b_null = icmp eq ptr %bp, null
    %both_null = and i1 %a_null, %b_null
    br i1 %both_null, label %ret_true, label %check_one_null
check_one_null:
    %one_null = or i1 %a_null, %b_null
    br i1 %one_null, label %ret_false, label %do_cmp
do_cmp:
    %cmp = call i32 @strcmp(ptr %ap, ptr %bp)
    %eq = icmp eq i32 %cmp, 0
    ret i1 %eq
ret_true:
    ret i1 1
ret_false:
    ret i1 0
}

; --- Map.new: create an empty map ---
define i64 @Map.new() {
entry:
    %map = call ptr @malloc(i64 32)
    call ptr @memset(ptr %map, i32 0, i64 32)
    %result = ptrtoint ptr %map to i64
    ret i64 %result
}

; --- Map.init_table: allocate entry array (internal) ---
; Called with ptr self (from rehash) or i64 self (from set)
define void @Map.init_table(ptr %self, i64 %cap) {
entry:
    ; Allocate cap entries * 32 bytes each
    %buf_size = mul i64 %cap, 32
    %buf = call ptr @malloc(i64 %buf_size)
    call ptr @memset(ptr %buf, i32 0, i64 %buf_size)
    ; self.entries = buf
    %entries_ptr = getelementptr %Map, ptr %self, i32 0, i32 0
    store ptr %buf, ptr %entries_ptr
    ; self.cap = cap
    %cap_ptr = getelementptr %Map, ptr %self, i32 0, i32 1
    store i64 %cap, ptr %cap_ptr
    ; self.len = 0
    %len_ptr = getelementptr %Map, ptr %self, i32 0, i32 2
    store i64 0, ptr %len_ptr
    ; self.mask = cap - 1
    %mask = sub i64 %cap, 1
    %mask_ptr = getelementptr %Map, ptr %self, i32 0, i32 3
    store i64 %mask, ptr %mask_ptr
    ret void
}

; --- Map.rehash: double the capacity and re-insert all entries ---
define void @Map.rehash(ptr %self) {
entry:
    ; Save old entries and cap
    %old_entries_ptr = getelementptr %Map, ptr %self, i32 0, i32 0
    %old_entries = load ptr, ptr %old_entries_ptr
    %old_cap_ptr = getelementptr %Map, ptr %self, i32 0, i32 1
    %old_cap = load i64, ptr %old_cap_ptr
    ; Double capacity
    %new_cap = mul i64 %old_cap, 2
    call void @Map.init_table(ptr %self, i64 %new_cap)
    ; Re-insert all old entries
    %self_i64 = ptrtoint ptr %self to i64
    br label %loop
loop:
    %i = phi i64 [0, %entry], [%next_i, %continue]
    %done = icmp uge i64 %i, %old_cap
    br i1 %done, label %end, label %check
check:
    %old_entry = getelementptr %MapEntry, ptr %old_entries, i64 %i
    %occ_ptr = getelementptr %MapEntry, ptr %old_entry, i32 0, i32 3
    %occ = load i64, ptr %occ_ptr
    %is_occ = icmp ne i64 %occ, 0
    br i1 %is_occ, label %reinsert, label %continue
reinsert:
    %key_ptr = getelementptr %MapEntry, ptr %old_entry, i32 0, i32 1
    %key = load i64, ptr %key_ptr
    %val_ptr = getelementptr %MapEntry, ptr %old_entry, i32 0, i32 2
    %val = load i64, ptr %val_ptr
    %_ = call i64 @Map.set(i64 %self_i64, i64 %key, i64 %val)
    br label %continue
continue:
    %next_i = add i64 %i, 1
    br label %loop
end:
    ret void
}

; --- Map.set: insert or update a key-value pair ---
; Params: self (Map ptr as i64), key (string ptr as i64), value (i64)
; Returns: i64 (always 0, callers ignore)
define i64 @Map.set(i64 %self_i64, i64 %key_i64, i64 %value) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %key_ptr = inttoptr i64 %key_i64 to ptr
    ; Check if table needs init or rehash
    %cap_field = getelementptr %Map, ptr %self, i32 0, i32 1
    %cap = load i64, ptr %cap_field
    %need_init = icmp eq i64 %cap, 0
    br i1 %need_init, label %do_init, label %check_load
do_init:
    call void @Map.init_table(ptr %self, i64 16)
    br label %do_insert
check_load:
    %len_field = getelementptr %Map, ptr %self, i32 0, i32 2
    %len = load i64, ptr %len_field
    %len_x4 = mul i64 %len, 4
    %cap_x3 = mul i64 %cap, 3
    %overload = icmp uge i64 %len_x4, %cap_x3
    br i1 %overload, label %do_rehash, label %do_insert
do_rehash:
    call void @Map.rehash(ptr %self)
    br label %do_insert
do_insert:
    ; Hash the key string
    %hash = call i64 @__map_hash_str(ptr %key_ptr)
    ; Get mask and entries
    %mask_field = getelementptr %Map, ptr %self, i32 0, i32 3
    %mask = load i64, ptr %mask_field
    %idx_init = and i64 %hash, %mask
    %entries_field = getelementptr %Map, ptr %self, i32 0, i32 0
    %entries = load ptr, ptr %entries_field
    br label %probe
probe:
    %idx = phi i64 [%idx_init, %do_insert], [%next_idx, %probe_next]
    %slot = getelementptr %MapEntry, ptr %entries, i64 %idx
    %occ_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 3
    %occupied = load i64, ptr %occ_field
    %is_occ = icmp ne i64 %occupied, 0
    br i1 %is_occ, label %check_key, label %insert_here
check_key:
    ; Compare hashes
    %e_hash_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 0
    %e_hash = load i64, ptr %e_hash_field
    %hash_eq = icmp eq i64 %e_hash, %hash
    br i1 %hash_eq, label %cmp_keys, label %probe_next
cmp_keys:
    ; Compare key strings
    %e_key_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 1
    %e_key = load i64, ptr %e_key_field
    %keys_match = call i1 @__map_keys_eq(i64 %key_i64, i64 %e_key)
    br i1 %keys_match, label %update_val, label %probe_next
update_val:
    ; Key exists — update value
    %e_val_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 2
    store i64 %value, ptr %e_val_field
    ret i64 0
insert_here:
    ; Empty slot — insert new entry
    %ins_hash = getelementptr %MapEntry, ptr %slot, i32 0, i32 0
    store i64 %hash, ptr %ins_hash
    %ins_key = getelementptr %MapEntry, ptr %slot, i32 0, i32 1
    store i64 %key_i64, ptr %ins_key
    %ins_val = getelementptr %MapEntry, ptr %slot, i32 0, i32 2
    store i64 %value, ptr %ins_val
    %ins_occ = getelementptr %MapEntry, ptr %slot, i32 0, i32 3
    store i64 1, ptr %ins_occ
    ; Increment len
    %len_field2 = getelementptr %Map, ptr %self, i32 0, i32 2
    %len2 = load i64, ptr %len_field2
    %len_inc = add i64 %len2, 1
    store i64 %len_inc, ptr %len_field2
    ret i64 0
probe_next:
    %idx_plus = add i64 %idx, 1
    %next_idx = and i64 %idx_plus, %mask
    br label %probe
}

; --- Map.get: look up a key, return Option-encoded value ---
; Returns: Option.None (0) if not found, Option.Some(val) = (val << 8) | 1
define i64 @Map.get(i64 %self_i64, i64 %key_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %key_ptr = inttoptr i64 %key_i64 to ptr
    %cap_field = getelementptr %Map, ptr %self, i32 0, i32 1
    %cap = load i64, ptr %cap_field
    %is_empty = icmp eq i64 %cap, 0
    br i1 %is_empty, label %not_found, label %do_lookup
do_lookup:
    %hash = call i64 @__map_hash_str(ptr %key_ptr)
    %mask_field = getelementptr %Map, ptr %self, i32 0, i32 3
    %mask = load i64, ptr %mask_field
    %idx_init = and i64 %hash, %mask
    %entries_field = getelementptr %Map, ptr %self, i32 0, i32 0
    %entries = load ptr, ptr %entries_field
    br label %probe
probe:
    %idx = phi i64 [%idx_init, %do_lookup], [%next_idx, %probe_next]
    %probes = phi i64 [0, %do_lookup], [%probes_inc, %probe_next]
    %all_probed = icmp uge i64 %probes, %cap
    br i1 %all_probed, label %not_found, label %check_entry
check_entry:
    %slot = getelementptr %MapEntry, ptr %entries, i64 %idx
    %occ_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 3
    %occ = load i64, ptr %occ_field
    %is_occ = icmp ne i64 %occ, 0
    br i1 %is_occ, label %check_hash, label %not_found
check_hash:
    %e_hash_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 0
    %e_hash = load i64, ptr %e_hash_field
    %hash_eq = icmp eq i64 %e_hash, %hash
    br i1 %hash_eq, label %cmp_keys, label %probe_next
cmp_keys:
    %e_key_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 1
    %e_key = load i64, ptr %e_key_field
    %keys_match = call i1 @__map_keys_eq(i64 %key_i64, i64 %e_key)
    br i1 %keys_match, label %found, label %probe_next
found:
    %val_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 2
    %val = load i64, ptr %val_field
    %shifted = shl i64 %val, 8
    %result = or i64 %shifted, 1
    ret i64 %result
not_found:
    ret i64 0
probe_next:
    %idx_plus = add i64 %idx, 1
    %next_idx = and i64 %idx_plus, %mask
    %probes_inc = add i64 %probes, 1
    br label %probe
}

; --- Map.contains ---
define i1 @Map.contains(i64 %self_i64, i64 %key_i64) {
entry:
    %result = call i64 @Map.get(i64 %self_i64, i64 %key_i64)
    %is_some = icmp ne i64 %result, 0
    ret i1 %is_some
}

; --- Map.len ---
define i64 @Map.len(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %len_field = getelementptr %Map, ptr %self, i32 0, i32 2
    %len = load i64, ptr %len_field
    ret i64 %len
}

; --- Map.is_empty ---
define i1 @Map.is_empty(i64 %self_i64) {
entry:
    %len = call i64 @Map.len(i64 %self_i64)
    %empty = icmp eq i64 %len, 0
    ret i1 %empty
}

; --- Map.remove: delete a key, return Option<value> ---
define i64 @Map.remove(i64 %self_i64, i64 %key_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %key_ptr = inttoptr i64 %key_i64 to ptr
    %cap_field = getelementptr %Map, ptr %self, i32 0, i32 1
    %cap = load i64, ptr %cap_field
    %is_empty = icmp eq i64 %cap, 0
    br i1 %is_empty, label %not_found, label %do_remove
do_remove:
    %hash = call i64 @__map_hash_str(ptr %key_ptr)
    %mask_field = getelementptr %Map, ptr %self, i32 0, i32 3
    %mask = load i64, ptr %mask_field
    %idx_init = and i64 %hash, %mask
    %entries_field = getelementptr %Map, ptr %self, i32 0, i32 0
    %entries = load ptr, ptr %entries_field
    br label %probe
probe:
    %idx = phi i64 [%idx_init, %do_remove], [%next_idx, %probe_next]
    %probes = phi i64 [0, %do_remove], [%probes_inc, %probe_next]
    %all = icmp uge i64 %probes, %cap
    br i1 %all, label %not_found, label %check_entry
check_entry:
    %slot = getelementptr %MapEntry, ptr %entries, i64 %idx
    %occ_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 3
    %occ = load i64, ptr %occ_field
    %is_occ = icmp ne i64 %occ, 0
    br i1 %is_occ, label %check_hash, label %not_found
check_hash:
    %e_hash_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 0
    %e_hash = load i64, ptr %e_hash_field
    %hash_eq = icmp eq i64 %e_hash, %hash
    br i1 %hash_eq, label %cmp_keys, label %probe_next
cmp_keys:
    %e_key_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 1
    %e_key = load i64, ptr %e_key_field
    %keys_match = call i1 @__map_keys_eq(i64 %key_i64, i64 %e_key)
    br i1 %keys_match, label %do_delete, label %probe_next
do_delete:
    %val_field = getelementptr %MapEntry, ptr %slot, i32 0, i32 2
    %val = load i64, ptr %val_field
    ; Mark as unoccupied
    store i64 0, ptr %occ_field
    ; Decrement len
    %len_field = getelementptr %Map, ptr %self, i32 0, i32 2
    %len = load i64, ptr %len_field
    %new_len = sub i64 %len, 1
    store i64 %new_len, ptr %len_field
    ; Return Option.Some(val)
    %shifted = shl i64 %val, 8
    %result = or i64 %shifted, 1
    ret i64 %result
not_found:
    ret i64 0
probe_next:
    %idx_plus = add i64 %idx, 1
    %next_idx = and i64 %idx_plus, %mask
    %probes_inc = add i64 %probes, 1
    br label %probe
}

; --- Map.keys: return a List of all keys ---
define i64 @Map.keys(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %list = call i64 @List.new()
    %cap_field = getelementptr %Map, ptr %self, i32 0, i32 1
    %cap = load i64, ptr %cap_field
    %entries_field = getelementptr %Map, ptr %self, i32 0, i32 0
    %entries = load ptr, ptr %entries_field
    br label %loop
loop:
    %i = phi i64 [0, %entry], [%next_i, %continue]
    %done = icmp uge i64 %i, %cap
    br i1 %done, label %end, label %check
check:
    %e = getelementptr %MapEntry, ptr %entries, i64 %i
    %occ_field = getelementptr %MapEntry, ptr %e, i32 0, i32 3
    %occ = load i64, ptr %occ_field
    %is_occ = icmp ne i64 %occ, 0
    br i1 %is_occ, label %push_key, label %continue
push_key:
    %key_field = getelementptr %MapEntry, ptr %e, i32 0, i32 1
    %key = load i64, ptr %key_field
    %_ = call i64 @List.push(i64 %list, i64 %key)
    br label %continue
continue:
    %next_i = add i64 %i, 1
    br label %loop
end:
    ret i64 %list
}

; --- Map.values: return a List of all values ---
define i64 @Map.values(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %list = call i64 @List.new()
    %cap_field = getelementptr %Map, ptr %self, i32 0, i32 1
    %cap = load i64, ptr %cap_field
    %entries_field = getelementptr %Map, ptr %self, i32 0, i32 0
    %entries = load ptr, ptr %entries_field
    br label %loop
loop:
    %i = phi i64 [0, %entry], [%next_i, %continue]
    %done = icmp uge i64 %i, %cap
    br i1 %done, label %end, label %check
check:
    %e = getelementptr %MapEntry, ptr %entries, i64 %i
    %occ_field = getelementptr %MapEntry, ptr %e, i32 0, i32 3
    %occ = load i64, ptr %occ_field
    %is_occ = icmp ne i64 %occ, 0
    br i1 %is_occ, label %push_val, label %continue
push_val:
    %val_field = getelementptr %MapEntry, ptr %e, i32 0, i32 2
    %val = load i64, ptr %val_field
    %_ = call i64 @List.push(i64 %list, i64 %val)
    br label %continue
continue:
    %next_i = add i64 %i, 1
    br label %loop
end:
    ret i64 %list
}

; --- Map.shift_back: backward-shift for remove (stub for compatibility) ---
define void @Map.shift_back(i64 %self_i64, i64 %empty_idx) {
entry:
    ; For bootstrapping: removal uses simple marking, no shifting needed
    ret void
}

; --- Map.should_shift: helper for shift_back (stub) ---
define i1 @Map.should_shift(i64 %self_i64, i64 %empty, i64 %ideal, i64 %current) {
entry:
    ret i1 0
}

; --- Field accessors (for cross-module struct access) ---
define ptr @Map.__field_get_entries(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 0
    %val = load ptr, ptr %ptr
    ret ptr %val
}

define i64 @Map.__field_get_cap(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 1
    %val = load i64, ptr %ptr
    ret i64 %val
}

define i64 @Map.__field_get_len(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 2
    %val = load i64, ptr %ptr
    ret i64 %val
}

define i64 @Map.__field_get_mask(i64 %self_i64) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 3
    %val = load i64, ptr %ptr
    ret i64 %val
}

define void @Map.__field_set_entries(i64 %self_i64, ptr %val) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 0
    store ptr %val, ptr %ptr
    ret void
}

define void @Map.__field_set_cap(i64 %self_i64, i64 %val) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 1
    store i64 %val, ptr %ptr
    ret void
}

define void @Map.__field_set_len(i64 %self_i64, i64 %val) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 2
    store i64 %val, ptr %ptr
    ret void
}

define void @Map.__field_set_mask(i64 %self_i64, i64 %val) {
entry:
    %self = inttoptr i64 %self_i64 to ptr
    %ptr = getelementptr %Map, ptr %self, i32 0, i32 3
    store i64 %val, ptr %ptr
    ret void
}

; Map.has -- wrapper around Map.contains (for P0.1 parser fix: features.has())
define i64 @Map.has(i64 %self_i64, i64 %key_i64) {
  %r = call i1 @Map.contains(i64 %self_i64, i64 %key_i64)
  %ext = zext i1 %r to i64
  ret i64 %ext
}

; UseDecl.len -- returns count of names in a UseDecl
declare i64 @UseDecl.__field_get_names(i64)
declare i64 @List.len(i64)
define i64 @UseDecl.len(i64 %self) {
  %names = call i64 @UseDecl.__field_get_names(i64 %self)
  %r = call i64 @List.len(i64 %names)
  ret i64 %r
}

; __vela_volatile_load/store -- intrinsics not defined elsewhere
define i64 @__vela_volatile_load(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  %v = load i64, ptr %p
  ret i64 %v
}
define void @__vela_volatile_store(i64 %addr, i64 %val) {
  %p = inttoptr i64 %addr to ptr
  store i64 %val, ptr %p
  ret void
}
