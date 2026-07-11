; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier2/structural_pool.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier2/structural_pool.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @__vela_page_alloc(i64)

declare i64 @__tui_buf_store(i64, i64, i64)

declare i64 @__json_pool_acquire(i64)

declare i64 @__json_pool_release(i64, i64)

declare i64 @__json_pool_size()

define i64 @json_pool_acquire(i64 %0) {
entry:
  %min_cap = alloca i64, align 8
  store i64 %0, ptr %min_cap, align 4
  %cap = alloca i64, align 8
  %min_cap1 = load i64, ptr %min_cap, align 4
  store i64 %min_cap1, ptr %cap, align 4
  %cap2 = load i64, ptr %cap, align 4
  %lt = icmp slt i64 %cap2, 4096
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 4096, ptr %cap, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 4096, %then ], [ 0, %else ]
  %rounded = alloca i64, align 8
  store i64 4096, ptr %rounded, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge
  %rounded3 = load i64, ptr %rounded, align 4
  %cap4 = load i64, ptr %cap, align 4
  %lt5 = icmp slt i64 %rounded3, %cap4
  %lt.i646 = zext i1 %lt5 to i64
  %cond7 = trunc i64 %lt.i646 to i1
  br i1 %cond7, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %rounded8 = load i64, ptr %rounded, align 4
  %mul = mul i64 %rounded8, 2
  store i64 %mul, ptr %rounded, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %rounded9 = load i64, ptr %rounded, align 4
  store i64 %rounded9, ptr %cap, align 4
  %cap10 = load i64, ptr %cap, align 4
  %call = call i64 @__json_pool_acquire(i64 %cap10)
  %ne = icmp ne i64 %call, 0
  %ne.i64 = zext i1 %ne to i64
  %cond11 = trunc i64 %ne.i64 to i1
  br i1 %cond11, label %then12, label %else13

then12:                                           ; preds = %while.end
  ret i64 %call

else13:                                           ; preds = %while.end
  br label %merge14

merge14:                                          ; preds = %else13
  %cap15 = load i64, ptr %cap, align 4
  %mul16 = mul i64 %cap15, 4
  %add = add i64 8, %mul16
  %call17 = call i64 @__vela_page_alloc(i64 %add)
  %call18 = call i64 @__tui_buf_store(i64 %call17, i64 0, i64 0)
  ret i64 %call17
}

define i64 @json_pool_release(i64 %0, i64 %1) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %cap = alloca i64, align 8
  store i64 %1, ptr %cap, align 4
  %handle1 = load i64, ptr %handle, align 4
  %eq = icmp eq i64 %handle1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %rounded = alloca i64, align 8
  store i64 4096, ptr %rounded, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge
  %rounded2 = load i64, ptr %rounded, align 4
  %cap3 = load i64, ptr %cap, align 4
  %lt = icmp slt i64 %rounded2, %cap3
  %lt.i64 = zext i1 %lt to i64
  %cond4 = trunc i64 %lt.i64 to i1
  br i1 %cond4, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %rounded5 = load i64, ptr %rounded, align 4
  %mul = mul i64 %rounded5, 2
  store i64 %mul, ptr %rounded, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %handle6 = load i64, ptr %handle, align 4
  %rounded7 = load i64, ptr %rounded, align 4
  %call = call i64 @__json_pool_release(i64 %handle6, i64 %rounded7)
  ret i64 0
}

define i64 @json_pool_size() {
entry:
  %call = call i64 @__json_pool_size()
  ret i64 %call
}

declare i64 @json_structural_scan_branchless_into(i64, i64)

declare i64 @strlen(i64)

define i64 @json_structural_scan_branchless_pooled(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %gt = icmp sgt i64 %call, 2147483647
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call2 = call i64 @json_pool_acquire(i64 64)
  ret i64 %call2

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call3 = call i64 @json_pool_acquire(i64 %call)
  %input4 = load i64, ptr %input, align 4
  %call5 = call i64 @json_structural_scan_branchless_into(i64 %input4, i64 %call3)
  ret i64 %call3
}
