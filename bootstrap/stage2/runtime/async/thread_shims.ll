; async/thread_shims.ll — POSIX thread wrappers for Vela thread runtime
;
; Wraps pthread_create, pthread_join, pthread_self, TLS operations,
; and scheduling primitives. thread.vl will call these via extern
; declarations once the module FFI bridge is wired up.
;
; All functions use the velac1 i64 ABI: pointers as i64, bools as i64.
; Thread handles (pthread_t) are passed as i64.
;
; Platform: POSIX (Linux, macOS). Windows support deferred to stage2.1.

; ============================================================
; External POSIX declarations
; ============================================================

declare i32 @pthread_create(ptr, ptr, ptr, ptr)
declare i32 @pthread_join(i64, ptr)
declare i32 @pthread_detach(i64)
declare i64 @pthread_self()

declare i32 @pthread_key_create(ptr, ptr)
declare i32 @pthread_key_delete(i64)
declare i32 @pthread_setspecific(i64, ptr)
declare ptr @pthread_getspecific(i64)

declare i32 @sched_yield()
declare i32 @nanosleep(ptr, ptr)

; ============================================================
; Thread lifecycle shims
; ============================================================

; __vela_thread_create(start_fn, arg) -> pthread_t or 0 on failure
define i64 @__vela_thread_create(i64 %start_fn_raw, i64 %arg_raw) {
entry:
    %thread_storage = alloca i64, align 8
    store i64 0, ptr %thread_storage, align 8
    %start_fn = inttoptr i64 %start_fn_raw to ptr
    %arg = inttoptr i64 %arg_raw to ptr
    %err = call i32 @pthread_create(ptr %thread_storage, ptr null, ptr %start_fn, ptr %arg)
    %ok = icmp eq i32 %err, 0
    br i1 %ok, label %success, label %fail

success:
    %handle = load i64, ptr %thread_storage, align 8
    ret i64 %handle

fail:
    ret i64 0
}

; __vela_thread_join(thread) -> thread return value or 0 on failure
define i64 @__vela_thread_join(i64 %thread_handle) {
entry:
    %retval_storage = alloca ptr, align 8
    store ptr null, ptr %retval_storage, align 8
    %err = call i32 @pthread_join(i64 %thread_handle, ptr %retval_storage)
    %ok = icmp eq i32 %err, 0
    br i1 %ok, label %success, label %fail

success:
    %retval_ptr = load ptr, ptr %retval_storage, align 8
    %retval = ptrtoint ptr %retval_ptr to i64
    ret i64 %retval

fail:
    ret i64 0
}

; __vela_thread_detach(thread) -> 1 on success, 0 on failure
define i64 @__vela_thread_detach(i64 %thread_handle) {
entry:
    %err = call i32 @pthread_detach(i64 %thread_handle)
    %ok = icmp eq i32 %err, 0
    %rv = zext i1 %ok to i64
    ret i64 %rv
}

; __vela_thread_self() -> current pthread_t as i64
define i64 @__vela_thread_self() {
entry:
    %self = call i64 @pthread_self()
    ret i64 %self
}

; ============================================================
; Thread-local storage shims
; ============================================================

; __vela_tls_key_create() -> key or -1 on failure
define i64 @__vela_tls_key_create() {
entry:
    %key_storage = alloca i64, align 8
    store i64 0, ptr %key_storage, align 8
    %err = call i32 @pthread_key_create(ptr %key_storage, ptr null)
    %ok = icmp eq i32 %err, 0
    br i1 %ok, label %success, label %fail

success:
    %key = load i64, ptr %key_storage, align 8
    ret i64 %key

fail:
    ret i64 -1
}

; __vela_tls_key_delete(key) -> void
define void @__vela_tls_key_delete(i64 %key) {
entry:
    %_ = call i32 @pthread_key_delete(i64 %key)
    ret void
}

; __vela_tls_set(key, value) -> void
define void @__vela_tls_set(i64 %key, i64 %value) {
entry:
    %value_ptr = inttoptr i64 %value to ptr
    %_ = call i32 @pthread_setspecific(i64 %key, ptr %value_ptr)
    ret void
}

; __vela_tls_get(key) -> i64 value
define i64 @__vela_tls_get(i64 %key) {
entry:
    %value_ptr = call ptr @pthread_getspecific(i64 %key)
    %value = ptrtoint ptr %value_ptr to i64
    ret i64 %value
}

; ============================================================
; Scheduler and sleep shims
; ============================================================

; __vela_thread_yield() -> void
define void @__vela_thread_yield() {
entry:
    %_ = call i32 @sched_yield()
    ret void
}

; __vela_thread_sleep_ns(ns) -> void
define void @__vela_thread_sleep_ns(i64 %nanoseconds) {
entry:
    %non_positive = icmp sle i64 %nanoseconds, 0
    br i1 %non_positive, label %done, label %sleep

sleep:
    %sec = udiv i64 %nanoseconds, 1000000000
    %nsec = urem i64 %nanoseconds, 1000000000
    %ts = alloca { i64, i64 }, align 8
    %sec_ptr = getelementptr { i64, i64 }, ptr %ts, i32 0, i32 0
    %nsec_ptr = getelementptr { i64, i64 }, ptr %ts, i32 0, i32 1
    store i64 %sec, ptr %sec_ptr, align 8
    store i64 %nsec, ptr %nsec_ptr, align 8
    %_ = call i32 @nanosleep(ptr %ts, ptr null)
    br label %done

done:
    ret void
}
