; runtime/typed_map.ll — Typed HashMap<string, V> runtime for velac2.
;
; Layout: { ptr keys, ptr values, ptr states, i64 cap, i64 len, i64 elem_size }
;   - keys:   array of ptr (string pointers), cap entries
;   - values: array of V (elem_size bytes each), cap entries
;   - states: array of i8 (0=empty, 1=occupied, 2=tombstone), cap entries
;   - cap:    total capacity (always power of 2)
;   - len:    number of occupied entries
;   - elem_size: size of each value in bytes (1, 4, or 8)
;
; Hash function: FNV-1a (64-bit)
; Collision resolution: linear probing
; Load factor: grow at 75% (len * 4 >= cap * 3)
;
; All functions accept/return i64 to match velac2's ABI.

declare ptr @malloc(i64)
declare ptr @realloc(ptr, i64)
declare void @free(ptr)
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias, ptr noalias, i64, i1)
declare i64 @strlen(ptr)

; Map struct type: { ptr keys, ptr values, ptr states, i64 cap, i64 len, i64 elem_size }
%MapHeader = type { ptr, ptr, ptr, i64, i64, i64 }

; ============================================================================
; FNV-1a hash for null-terminated strings
; ============================================================================

define internal i64 @fnv1a_hash(ptr %str) {
entry:
  br label %loop

loop:
  %i = phi i64 [ 0, %entry ], [ %next_i, %continue ]
  %h = phi i64 [ 14695981039346656037, %entry ], [ %h3, %continue ]
  %ch_ptr = getelementptr i8, ptr %str, i64 %i
  %ch = load i8, ptr %ch_ptr
  %is_null = icmp eq i8 %ch, 0
  br i1 %is_null, label %done, label %continue

continue:
  %ch_ext = zext i8 %ch to i64
  %h2 = xor i64 %h, %ch_ext
  %h3 = mul i64 %h2, 1099511628211
  %next_i = add i64 %i, 1
  br label %loop

done:
  ret i64 %h
}

; ============================================================================
; String equality (byte-by-byte, null-terminated)
; ============================================================================

define internal i1 @str_equal(ptr %a, ptr %b) {
entry:
  %same = icmp eq ptr %a, %b
  br i1 %same, label %ret_true, label %loop

loop:
  %i = phi i64 [ 0, %entry ], [ %next_i, %next ]
  %pa = getelementptr i8, ptr %a, i64 %i
  %pb = getelementptr i8, ptr %b, i64 %i
  %ca = load i8, ptr %pa
  %cb = load i8, ptr %pb
  %eq = icmp eq i8 %ca, %cb
  br i1 %eq, label %match, label %ret_false

match:
  %is_end = icmp eq i8 %ca, 0
  br i1 %is_end, label %ret_true, label %next

next:
  %next_i = add i64 %i, 1
  br label %loop

ret_true:
  ret i1 true

ret_false:
  ret i1 false
}

; ============================================================================
; __typed_map_new(elem_size: i64, initial_cap: i64) -> i64 (ptr as i64)
; Allocates a new hash map. initial_cap is rounded up to power of 2 (min 8).
; ============================================================================

define i64 @__typed_map_new(i64 %elem_size, i64 %initial_cap) {
entry:
  ; Round up to power of 2, minimum 8
  %cmp8 = icmp slt i64 %initial_cap, 8
  %cap_min = select i1 %cmp8, i64 8, i64 %initial_cap
  ; Simple power-of-2 rounding: find next power of 2
  %sub1 = sub i64 %cap_min, 1
  %or1 = or i64 %sub1, 0
  %shr1 = lshr i64 %or1, 1
  %or2 = or i64 %or1, %shr1
  %shr2 = lshr i64 %or2, 2
  %or3 = or i64 %or2, %shr2
  %shr3 = lshr i64 %or3, 4
  %or4 = or i64 %or3, %shr3
  %shr4 = lshr i64 %or4, 8
  %or5 = or i64 %or4, %shr4
  %shr5 = lshr i64 %or5, 16
  %or6 = or i64 %or5, %shr5
  %shr6 = lshr i64 %or6, 32
  %or7 = or i64 %or6, %shr6
  %cap = add i64 %or7, 1

  ; Allocate header (48 bytes = 6 * 8)
  %header = call ptr @malloc(i64 48)

  ; Allocate keys array: cap * 8 (ptr-sized)
  %keys_size = mul i64 %cap, 8
  %keys = call ptr @malloc(i64 %keys_size)
  call void @llvm.memset.p0.i64(ptr %keys, i8 0, i64 %keys_size, i1 false)

  ; Allocate values array: cap * elem_size
  %vals_size = mul i64 %cap, %elem_size
  %vals = call ptr @malloc(i64 %vals_size)
  call void @llvm.memset.p0.i64(ptr %vals, i8 0, i64 %vals_size, i1 false)

  ; Allocate states array: cap * 1
  %states = call ptr @malloc(i64 %cap)
  call void @llvm.memset.p0.i64(ptr %states, i8 0, i64 %cap, i1 false)

  ; Store fields
  %keys_field = getelementptr %MapHeader, ptr %header, i32 0, i32 0
  store ptr %keys, ptr %keys_field
  %vals_field = getelementptr %MapHeader, ptr %header, i32 0, i32 1
  store ptr %vals, ptr %vals_field
  %states_field = getelementptr %MapHeader, ptr %header, i32 0, i32 2
  store ptr %states, ptr %states_field
  %cap_field = getelementptr %MapHeader, ptr %header, i32 0, i32 3
  store i64 %cap, ptr %cap_field
  %len_field = getelementptr %MapHeader, ptr %header, i32 0, i32 4
  store i64 0, ptr %len_field
  %esz_field = getelementptr %MapHeader, ptr %header, i32 0, i32 5
  store i64 %elem_size, ptr %esz_field

  %result = ptrtoint ptr %header to i64
  ret i64 %result
}

; ============================================================================
; __typed_map_len(map_i64: i64) -> i64
; Returns the number of occupied entries.
; ============================================================================

define i64 @__typed_map_len(i64 %map_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %len_field = getelementptr %MapHeader, ptr %map, i32 0, i32 4
  %len = load i64, ptr %len_field
  ret i64 %len
}

; ============================================================================
; Internal: find slot for key (returns index, or -1 if not found)
; ============================================================================

define internal i64 @map_find_slot(ptr %map, ptr %key) {
entry:
  %cap_field = getelementptr %MapHeader, ptr %map, i32 0, i32 3
  %cap = load i64, ptr %cap_field
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %keys = load ptr, ptr %keys_field
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %states = load ptr, ptr %states_field

  %hash = call i64 @fnv1a_hash(ptr %key)
  %mask = sub i64 %cap, 1
  %start = and i64 %hash, %mask
  br label %probe

probe:
  %idx = phi i64 [ %start, %entry ], [ %next_idx, %next ]
  %iters = phi i64 [ 0, %entry ], [ %next_iters, %next ]
  ; Safety: bail after cap iterations (prevents infinite loop on full table)
  %bail = icmp uge i64 %iters, %cap
  br i1 %bail, label %not_found, label %do_probe

do_probe:
  ; Load state for this slot
  %state_ptr = getelementptr i8, ptr %states, i64 %idx
  %state = load i8, ptr %state_ptr
  ; If empty (0), key not found
  %is_empty = icmp eq i8 %state, 0
  br i1 %is_empty, label %not_found, label %check_occupied

check_occupied:
  ; If occupied (1), compare keys
  %is_occ = icmp eq i8 %state, 1
  br i1 %is_occ, label %compare_key, label %next

compare_key:
  %key_slot = getelementptr ptr, ptr %keys, i64 %idx
  %stored_key = load ptr, ptr %key_slot
  %eq = call i1 @str_equal(ptr %stored_key, ptr %key)
  br i1 %eq, label %found, label %next

next:
  %next_raw = add i64 %idx, 1
  %next_idx = and i64 %next_raw, %mask
  %next_iters = add i64 %iters, 1
  br label %probe

found:
  ret i64 %idx

not_found:
  ret i64 -1
}

; ============================================================================
; Internal: find insertion slot (first empty or tombstone, or existing key)
; ============================================================================

define internal i64 @map_find_insert_slot(ptr %map, ptr %key) {
entry:
  %cap_field = getelementptr %MapHeader, ptr %map, i32 0, i32 3
  %cap = load i64, ptr %cap_field
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %keys = load ptr, ptr %keys_field
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %states = load ptr, ptr %states_field

  %hash = call i64 @fnv1a_hash(ptr %key)
  %mask = sub i64 %cap, 1
  %start = and i64 %hash, %mask
  br label %probe

probe:
  %idx = phi i64 [ %start, %entry ], [ %next_idx, %next ]
  %tombstone_idx = phi i64 [ -1, %entry ], [ %tomb_update, %next ]
  %iters = phi i64 [ 0, %entry ], [ %next_iters, %next ]
  ; Safety: bail after cap iterations
  %bail = icmp uge i64 %iters, %cap
  br i1 %bail, label %use_empty_bail, label %do_probe

do_probe:
  %state_ptr = getelementptr i8, ptr %states, i64 %idx
  %state = load i8, ptr %state_ptr
  ; If empty (0), return tombstone slot if we passed one, else this slot
  %is_empty = icmp eq i8 %state, 0
  br i1 %is_empty, label %use_empty, label %check_state

check_state:
  %is_occ = icmp eq i8 %state, 1
  br i1 %is_occ, label %compare_key, label %is_tombstone

compare_key:
  ; Check if key matches (update in place)
  %key_slot = getelementptr ptr, ptr %keys, i64 %idx
  %stored_key = load ptr, ptr %key_slot
  %eq = call i1 @str_equal(ptr %stored_key, ptr %key)
  br i1 %eq, label %found_existing, label %next

is_tombstone:
  ; Record first tombstone position
  %has_tomb = icmp sge i64 %tombstone_idx, 0
  %new_tomb = select i1 %has_tomb, i64 %tombstone_idx, i64 %idx
  br label %next_with_tomb

next:
  %tomb_update = phi i64 [ %tombstone_idx, %compare_key ], [ %tomb_update2, %next_with_tomb ]
  %next_raw = add i64 %idx, 1
  %next_idx = and i64 %next_raw, %mask
  %next_iters = add i64 %iters, 1
  br label %probe

next_with_tomb:
  %tomb_update2 = phi i64 [ %new_tomb, %is_tombstone ]
  br label %next

use_empty:
  ; Prefer tombstone slot if we passed one
  %use_tomb = icmp sge i64 %tombstone_idx, 0
  %slot = select i1 %use_tomb, i64 %tombstone_idx, i64 %idx
  ret i64 %slot

use_empty_bail:
  ; Hit iteration cap — return tombstone if available, else current idx
  %use_tomb2 = icmp sge i64 %tombstone_idx, 0
  %slot2 = select i1 %use_tomb2, i64 %tombstone_idx, i64 %idx
  ret i64 %slot2

found_existing:
  ret i64 %idx
}

; ============================================================================
; Internal: grow and rehash
; ============================================================================

define internal void @map_grow(ptr %map) {
entry:
  %cap_field = getelementptr %MapHeader, ptr %map, i32 0, i32 3
  %old_cap = load i64, ptr %cap_field
  %esz_field = getelementptr %MapHeader, ptr %map, i32 0, i32 5
  %elem_size = load i64, ptr %esz_field
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %old_keys = load ptr, ptr %keys_field
  %vals_field = getelementptr %MapHeader, ptr %map, i32 0, i32 1
  %old_vals = load ptr, ptr %vals_field
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %old_states = load ptr, ptr %states_field

  ; New capacity = old * 2
  %new_cap = mul i64 %old_cap, 2

  ; Allocate new arrays
  %new_keys_size = mul i64 %new_cap, 8
  %new_keys = call ptr @malloc(i64 %new_keys_size)
  call void @llvm.memset.p0.i64(ptr %new_keys, i8 0, i64 %new_keys_size, i1 false)

  %new_vals_size = mul i64 %new_cap, %elem_size
  %new_vals = call ptr @malloc(i64 %new_vals_size)
  call void @llvm.memset.p0.i64(ptr %new_vals, i8 0, i64 %new_vals_size, i1 false)

  %new_states = call ptr @malloc(i64 %new_cap)
  call void @llvm.memset.p0.i64(ptr %new_states, i8 0, i64 %new_cap, i1 false)

  ; Update header with new arrays and capacity
  store ptr %new_keys, ptr %keys_field
  store ptr %new_vals, ptr %vals_field
  store ptr %new_states, ptr %states_field
  store i64 %new_cap, ptr %cap_field

  ; Rehash all occupied entries from old arrays
  %new_mask = sub i64 %new_cap, 1
  br label %rehash_loop

rehash_loop:
  %i = phi i64 [ 0, %entry ], [ %next_i, %rehash_next ]
  %done = icmp sge i64 %i, %old_cap
  br i1 %done, label %cleanup, label %check_entry

check_entry:
  %old_state_ptr = getelementptr i8, ptr %old_states, i64 %i
  %old_state = load i8, ptr %old_state_ptr
  %is_occupied = icmp eq i8 %old_state, 1
  br i1 %is_occupied, label %reinsert, label %rehash_next

reinsert:
  ; Get old key
  %old_key_slot = getelementptr ptr, ptr %old_keys, i64 %i
  %old_key = load ptr, ptr %old_key_slot

  ; Find new slot via linear probe in new arrays
  %hash = call i64 @fnv1a_hash(ptr %old_key)
  %new_start = and i64 %hash, %new_mask
  br label %find_new_slot

find_new_slot:
  %slot = phi i64 [ %new_start, %reinsert ], [ %next_slot, %probe_next ]
  %ns_ptr = getelementptr i8, ptr %new_states, i64 %slot
  %ns = load i8, ptr %ns_ptr
  %ns_empty = icmp eq i8 %ns, 0
  br i1 %ns_empty, label %place_entry, label %probe_next

probe_next:
  %next_slot_raw = add i64 %slot, 1
  %next_slot = and i64 %next_slot_raw, %new_mask
  br label %find_new_slot

place_entry:
  ; Store key in new keys array
  %new_key_slot = getelementptr ptr, ptr %new_keys, i64 %slot
  store ptr %old_key, ptr %new_key_slot
  ; Copy value from old to new
  %old_val_offset = mul i64 %i, %elem_size
  %old_val_ptr = getelementptr i8, ptr %old_vals, i64 %old_val_offset
  %new_val_offset = mul i64 %slot, %elem_size
  %new_val_ptr = getelementptr i8, ptr %new_vals, i64 %new_val_offset
  call void @llvm.memcpy.p0.p0.i64(ptr %new_val_ptr, ptr %old_val_ptr, i64 %elem_size, i1 false)
  ; Mark state as occupied
  store i8 1, ptr %ns_ptr
  br label %rehash_next

rehash_next:
  %next_i = add i64 %i, 1
  br label %rehash_loop

cleanup:
  ; Free old arrays
  call void @free(ptr %old_keys)
  call void @free(ptr %old_vals)
  call void @free(ptr %old_states)
  ret void
}

; ============================================================================
; __typed_map_set_8(map_i64: i64, key_i64: i64, val: i64)
; Insert or update a key-value pair (8-byte values: i64, string, ptr).
; ============================================================================

define void @__typed_map_set_8(i64 %map_i64, i64 %key_i64, i64 %val) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr

  ; Check load factor: grow if len * 4 >= cap * 3
  %len_field = getelementptr %MapHeader, ptr %map, i32 0, i32 4
  %len = load i64, ptr %len_field
  %cap_field = getelementptr %MapHeader, ptr %map, i32 0, i32 3
  %cap = load i64, ptr %cap_field
  %lhs = mul i64 %len, 4
  %rhs = mul i64 %cap, 3
  %need_grow = icmp sge i64 %lhs, %rhs
  br i1 %need_grow, label %grow, label %do_insert

grow:
  call void @map_grow(ptr %map)
  br label %do_insert

do_insert:
  %slot = call i64 @map_find_insert_slot(ptr %map, ptr %key)

  ; Check if this is a new entry or update
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %states = load ptr, ptr %states_field
  %state_ptr = getelementptr i8, ptr %states, i64 %slot
  %old_state = load i8, ptr %state_ptr

  ; Store key
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %keys = load ptr, ptr %keys_field
  %key_slot = getelementptr ptr, ptr %keys, i64 %slot
  store ptr %key, ptr %key_slot

  ; Store value (8 bytes)
  %vals_field = getelementptr %MapHeader, ptr %map, i32 0, i32 1
  %vals = load ptr, ptr %vals_field
  %val_offset = mul i64 %slot, 8
  %val_ptr = getelementptr i8, ptr %vals, i64 %val_offset
  %val_ptr_typed = bitcast ptr %val_ptr to ptr
  store i64 %val, ptr %val_ptr_typed

  ; Mark as occupied
  store i8 1, ptr %state_ptr

  ; Increment len only if new entry
  %was_empty = icmp ne i8 %old_state, 1
  br i1 %was_empty, label %inc_len, label %done

inc_len:
  %len2 = load i64, ptr %len_field
  %new_len = add i64 %len2, 1
  store i64 %new_len, ptr %len_field
  br label %done

done:
  ret void
}

; ============================================================================
; __typed_map_set_4(map_i64: i64, key_i64: i64, val: i64)
; Insert or update (4-byte values: i32, u32, f32).
; ============================================================================

define void @__typed_map_set_4(i64 %map_i64, i64 %key_i64, i64 %val_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr
  %val = trunc i64 %val_i64 to i32

  ; Check load factor
  %len_field = getelementptr %MapHeader, ptr %map, i32 0, i32 4
  %len = load i64, ptr %len_field
  %cap_field = getelementptr %MapHeader, ptr %map, i32 0, i32 3
  %cap = load i64, ptr %cap_field
  %lhs = mul i64 %len, 4
  %rhs = mul i64 %cap, 3
  %need_grow = icmp sge i64 %lhs, %rhs
  br i1 %need_grow, label %grow, label %do_insert

grow:
  call void @map_grow(ptr %map)
  br label %do_insert

do_insert:
  %slot = call i64 @map_find_insert_slot(ptr %map, ptr %key)
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %states = load ptr, ptr %states_field
  %state_ptr = getelementptr i8, ptr %states, i64 %slot
  %old_state = load i8, ptr %state_ptr

  ; Store key
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %keys = load ptr, ptr %keys_field
  %key_slot = getelementptr ptr, ptr %keys, i64 %slot
  store ptr %key, ptr %key_slot

  ; Store value (4 bytes)
  %vals_field = getelementptr %MapHeader, ptr %map, i32 0, i32 1
  %vals = load ptr, ptr %vals_field
  %val_offset = mul i64 %slot, 4
  %val_ptr = getelementptr i8, ptr %vals, i64 %val_offset
  %val_ptr_typed = bitcast ptr %val_ptr to ptr
  store i32 %val, ptr %val_ptr_typed

  ; Mark as occupied
  store i8 1, ptr %state_ptr

  ; Increment len if new
  %was_empty = icmp ne i8 %old_state, 1
  br i1 %was_empty, label %inc_len, label %done

inc_len:
  %len2 = load i64, ptr %len_field
  %new_len = add i64 %len2, 1
  store i64 %new_len, ptr %len_field
  br label %done

done:
  ret void
}

; ============================================================================
; __typed_map_set_1(map_i64: i64, key_i64: i64, val: i64)
; Insert or update (1-byte values: u8, bool).
; ============================================================================

define void @__typed_map_set_1(i64 %map_i64, i64 %key_i64, i64 %val_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr
  %val = trunc i64 %val_i64 to i8

  ; Check load factor
  %len_field = getelementptr %MapHeader, ptr %map, i32 0, i32 4
  %len = load i64, ptr %len_field
  %cap_field = getelementptr %MapHeader, ptr %map, i32 0, i32 3
  %cap = load i64, ptr %cap_field
  %lhs = mul i64 %len, 4
  %rhs = mul i64 %cap, 3
  %need_grow = icmp sge i64 %lhs, %rhs
  br i1 %need_grow, label %grow, label %do_insert

grow:
  call void @map_grow(ptr %map)
  br label %do_insert

do_insert:
  %slot = call i64 @map_find_insert_slot(ptr %map, ptr %key)
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %states = load ptr, ptr %states_field
  %state_ptr = getelementptr i8, ptr %states, i64 %slot
  %old_state = load i8, ptr %state_ptr

  ; Store key
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %keys = load ptr, ptr %keys_field
  %key_slot = getelementptr ptr, ptr %keys, i64 %slot
  store ptr %key, ptr %key_slot

  ; Store value (1 byte)
  %vals_field = getelementptr %MapHeader, ptr %map, i32 0, i32 1
  %vals = load ptr, ptr %vals_field
  %val_ptr = getelementptr i8, ptr %vals, i64 %slot
  store i8 %val, ptr %val_ptr

  ; Mark as occupied
  store i8 1, ptr %state_ptr

  ; Increment len if new
  %was_empty = icmp ne i8 %old_state, 1
  br i1 %was_empty, label %inc_len, label %done

inc_len:
  %len2 = load i64, ptr %len_field
  %new_len = add i64 %len2, 1
  store i64 %new_len, ptr %len_field
  br label %done

done:
  ret void
}

; ============================================================================
; __typed_map_get_8(map_i64: i64, key_i64: i64) -> i64
; Lookup a key, return value (or 0 if not found).
; ============================================================================

define i64 @__typed_map_get_8(i64 %map_i64, i64 %key_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr
  %slot = call i64 @map_find_slot(ptr %map, ptr %key)
  %not_found = icmp slt i64 %slot, 0
  br i1 %not_found, label %ret_zero, label %load_val

load_val:
  %vals_field = getelementptr %MapHeader, ptr %map, i32 0, i32 1
  %vals = load ptr, ptr %vals_field
  %val_offset = mul i64 %slot, 8
  %val_ptr = getelementptr i8, ptr %vals, i64 %val_offset
  %val = load i64, ptr %val_ptr
  ret i64 %val

ret_zero:
  ret i64 0
}

; ============================================================================
; __typed_map_get_4(map_i64: i64, key_i64: i64) -> i64
; Lookup (4-byte values, zero-extended to i64).
; ============================================================================

define i64 @__typed_map_get_4(i64 %map_i64, i64 %key_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr
  %slot = call i64 @map_find_slot(ptr %map, ptr %key)
  %not_found = icmp slt i64 %slot, 0
  br i1 %not_found, label %ret_zero, label %load_val

load_val:
  %vals_field = getelementptr %MapHeader, ptr %map, i32 0, i32 1
  %vals = load ptr, ptr %vals_field
  %val_offset = mul i64 %slot, 4
  %val_ptr = getelementptr i8, ptr %vals, i64 %val_offset
  %val_ptr_typed = bitcast ptr %val_ptr to ptr
  %val32 = load i32, ptr %val_ptr_typed
  %val = zext i32 %val32 to i64
  ret i64 %val

ret_zero:
  ret i64 0
}

; ============================================================================
; __typed_map_get_1(map_i64: i64, key_i64: i64) -> i64
; Lookup (1-byte values, zero-extended to i64).
; ============================================================================

define i64 @__typed_map_get_1(i64 %map_i64, i64 %key_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr
  %slot = call i64 @map_find_slot(ptr %map, ptr %key)
  %not_found = icmp slt i64 %slot, 0
  br i1 %not_found, label %ret_zero, label %load_val

load_val:
  %vals_field = getelementptr %MapHeader, ptr %map, i32 0, i32 1
  %vals = load ptr, ptr %vals_field
  %val_ptr = getelementptr i8, ptr %vals, i64 %slot
  %val8 = load i8, ptr %val_ptr
  %val = zext i8 %val8 to i64
  ret i64 %val

ret_zero:
  ret i64 0
}

; ============================================================================
; __typed_map_has(map_i64: i64, key_i64: i64) -> i64 (0 or 1)
; Check if key exists.
; ============================================================================

define i64 @__typed_map_has(i64 %map_i64, i64 %key_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr
  %slot = call i64 @map_find_slot(ptr %map, ptr %key)
  %found = icmp sge i64 %slot, 0
  %result = zext i1 %found to i64
  ret i64 %result
}

; ============================================================================
; __typed_map_delete(map_i64: i64, key_i64: i64) -> i64 (0 or 1)
; Delete a key. Returns 1 if found and deleted, 0 if not found.
; ============================================================================

define i64 @__typed_map_delete(i64 %map_i64, i64 %key_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %key = inttoptr i64 %key_i64 to ptr
  %slot = call i64 @map_find_slot(ptr %map, ptr %key)
  %not_found = icmp slt i64 %slot, 0
  br i1 %not_found, label %ret_zero, label %do_delete

do_delete:
  ; Mark as tombstone (state = 2)
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %states = load ptr, ptr %states_field
  %state_ptr = getelementptr i8, ptr %states, i64 %slot
  store i8 2, ptr %state_ptr

  ; Clear key pointer
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %keys = load ptr, ptr %keys_field
  %key_slot = getelementptr ptr, ptr %keys, i64 %slot
  store ptr null, ptr %key_slot

  ; Decrement len
  %len_field = getelementptr %MapHeader, ptr %map, i32 0, i32 4
  %len = load i64, ptr %len_field
  %new_len = sub i64 %len, 1
  store i64 %new_len, ptr %len_field

  ret i64 1

ret_zero:
  ret i64 0
}

; ============================================================================
; __typed_map_keys(map_i64: i64, out_keys_i64: i64) -> i64
; Copies all keys (as string ptrs) to the output list. Returns count.
; out_keys must be a typed_list(8) with enough capacity.
; ============================================================================

define i64 @__typed_map_keys(i64 %map_i64, i64 %out_i64) {
entry:
  %map = inttoptr i64 %map_i64 to ptr
  %cap_field = getelementptr %MapHeader, ptr %map, i32 0, i32 3
  %cap = load i64, ptr %cap_field
  %keys_field = getelementptr %MapHeader, ptr %map, i32 0, i32 0
  %keys = load ptr, ptr %keys_field
  %states_field = getelementptr %MapHeader, ptr %map, i32 0, i32 2
  %states = load ptr, ptr %states_field
  br label %loop

loop:
  %i = phi i64 [ 0, %entry ], [ %next_i, %loop_next ]
  %count = phi i64 [ 0, %entry ], [ %new_count, %loop_next ]
  %done = icmp sge i64 %i, %cap
  br i1 %done, label %ret, label %check

check:
  %state_ptr = getelementptr i8, ptr %states, i64 %i
  %state = load i8, ptr %state_ptr
  %is_occ = icmp eq i8 %state, 1
  br i1 %is_occ, label %push_key, label %loop_next

push_key:
  %key_slot = getelementptr ptr, ptr %keys, i64 %i
  %key_ptr = load ptr, ptr %key_slot
  %key_i64 = ptrtoint ptr %key_ptr to i64
  ; Push to output list (8-byte element = string pointer)
  call void @__typed_list_push_8(i64 %out_i64, i64 %key_i64)
  %count_inc = add i64 %count, 1
  br label %loop_next

loop_next:
  %new_count = phi i64 [ %count, %check ], [ %count_inc, %push_key ]
  %next_i = add i64 %i, 1
  br label %loop

ret:
  ret i64 %count
}

; External: typed list push (8-byte) for key collection
declare void @__typed_list_push_8(i64, i64)
