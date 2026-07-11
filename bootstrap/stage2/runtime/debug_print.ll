; debug_print.ll — Temporary debug output for compiler debugging
; Writes i64 value as decimal to stderr (fd 2)

declare i64 @write(i32, ptr, i64)

@.dbg_buf = private unnamed_addr global [24 x i8] zeroinitializer
@.dbg_nl = private unnamed_addr constant [1 x i8] c"\0A"

define i64 @__vela_print_i64(i64 %val) {
entry:
  %buf = alloca [24 x i8], align 1
  %is_neg = icmp slt i64 %val, 0
  %abs_val = select i1 %is_neg, i64 0, i64 %val
  %real_val = sub i64 0, %val
  %use_val = select i1 %is_neg, i64 %real_val, i64 %val
  ; write digits right-to-left
  %end_ptr = getelementptr [24 x i8], ptr %buf, i32 0, i32 23
  store i8 10, ptr %end_ptr, align 1
  br label %loop

loop:
  %pos = phi i32 [ 22, %entry ], [ %pos_dec, %loop ]
  %cur = phi i64 [ %use_val, %entry ], [ %next, %loop ]
  %digit = urem i64 %cur, 10
  %ch = add i64 %digit, 48
  %ch8 = trunc i64 %ch to i8
  %slot = getelementptr [24 x i8], ptr %buf, i32 0, i32 %pos
  store i8 %ch8, ptr %slot, align 1
  %next = udiv i64 %cur, 10
  %pos_dec = sub i32 %pos, 1
  %done = icmp eq i64 %next, 0
  br i1 %done, label %write_sign, label %loop

write_sign:
  br i1 %is_neg, label %add_minus, label %do_write

add_minus:
  %minus_slot = getelementptr [24 x i8], ptr %buf, i32 0, i32 %pos_dec
  store i8 45, ptr %minus_slot, align 1
  %pos_final_neg = sub i32 %pos_dec, 1
  br label %do_write

do_write:
  %start_pos = phi i32 [ %pos_dec, %write_sign ], [ %pos_final_neg, %add_minus ]
  %real_start = add i32 %start_pos, 1
  %start_ptr = getelementptr [24 x i8], ptr %buf, i32 0, i32 %real_start
  %len32 = sub i32 24, %real_start
  %len = zext i32 %len32 to i64
  call i64 @write(i32 2, ptr %start_ptr, i64 %len)
  ret i64 0
}
