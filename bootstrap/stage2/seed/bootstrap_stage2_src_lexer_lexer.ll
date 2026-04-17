; ModuleID = 'bootstrap/stage2/src/lexer/lexer.vl'
source_filename = "bootstrap/stage2/src/lexer/lexer.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c";\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"..=\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"...\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=>\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"!\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"<<=\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<<\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.27 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c">>=\00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">>\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+=\00" }>
@.vstr.32 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+%\00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+|\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"->\00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-=\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-%\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-|\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*=\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*%\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*|\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"/=\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"%=\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"&=\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"|=\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"^=\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"??\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>

define i64 @Lexer.__field_get_source(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %source = load i64, ptr %f.ptr, align 8
  ret i64 %source
}

define i64 @Lexer.__field_set_source(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_filename(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %filename = load i64, ptr %f.ptr, align 8
  ret i64 %filename
}

define i64 @Lexer.__field_set_filename(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @Lexer.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_read_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %read_pos = load i64, ptr %f.ptr, align 8
  ret i64 %read_pos
}

define i64 @Lexer.__field_set_read_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_ch(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %ch = load i64, ptr %f.ptr, align 8
  ret i64 %ch
}

define i64 @Lexer.__field_set_ch(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Lexer.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %col = load i64, ptr %f.ptr, align 8
  ret i64 %col
}

define i64 @Lexer.__field_set_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_prev_ends(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %prev_ends = load i64, ptr %f.ptr, align 8
  ret i64 %prev_ends
}

define i64 @Lexer.__field_set_prev_ends(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Lexer.new(ptr %0, ptr %1) !dbg !2 {
entry:
  %source = alloca ptr, align 8
  store ptr %0, ptr %source, align 8
  %filename = alloca ptr, align 8
  store ptr %1, ptr %filename, align 8
  %l = alloca ptr, align 8, !dbg !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !8
  %source1 = load ptr, ptr %source, align 8, !dbg !8
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !8
  store i64 %v.i64, ptr %field, align 8, !dbg !8
  %filename2 = load ptr, ptr %filename, align 8, !dbg !8
  %v.i643 = ptrtoint ptr %filename2 to i64, !dbg !8
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !8
  store i64 %v.i643, ptr %field4, align 8, !dbg !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !8
  store i64 0, ptr %field5, align 8, !dbg !8
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !8
  store i64 0, ptr %field6, align 8, !dbg !8
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !8
  store i64 -1, ptr %field7, align 8, !dbg !8
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !8
  store i64 1, ptr %field8, align 8, !dbg !8
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !8
  store i64 0, ptr %field9, align 8, !dbg !8
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !8
  store i64 0, ptr %field10, align 8, !dbg !8
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !8
  store i64 %struct.i64, ptr %l, align 8, !dbg !8
    #dbg_declare(ptr %l, !6, !DIExpression(), !9)
  %l11 = load ptr, ptr %l, align 8, !dbg !8
  %v.i6412 = ptrtoint ptr %l11 to i64, !dbg !8
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !8
  call void @Lexer.advance(ptr %a.ptr), !dbg !8
  %l13 = load ptr, ptr %l, align 8, !dbg !10
  %v.i6414 = ptrtoint ptr %l13 to i64, !dbg !10
  %ret.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10
}

declare noalias ptr @malloc(i32)

define void @Lexer.advance(ptr %0) !dbg !11 {
entry:
  %self = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %self, align 8, !dbg !10
  %self1 = load ptr, ptr %self, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !10
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !10
  %read_pos = load i64, ptr %field, align 8, !dbg !10
  %self2 = load ptr, ptr %self, align 8, !dbg !10
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !10
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !10
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !10
  %source = load i64, ptr %field5, align 8, !dbg !10
  %call = call i64 @strlen(i64 %source), !dbg !10
  %ge = icmp sge i64 %read_pos, %call, !dbg !10
  %ge.i64 = zext i1 %ge to i64, !dbg !10
  %cond = trunc i64 %ge.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %self6 = load ptr, ptr %self, align 8, !dbg !12
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !12
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !12
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !12
  store i64 -1, ptr %field9, align 8, !dbg !12
  %self10 = load ptr, ptr %self, align 8, !dbg !13
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !13
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !13
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !13
  %source14 = load i64, ptr %field13, align 8, !dbg !13
  %call15 = call i64 @strlen(i64 %source14), !dbg !13
  %self16 = load ptr, ptr %self, align 8, !dbg !13
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !13
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !13
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !13
  store i64 %call15, ptr %field19, align 8, !dbg !13
  %self20 = load ptr, ptr %self, align 8, !dbg !14
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !14
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !14
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !14
  %fcur = load i64, ptr %field23, align 8, !dbg !14
  %addaug = add i64 %fcur, 1, !dbg !14
  store i64 %addaug, ptr %field23, align 8, !dbg !14
  ret void, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %self24 = load ptr, ptr %self, align 8, !dbg !16
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !16
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !16
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !16
  %source28 = load i64, ptr %field27, align 8, !dbg !16
  %self29 = load ptr, ptr %self, align 8, !dbg !16
  %v.i6430 = ptrtoint ptr %self29 to i64, !dbg !16
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !16
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !16
  %read_pos33 = load i64, ptr %field32, align 8, !dbg !16
  %call34 = call i64 @byte_at(i64 %source28, i64 %read_pos33), !dbg !16
  %self35 = load ptr, ptr %self, align 8, !dbg !16
  %v.i6436 = ptrtoint ptr %self35 to i64, !dbg !16
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !16
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !16
  store i64 %call34, ptr %field38, align 8, !dbg !16
  %self39 = load ptr, ptr %self, align 8, !dbg !17
  %v.i6440 = ptrtoint ptr %self39 to i64, !dbg !17
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !17
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !17
  %read_pos43 = load i64, ptr %field42, align 8, !dbg !17
  %self44 = load ptr, ptr %self, align 8, !dbg !17
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !17
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !17
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !17
  store i64 %read_pos43, ptr %field47, align 8, !dbg !17
  %self48 = load ptr, ptr %self, align 8, !dbg !18
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !18
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !18
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !18
  %fcur52 = load i64, ptr %field51, align 8, !dbg !18
  %addaug53 = add i64 %fcur52, 1, !dbg !18
  store i64 %addaug53, ptr %field51, align 8, !dbg !18
  %self54 = load ptr, ptr %self, align 8, !dbg !19
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !19
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !19
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 6, !dbg !19
  %fcur58 = load i64, ptr %field57, align 8, !dbg !19
  %addaug59 = add i64 %fcur58, 1, !dbg !19
  store i64 %addaug59, ptr %field57, align 8, !dbg !19
  ret void, !dbg !19
}

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

define i32 @Lexer.peek(ptr %0) !dbg !20 {
entry:
  %self = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %self, align 8, !dbg !19
  %self1 = load ptr, ptr %self, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !19
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %read_pos = load i64, ptr %field, align 8, !dbg !19
  %self2 = load ptr, ptr %self, align 8, !dbg !19
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !19
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !19
  %source = load i64, ptr %field5, align 8, !dbg !19
  %call = call i64 @strlen(i64 %source), !dbg !19
  %ge = icmp sge i64 %read_pos, %call, !dbg !19
  %ge.i64 = zext i1 %ge to i64, !dbg !19
  %cond = trunc i64 %ge.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i32 -1, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %self6 = load ptr, ptr %self, align 8, !dbg !22
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !22
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !22
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !22
  %source10 = load i64, ptr %field9, align 8, !dbg !22
  %self11 = load ptr, ptr %self, align 8, !dbg !22
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !22
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !22
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !22
  %read_pos15 = load i64, ptr %field14, align 8, !dbg !22
  %call16 = call i64 @byte_at(i64 %source10, i64 %read_pos15), !dbg !22
  %r.i32 = trunc i64 %call16 to i32, !dbg !22
  ret i32 %r.i32, !dbg !22
}

define i32 @Lexer.peek2(ptr %0) !dbg !23 {
entry:
  %self = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %self, align 8, !dbg !22
  %self1 = load ptr, ptr %self, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !26
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !26
  %read_pos = load i64, ptr %field, align 8, !dbg !26
  %add = add i64 %read_pos, 1, !dbg !26
  %p = alloca i64, align 8, !dbg !26
  store i64 %add, ptr %p, align 8, !dbg !26
    #dbg_declare(ptr %p, !25, !DIExpression(), !27)
  %self2 = load ptr, ptr %self, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !26
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !26
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !26
  %source = load i64, ptr %field5, align 8, !dbg !26
  %call = call i64 @strlen(i64 %source), !dbg !26
  %ge = icmp sge i64 %add, %call, !dbg !26
  %ge.i64 = zext i1 %ge to i64, !dbg !26
  %cond = trunc i64 %ge.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret i32 -1, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %self6 = load ptr, ptr %self, align 8, !dbg !29
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !29
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !29
  %source10 = load i64, ptr %field9, align 8, !dbg !29
  %call11 = call i64 @byte_at(i64 %source10, i64 %add), !dbg !29
  %r.i32 = trunc i64 %call11 to i32, !dbg !29
  ret i32 %r.i32, !dbg !29
}

define i64 @Lexer.cur_pos(ptr %0) !dbg !30 {
entry:
  %self = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %self, align 8, !dbg !29
  %self1 = load ptr, ptr %self, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !31
  %filename = load i64, ptr %field, align 8, !dbg !31
  %self2 = load ptr, ptr %self, align 8, !dbg !31
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !31
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !31
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !31
  %line = load i64, ptr %field5, align 8, !dbg !31
  %self6 = load ptr, ptr %self, align 8, !dbg !31
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !31
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !31
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 6, !dbg !31
  %col = load i64, ptr %field9, align 8, !dbg !31
  %self10 = load ptr, ptr %self, align 8, !dbg !31
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !31
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !31
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !31
  %pos = load i64, ptr %field13, align 8, !dbg !31
  %call = call i64 @Pos.new(i64 %filename, i64 %line, i64 %col, i64 %pos), !dbg !31
  ret i64 %call, !dbg !31
}

declare i64 @Pos.new(i64, i64, i64, i64)

define i64 @Lexer.make_token(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !32 {
entry:
  %self = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %self, align 8, !dbg !31
  %kind = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %kind, align 8, !dbg !31
  %lexeme = alloca ptr, align 8, !dbg !31
  store ptr %2, ptr %lexeme, align 8, !dbg !31
  %pos = alloca i64, align 8, !dbg !31
  store i64 %3, ptr %pos, align 8, !dbg !31
  %kind1 = load i64, ptr %kind, align 8, !dbg !33
  %lexeme2 = load ptr, ptr %lexeme, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %lexeme2 to i64, !dbg !33
  %pos3 = load i64, ptr %pos, align 8, !dbg !33
  %call = call i64 @Token.new(i64 %kind1, i64 %v.i64, i64 %pos3), !dbg !33
  ret i64 %call, !dbg !33
}

declare i64 @Token.new(i64, i64, i64)

define ptr @Lexer.tokenize(ptr %0) !dbg !34 {
entry:
  %self = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %self, align 8, !dbg !33
  %tokens = alloca i64, align 8, !dbg !38
  %call = call i64 @List.new(), !dbg !38
  store i64 %call, ptr %tokens, align 8, !dbg !38
    #dbg_declare(ptr %tokens, !36, !DIExpression(), !39)
  br label %while.cond, !dbg !40

while.cond:                                       ; preds = %merge, %entry
  br i1 true, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %while.cond
  %self1 = load ptr, ptr %self, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !41
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %call2 = call i64 @Lexer.next_token(ptr %a.ptr), !dbg !41
  %t = alloca i64, align 8, !dbg !41
  store i64 %call2, ptr %t, align 8, !dbg !41
    #dbg_declare(ptr %t, !37, !DIExpression(), !42)
  %tokens3 = load i64, ptr %tokens, align 8, !dbg !41
  %call4 = call i64 @List.push(i64 %tokens3, i64 %call2), !dbg !41
  %call5 = call i64 @Token.__field_get_kind(i64 %call2), !dbg !41
  %etag = call i64 @TokenKind.EOF(), !dbg !41
  %eq = icmp eq i64 %call5, %etag, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

while.end:                                        ; preds = %then, %while.cond
  %tokens6 = load i64, ptr %tokens, align 8, !dbg !43
  %ret.ptr = inttoptr i64 %tokens6 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43

then:                                             ; preds = %while.body
  br label %while.end, !dbg !44

else:                                             ; preds = %while.body
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !44
  br label %while.cond, !dbg !44

post.break:                                       ; No predecessors!
  br label %merge, !dbg !44
}

declare i64 @List.new()

define i64 @Lexer.next_token(ptr %0) !dbg !45 {
entry:
  %self = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %self, align 8, !dbg !43
  %self1 = load ptr, ptr %self, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !43
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  call void @Lexer.skip_whitespace_and_comments(ptr %a.ptr), !dbg !43
  %self2 = load ptr, ptr %self, align 8, !dbg !50
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !50
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !50
  %call = call i64 @Lexer.cur_pos(ptr %a.ptr4), !dbg !50
  %pos = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %pos, align 8, !dbg !50
    #dbg_declare(ptr %pos, !47, !DIExpression(), !51)
  %self5 = load ptr, ptr %self, align 8, !dbg !50
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !50
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !50
  %ch = load i64, ptr %field, align 8, !dbg !50
  %eq = icmp eq i64 %ch, 10, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  %self7 = load ptr, ptr %self, align 8, !dbg !50
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !50
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !50
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 7, !dbg !50
  %prev_ends = load i64, ptr %field10, align 8, !dbg !50
  %cond11 = trunc i64 %prev_ends to i1, !dbg !50
  br i1 %cond11, label %then12, label %else13, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %self35 = load ptr, ptr %self, align 8, !dbg !52
  %v.i6436 = ptrtoint ptr %self35 to i64, !dbg !52
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !52
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !52
  %ch39 = load i64, ptr %field38, align 8, !dbg !52
  %eq40 = icmp eq i64 %ch39, -1, !dbg !52
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !52
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !52
  br i1 %cond42, label %then43, label %else44, !dbg !52

then12:                                           ; preds = %then
  %self15 = load ptr, ptr %self, align 8, !dbg !53
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !53
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !53
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 7, !dbg !53
  store i64 0, ptr %field18, align 8, !dbg !53
  %self19 = load ptr, ptr %self, align 8, !dbg !53
  %v.i6420 = ptrtoint ptr %self19 to i64, !dbg !53
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !53
  call void @Lexer.consume_newline(ptr %a.ptr21), !dbg !53
  %self22 = load ptr, ptr %self, align 8, !dbg !54
  %v.i6423 = ptrtoint ptr %self22 to i64, !dbg !54
  %etag = call i64 @TokenKind.Newline(), !dbg !54
  %a.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !54
  %a.ptr25 = inttoptr i64 %etag to ptr, !dbg !54
  %a.ptr26 = inttoptr i64 %call to ptr, !dbg !54
  %call27 = call i64 @Lexer.make_token(ptr %a.ptr24, ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr %a.ptr26), !dbg !54
  ret i64 %call27, !dbg !54

else13:                                           ; preds = %then
  br label %merge14, !dbg !54

merge14:                                          ; preds = %else13
  %self28 = load ptr, ptr %self, align 8, !dbg !54
  %v.i6429 = ptrtoint ptr %self28 to i64, !dbg !54
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !54
  call void @Lexer.consume_newline(ptr %a.ptr30), !dbg !54
  %self31 = load ptr, ptr %self, align 8, !dbg !52
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !52
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !52
  %call34 = call i64 @Lexer.next_token(ptr %a.ptr33), !dbg !52
  ret i64 %call34, !dbg !52

then43:                                           ; preds = %merge
  %self46 = load ptr, ptr %self, align 8, !dbg !52
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !52
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !52
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 7, !dbg !52
  %prev_ends50 = load i64, ptr %field49, align 8, !dbg !52
  %cond51 = trunc i64 %prev_ends50 to i1, !dbg !52
  br i1 %cond51, label %then52, label %else53, !dbg !52

else44:                                           ; preds = %merge
  br label %merge45, !dbg !55

merge45:                                          ; preds = %else44
  %tok = alloca i64, align 8, !dbg !56
  %self73 = load ptr, ptr %self, align 8, !dbg !56
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !56
  %etag75 = call i64 @TokenKind.Illegal(), !dbg !56
  %a.ptr76 = inttoptr i64 %v.i6474 to ptr, !dbg !56
  %a.ptr77 = inttoptr i64 %etag75 to ptr, !dbg !56
  %a.ptr78 = inttoptr i64 %call to ptr, !dbg !56
  %call79 = call i64 @Lexer.make_token(ptr %a.ptr76, ptr %a.ptr77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr78), !dbg !56
  store i64 %call79, ptr %tok, align 8, !dbg !56
    #dbg_declare(ptr %tok, !48, !DIExpression(), !57)
  %self80 = load ptr, ptr %self, align 8, !dbg !56
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !56
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !56
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 4, !dbg !56
  %ch84 = load i64, ptr %field83, align 8, !dbg !56
  %eq85 = icmp eq i64 %ch84, 40, !dbg !56
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !56
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !56
  br i1 %cond87, label %then88, label %else89, !dbg !56

then52:                                           ; preds = %then43
  %self55 = load ptr, ptr %self, align 8, !dbg !58
  %v.i6456 = ptrtoint ptr %self55 to i64, !dbg !58
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !58
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 7, !dbg !58
  store i64 0, ptr %field58, align 8, !dbg !58
  %self59 = load ptr, ptr %self, align 8, !dbg !59
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !59
  %etag61 = call i64 @TokenKind.Newline(), !dbg !59
  %a.ptr62 = inttoptr i64 %v.i6460 to ptr, !dbg !59
  %a.ptr63 = inttoptr i64 %etag61 to ptr, !dbg !59
  %a.ptr64 = inttoptr i64 %call to ptr, !dbg !59
  %call65 = call i64 @Lexer.make_token(ptr %a.ptr62, ptr %a.ptr63, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr64), !dbg !59
  ret i64 %call65, !dbg !59

else53:                                           ; preds = %then43
  br label %merge54, !dbg !59

merge54:                                          ; preds = %else53
  %self66 = load ptr, ptr %self, align 8, !dbg !55
  %v.i6467 = ptrtoint ptr %self66 to i64, !dbg !55
  %etag68 = call i64 @TokenKind.EOF(), !dbg !55
  %a.ptr69 = inttoptr i64 %v.i6467 to ptr, !dbg !55
  %a.ptr70 = inttoptr i64 %etag68 to ptr, !dbg !55
  %a.ptr71 = inttoptr i64 %call to ptr, !dbg !55
  %call72 = call i64 @Lexer.make_token(ptr %a.ptr69, ptr %a.ptr70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), ptr %a.ptr71), !dbg !55
  ret i64 %call72, !dbg !55

then88:                                           ; preds = %merge45
  %self91 = load ptr, ptr %self, align 8, !dbg !60
  %v.i6492 = ptrtoint ptr %self91 to i64, !dbg !60
  %etag93 = call i64 @TokenKind.LParen(), !dbg !60
  %a.ptr94 = inttoptr i64 %v.i6492 to ptr, !dbg !60
  %a.ptr95 = inttoptr i64 %etag93 to ptr, !dbg !60
  %a.ptr96 = inttoptr i64 %call to ptr, !dbg !60
  %call97 = call i64 @Lexer.make_token(ptr %a.ptr94, ptr %a.ptr95, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr96), !dbg !60
  store i64 %call97, ptr %tok, align 8, !dbg !60
  %self98 = load ptr, ptr %self, align 8, !dbg !60
  %v.i6499 = ptrtoint ptr %self98 to i64, !dbg !60
  %a.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !60
  call void @Lexer.advance(ptr %a.ptr100), !dbg !60
  br label %merge90, !dbg !60

else89:                                           ; preds = %merge45
  %self101 = load ptr, ptr %self, align 8, !dbg !60
  %v.i64102 = ptrtoint ptr %self101 to i64, !dbg !60
  %s.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !60
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 4, !dbg !60
  %ch105 = load i64, ptr %field104, align 8, !dbg !60
  %eq106 = icmp eq i64 %ch105, 41, !dbg !60
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !60
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !60
  br i1 %cond108, label %then109, label %else110, !dbg !60

merge90:                                          ; preds = %merge111, %then88
  %ifval1452 = phi i64 [ 0, %then88 ], [ %ifval1451, %merge111 ], !dbg !61
  %tok1453 = load i64, ptr %tok, align 8, !dbg !62
  %call1454 = call i64 @Token.__field_get_kind(i64 %tok1453), !dbg !62
  %call1455 = call i64 @ends_stmt(i64 %call1454), !dbg !62
  %self1456 = load ptr, ptr %self, align 8, !dbg !62
  %v.i641457 = ptrtoint ptr %self1456 to i64, !dbg !62
  %s.ptr1458 = inttoptr i64 %v.i641457 to ptr, !dbg !62
  %field1459 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1458, i32 0, i32 7, !dbg !62
  store i64 %call1455, ptr %field1459, align 8, !dbg !62
  %tok1460 = load i64, ptr %tok, align 8, !dbg !63
  ret i64 %tok1460, !dbg !63

then109:                                          ; preds = %else89
  %self112 = load ptr, ptr %self, align 8, !dbg !64
  %v.i64113 = ptrtoint ptr %self112 to i64, !dbg !64
  %etag114 = call i64 @TokenKind.RParen(), !dbg !64
  %a.ptr115 = inttoptr i64 %v.i64113 to ptr, !dbg !64
  %a.ptr116 = inttoptr i64 %etag114 to ptr, !dbg !64
  %a.ptr117 = inttoptr i64 %call to ptr, !dbg !64
  %call118 = call i64 @Lexer.make_token(ptr %a.ptr115, ptr %a.ptr116, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr117), !dbg !64
  store i64 %call118, ptr %tok, align 8, !dbg !64
  %self119 = load ptr, ptr %self, align 8, !dbg !64
  %v.i64120 = ptrtoint ptr %self119 to i64, !dbg !64
  %a.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !64
  call void @Lexer.advance(ptr %a.ptr121), !dbg !64
  br label %merge111, !dbg !64

else110:                                          ; preds = %else89
  %self122 = load ptr, ptr %self, align 8, !dbg !64
  %v.i64123 = ptrtoint ptr %self122 to i64, !dbg !64
  %s.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !64
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 4, !dbg !64
  %ch126 = load i64, ptr %field125, align 8, !dbg !64
  %eq127 = icmp eq i64 %ch126, 123, !dbg !64
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !64
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !64
  br i1 %cond129, label %then130, label %else131, !dbg !64

merge111:                                         ; preds = %merge132, %then109
  %ifval1451 = phi i64 [ 0, %then109 ], [ %ifval1450, %merge132 ], !dbg !61
  br label %merge90, !dbg !61

then130:                                          ; preds = %else110
  %self133 = load ptr, ptr %self, align 8, !dbg !65
  %v.i64134 = ptrtoint ptr %self133 to i64, !dbg !65
  %etag135 = call i64 @TokenKind.LBrace(), !dbg !65
  %a.ptr136 = inttoptr i64 %v.i64134 to ptr, !dbg !65
  %a.ptr137 = inttoptr i64 %etag135 to ptr, !dbg !65
  %a.ptr138 = inttoptr i64 %call to ptr, !dbg !65
  %call139 = call i64 @Lexer.make_token(ptr %a.ptr136, ptr %a.ptr137, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr %a.ptr138), !dbg !65
  store i64 %call139, ptr %tok, align 8, !dbg !65
  %self140 = load ptr, ptr %self, align 8, !dbg !65
  %v.i64141 = ptrtoint ptr %self140 to i64, !dbg !65
  %a.ptr142 = inttoptr i64 %v.i64141 to ptr, !dbg !65
  call void @Lexer.advance(ptr %a.ptr142), !dbg !65
  br label %merge132, !dbg !65

else131:                                          ; preds = %else110
  %self143 = load ptr, ptr %self, align 8, !dbg !65
  %v.i64144 = ptrtoint ptr %self143 to i64, !dbg !65
  %s.ptr145 = inttoptr i64 %v.i64144 to ptr, !dbg !65
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 4, !dbg !65
  %ch147 = load i64, ptr %field146, align 8, !dbg !65
  %eq148 = icmp eq i64 %ch147, 125, !dbg !65
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !65
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !65
  br i1 %cond150, label %then151, label %else152, !dbg !65

merge132:                                         ; preds = %merge153, %then130
  %ifval1450 = phi i64 [ 0, %then130 ], [ %ifval1449, %merge153 ], !dbg !61
  br label %merge111, !dbg !61

then151:                                          ; preds = %else131
  %self154 = load ptr, ptr %self, align 8, !dbg !66
  %v.i64155 = ptrtoint ptr %self154 to i64, !dbg !66
  %etag156 = call i64 @TokenKind.RBrace(), !dbg !66
  %a.ptr157 = inttoptr i64 %v.i64155 to ptr, !dbg !66
  %a.ptr158 = inttoptr i64 %etag156 to ptr, !dbg !66
  %a.ptr159 = inttoptr i64 %call to ptr, !dbg !66
  %call160 = call i64 @Lexer.make_token(ptr %a.ptr157, ptr %a.ptr158, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), ptr %a.ptr159), !dbg !66
  store i64 %call160, ptr %tok, align 8, !dbg !66
  %self161 = load ptr, ptr %self, align 8, !dbg !66
  %v.i64162 = ptrtoint ptr %self161 to i64, !dbg !66
  %a.ptr163 = inttoptr i64 %v.i64162 to ptr, !dbg !66
  call void @Lexer.advance(ptr %a.ptr163), !dbg !66
  br label %merge153, !dbg !66

else152:                                          ; preds = %else131
  %self164 = load ptr, ptr %self, align 8, !dbg !66
  %v.i64165 = ptrtoint ptr %self164 to i64, !dbg !66
  %s.ptr166 = inttoptr i64 %v.i64165 to ptr, !dbg !66
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 4, !dbg !66
  %ch168 = load i64, ptr %field167, align 8, !dbg !66
  %eq169 = icmp eq i64 %ch168, 91, !dbg !66
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !66
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !66
  br i1 %cond171, label %then172, label %else173, !dbg !66

merge153:                                         ; preds = %merge174, %then151
  %ifval1449 = phi i64 [ 0, %then151 ], [ %ifval1448, %merge174 ], !dbg !61
  br label %merge132, !dbg !61

then172:                                          ; preds = %else152
  %self175 = load ptr, ptr %self, align 8, !dbg !67
  %v.i64176 = ptrtoint ptr %self175 to i64, !dbg !67
  %etag177 = call i64 @TokenKind.LBracket(), !dbg !67
  %a.ptr178 = inttoptr i64 %v.i64176 to ptr, !dbg !67
  %a.ptr179 = inttoptr i64 %etag177 to ptr, !dbg !67
  %a.ptr180 = inttoptr i64 %call to ptr, !dbg !67
  %call181 = call i64 @Lexer.make_token(ptr %a.ptr178, ptr %a.ptr179, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), ptr %a.ptr180), !dbg !67
  store i64 %call181, ptr %tok, align 8, !dbg !67
  %self182 = load ptr, ptr %self, align 8, !dbg !67
  %v.i64183 = ptrtoint ptr %self182 to i64, !dbg !67
  %a.ptr184 = inttoptr i64 %v.i64183 to ptr, !dbg !67
  call void @Lexer.advance(ptr %a.ptr184), !dbg !67
  br label %merge174, !dbg !67

else173:                                          ; preds = %else152
  %self185 = load ptr, ptr %self, align 8, !dbg !67
  %v.i64186 = ptrtoint ptr %self185 to i64, !dbg !67
  %s.ptr187 = inttoptr i64 %v.i64186 to ptr, !dbg !67
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 4, !dbg !67
  %ch189 = load i64, ptr %field188, align 8, !dbg !67
  %eq190 = icmp eq i64 %ch189, 93, !dbg !67
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !67
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !67
  br i1 %cond192, label %then193, label %else194, !dbg !67

merge174:                                         ; preds = %merge195, %then172
  %ifval1448 = phi i64 [ 0, %then172 ], [ %ifval1447, %merge195 ], !dbg !61
  br label %merge153, !dbg !61

then193:                                          ; preds = %else173
  %self196 = load ptr, ptr %self, align 8, !dbg !68
  %v.i64197 = ptrtoint ptr %self196 to i64, !dbg !68
  %etag198 = call i64 @TokenKind.RBracket(), !dbg !68
  %a.ptr199 = inttoptr i64 %v.i64197 to ptr, !dbg !68
  %a.ptr200 = inttoptr i64 %etag198 to ptr, !dbg !68
  %a.ptr201 = inttoptr i64 %call to ptr, !dbg !68
  %call202 = call i64 @Lexer.make_token(ptr %a.ptr199, ptr %a.ptr200, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), ptr %a.ptr201), !dbg !68
  store i64 %call202, ptr %tok, align 8, !dbg !68
  %self203 = load ptr, ptr %self, align 8, !dbg !68
  %v.i64204 = ptrtoint ptr %self203 to i64, !dbg !68
  %a.ptr205 = inttoptr i64 %v.i64204 to ptr, !dbg !68
  call void @Lexer.advance(ptr %a.ptr205), !dbg !68
  br label %merge195, !dbg !68

else194:                                          ; preds = %else173
  %self206 = load ptr, ptr %self, align 8, !dbg !68
  %v.i64207 = ptrtoint ptr %self206 to i64, !dbg !68
  %s.ptr208 = inttoptr i64 %v.i64207 to ptr, !dbg !68
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 4, !dbg !68
  %ch210 = load i64, ptr %field209, align 8, !dbg !68
  %eq211 = icmp eq i64 %ch210, 44, !dbg !68
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !68
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !68
  br i1 %cond213, label %then214, label %else215, !dbg !68

merge195:                                         ; preds = %merge216, %then193
  %ifval1447 = phi i64 [ 0, %then193 ], [ %ifval1446, %merge216 ], !dbg !61
  br label %merge174, !dbg !61

then214:                                          ; preds = %else194
  %self217 = load ptr, ptr %self, align 8, !dbg !69
  %v.i64218 = ptrtoint ptr %self217 to i64, !dbg !69
  %etag219 = call i64 @TokenKind.Comma(), !dbg !69
  %a.ptr220 = inttoptr i64 %v.i64218 to ptr, !dbg !69
  %a.ptr221 = inttoptr i64 %etag219 to ptr, !dbg !69
  %a.ptr222 = inttoptr i64 %call to ptr, !dbg !69
  %call223 = call i64 @Lexer.make_token(ptr %a.ptr220, ptr %a.ptr221, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), ptr %a.ptr222), !dbg !69
  store i64 %call223, ptr %tok, align 8, !dbg !69
  %self224 = load ptr, ptr %self, align 8, !dbg !69
  %v.i64225 = ptrtoint ptr %self224 to i64, !dbg !69
  %a.ptr226 = inttoptr i64 %v.i64225 to ptr, !dbg !69
  call void @Lexer.advance(ptr %a.ptr226), !dbg !69
  br label %merge216, !dbg !69

else215:                                          ; preds = %else194
  %self227 = load ptr, ptr %self, align 8, !dbg !69
  %v.i64228 = ptrtoint ptr %self227 to i64, !dbg !69
  %s.ptr229 = inttoptr i64 %v.i64228 to ptr, !dbg !69
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr229, i32 0, i32 4, !dbg !69
  %ch231 = load i64, ptr %field230, align 8, !dbg !69
  %eq232 = icmp eq i64 %ch231, 58, !dbg !69
  %eq.i64233 = zext i1 %eq232 to i64, !dbg !69
  %cond234 = trunc i64 %eq.i64233 to i1, !dbg !69
  br i1 %cond234, label %then235, label %else236, !dbg !69

merge216:                                         ; preds = %merge237, %then214
  %ifval1446 = phi i64 [ 0, %then214 ], [ %ifval1445, %merge237 ], !dbg !61
  br label %merge195, !dbg !61

then235:                                          ; preds = %else215
  %self238 = load ptr, ptr %self, align 8, !dbg !70
  %v.i64239 = ptrtoint ptr %self238 to i64, !dbg !70
  %etag240 = call i64 @TokenKind.Colon(), !dbg !70
  %a.ptr241 = inttoptr i64 %v.i64239 to ptr, !dbg !70
  %a.ptr242 = inttoptr i64 %etag240 to ptr, !dbg !70
  %a.ptr243 = inttoptr i64 %call to ptr, !dbg !70
  %call244 = call i64 @Lexer.make_token(ptr %a.ptr241, ptr %a.ptr242, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), ptr %a.ptr243), !dbg !70
  store i64 %call244, ptr %tok, align 8, !dbg !70
  %self245 = load ptr, ptr %self, align 8, !dbg !70
  %v.i64246 = ptrtoint ptr %self245 to i64, !dbg !70
  %a.ptr247 = inttoptr i64 %v.i64246 to ptr, !dbg !70
  call void @Lexer.advance(ptr %a.ptr247), !dbg !70
  br label %merge237, !dbg !70

else236:                                          ; preds = %else215
  %self248 = load ptr, ptr %self, align 8, !dbg !70
  %v.i64249 = ptrtoint ptr %self248 to i64, !dbg !70
  %s.ptr250 = inttoptr i64 %v.i64249 to ptr, !dbg !70
  %field251 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr250, i32 0, i32 4, !dbg !70
  %ch252 = load i64, ptr %field251, align 8, !dbg !70
  %eq253 = icmp eq i64 %ch252, 59, !dbg !70
  %eq.i64254 = zext i1 %eq253 to i64, !dbg !70
  %cond255 = trunc i64 %eq.i64254 to i1, !dbg !70
  br i1 %cond255, label %then256, label %else257, !dbg !70

merge237:                                         ; preds = %merge258, %then235
  %ifval1445 = phi i64 [ 0, %then235 ], [ %ifval1444, %merge258 ], !dbg !61
  br label %merge216, !dbg !61

then256:                                          ; preds = %else236
  %self259 = load ptr, ptr %self, align 8, !dbg !71
  %v.i64260 = ptrtoint ptr %self259 to i64, !dbg !71
  %etag261 = call i64 @TokenKind.Semicolon(), !dbg !71
  %a.ptr262 = inttoptr i64 %v.i64260 to ptr, !dbg !71
  %a.ptr263 = inttoptr i64 %etag261 to ptr, !dbg !71
  %a.ptr264 = inttoptr i64 %call to ptr, !dbg !71
  %call265 = call i64 @Lexer.make_token(ptr %a.ptr262, ptr %a.ptr263, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr %a.ptr264), !dbg !71
  store i64 %call265, ptr %tok, align 8, !dbg !71
  %self266 = load ptr, ptr %self, align 8, !dbg !71
  %v.i64267 = ptrtoint ptr %self266 to i64, !dbg !71
  %a.ptr268 = inttoptr i64 %v.i64267 to ptr, !dbg !71
  call void @Lexer.advance(ptr %a.ptr268), !dbg !71
  br label %merge258, !dbg !71

else257:                                          ; preds = %else236
  %self269 = load ptr, ptr %self, align 8, !dbg !71
  %v.i64270 = ptrtoint ptr %self269 to i64, !dbg !71
  %s.ptr271 = inttoptr i64 %v.i64270 to ptr, !dbg !71
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr271, i32 0, i32 4, !dbg !71
  %ch273 = load i64, ptr %field272, align 8, !dbg !71
  %eq274 = icmp eq i64 %ch273, 126, !dbg !71
  %eq.i64275 = zext i1 %eq274 to i64, !dbg !71
  %cond276 = trunc i64 %eq.i64275 to i1, !dbg !71
  br i1 %cond276, label %then277, label %else278, !dbg !71

merge258:                                         ; preds = %merge279, %then256
  %ifval1444 = phi i64 [ 0, %then256 ], [ %ifval1443, %merge279 ], !dbg !61
  br label %merge237, !dbg !61

then277:                                          ; preds = %else257
  %self280 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64281 = ptrtoint ptr %self280 to i64, !dbg !72
  %etag282 = call i64 @TokenKind.Tilde(), !dbg !72
  %a.ptr283 = inttoptr i64 %v.i64281 to ptr, !dbg !72
  %a.ptr284 = inttoptr i64 %etag282 to ptr, !dbg !72
  %a.ptr285 = inttoptr i64 %call to ptr, !dbg !72
  %call286 = call i64 @Lexer.make_token(ptr %a.ptr283, ptr %a.ptr284, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), ptr %a.ptr285), !dbg !72
  store i64 %call286, ptr %tok, align 8, !dbg !72
  %self287 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64288 = ptrtoint ptr %self287 to i64, !dbg !72
  %a.ptr289 = inttoptr i64 %v.i64288 to ptr, !dbg !72
  call void @Lexer.advance(ptr %a.ptr289), !dbg !72
  br label %merge279, !dbg !72

else278:                                          ; preds = %else257
  %self290 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64291 = ptrtoint ptr %self290 to i64, !dbg !72
  %s.ptr292 = inttoptr i64 %v.i64291 to ptr, !dbg !72
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr292, i32 0, i32 4, !dbg !72
  %ch294 = load i64, ptr %field293, align 8, !dbg !72
  %eq295 = icmp eq i64 %ch294, 46, !dbg !72
  %eq.i64296 = zext i1 %eq295 to i64, !dbg !72
  %cond297 = trunc i64 %eq.i64296 to i1, !dbg !72
  br i1 %cond297, label %then298, label %else299, !dbg !72

merge279:                                         ; preds = %merge300, %then277
  %ifval1443 = phi i64 [ 0, %then277 ], [ %ifval1442, %merge300 ], !dbg !61
  br label %merge258, !dbg !61

then298:                                          ; preds = %else278
  %self301 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64302 = ptrtoint ptr %self301 to i64, !dbg !72
  %a.ptr303 = inttoptr i64 %v.i64302 to ptr, !dbg !72
  %call304 = call i32 @Lexer.peek(ptr %a.ptr303), !dbg !72
  %p.nat = sext i32 %call304 to i64, !dbg !72
  %eq305 = icmp eq i64 %p.nat, 46, !dbg !72
  %eq.i64306 = zext i1 %eq305 to i64, !dbg !72
  %cond307 = trunc i64 %eq.i64306 to i1, !dbg !72
  br i1 %cond307, label %then308, label %else309, !dbg !72

else299:                                          ; preds = %else278
  %self384 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64385 = ptrtoint ptr %self384 to i64, !dbg !73
  %s.ptr386 = inttoptr i64 %v.i64385 to ptr, !dbg !73
  %field387 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr386, i32 0, i32 4, !dbg !73
  %ch388 = load i64, ptr %field387, align 8, !dbg !73
  %eq389 = icmp eq i64 %ch388, 61, !dbg !73
  %eq.i64390 = zext i1 %eq389 to i64, !dbg !73
  %cond391 = trunc i64 %eq.i64390 to i1, !dbg !73
  br i1 %cond391, label %then392, label %else393, !dbg !73

merge300:                                         ; preds = %merge394, %merge310
  %ifval1442 = phi i64 [ %ifval383, %merge310 ], [ %ifval1441, %merge394 ], !dbg !61
  br label %merge279, !dbg !61

then308:                                          ; preds = %then298
  %self311 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64312 = ptrtoint ptr %self311 to i64, !dbg !72
  %a.ptr313 = inttoptr i64 %v.i64312 to ptr, !dbg !72
  call void @Lexer.advance(ptr %a.ptr313), !dbg !72
  %self314 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64315 = ptrtoint ptr %self314 to i64, !dbg !72
  %a.ptr316 = inttoptr i64 %v.i64315 to ptr, !dbg !72
  %call317 = call i32 @Lexer.peek(ptr %a.ptr316), !dbg !72
  %p.nat318 = sext i32 %call317 to i64, !dbg !72
  %eq319 = icmp eq i64 %p.nat318, 61, !dbg !72
  %eq.i64320 = zext i1 %eq319 to i64, !dbg !72
  %cond321 = trunc i64 %eq.i64320 to i1, !dbg !72
  br i1 %cond321, label %then322, label %else323, !dbg !72

else309:                                          ; preds = %then298
  %self373 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64374 = ptrtoint ptr %self373 to i64, !dbg !73
  %etag375 = call i64 @TokenKind.Dot(), !dbg !73
  %a.ptr376 = inttoptr i64 %v.i64374 to ptr, !dbg !73
  %a.ptr377 = inttoptr i64 %etag375 to ptr, !dbg !73
  %a.ptr378 = inttoptr i64 %call to ptr, !dbg !73
  %call379 = call i64 @Lexer.make_token(ptr %a.ptr376, ptr %a.ptr377, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), ptr %a.ptr378), !dbg !73
  store i64 %call379, ptr %tok, align 8, !dbg !73
  %self380 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64381 = ptrtoint ptr %self380 to i64, !dbg !73
  %a.ptr382 = inttoptr i64 %v.i64381 to ptr, !dbg !73
  call void @Lexer.advance(ptr %a.ptr382), !dbg !73
  br label %merge310, !dbg !73

merge310:                                         ; preds = %else309, %merge324
  %ifval383 = phi i64 [ %ifval372, %merge324 ], [ 0, %else309 ], !dbg !73
  br label %merge300, !dbg !73

then322:                                          ; preds = %then308
  %self325 = load ptr, ptr %self, align 8, !dbg !72
  %v.i64326 = ptrtoint ptr %self325 to i64, !dbg !72
  %a.ptr327 = inttoptr i64 %v.i64326 to ptr, !dbg !72
  call void @Lexer.advance(ptr %a.ptr327), !dbg !72
  %self328 = load ptr, ptr %self, align 8, !dbg !74
  %v.i64329 = ptrtoint ptr %self328 to i64, !dbg !74
  %etag330 = call i64 @TokenKind.DotDotEq(), !dbg !74
  %a.ptr331 = inttoptr i64 %v.i64329 to ptr, !dbg !74
  %a.ptr332 = inttoptr i64 %etag330 to ptr, !dbg !74
  %a.ptr333 = inttoptr i64 %call to ptr, !dbg !74
  %call334 = call i64 @Lexer.make_token(ptr %a.ptr331, ptr %a.ptr332, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), ptr %a.ptr333), !dbg !74
  store i64 %call334, ptr %tok, align 8, !dbg !74
  %self335 = load ptr, ptr %self, align 8, !dbg !74
  %v.i64336 = ptrtoint ptr %self335 to i64, !dbg !74
  %a.ptr337 = inttoptr i64 %v.i64336 to ptr, !dbg !74
  call void @Lexer.advance(ptr %a.ptr337), !dbg !74
  br label %merge324, !dbg !74

else323:                                          ; preds = %then308
  %self338 = load ptr, ptr %self, align 8, !dbg !74
  %v.i64339 = ptrtoint ptr %self338 to i64, !dbg !74
  %a.ptr340 = inttoptr i64 %v.i64339 to ptr, !dbg !74
  %call341 = call i32 @Lexer.peek(ptr %a.ptr340), !dbg !74
  %p.nat342 = sext i32 %call341 to i64, !dbg !74
  %eq343 = icmp eq i64 %p.nat342, 46, !dbg !74
  %eq.i64344 = zext i1 %eq343 to i64, !dbg !74
  %cond345 = trunc i64 %eq.i64344 to i1, !dbg !74
  br i1 %cond345, label %then346, label %else347, !dbg !74

merge324:                                         ; preds = %merge348, %then322
  %ifval372 = phi i64 [ 0, %then322 ], [ %ifval, %merge348 ], !dbg !75
  br label %merge310, !dbg !75

then346:                                          ; preds = %else323
  %self349 = load ptr, ptr %self, align 8, !dbg !74
  %v.i64350 = ptrtoint ptr %self349 to i64, !dbg !74
  %a.ptr351 = inttoptr i64 %v.i64350 to ptr, !dbg !74
  call void @Lexer.advance(ptr %a.ptr351), !dbg !74
  %self352 = load ptr, ptr %self, align 8, !dbg !76
  %v.i64353 = ptrtoint ptr %self352 to i64, !dbg !76
  %etag354 = call i64 @TokenKind.DotDotDot(), !dbg !76
  %a.ptr355 = inttoptr i64 %v.i64353 to ptr, !dbg !76
  %a.ptr356 = inttoptr i64 %etag354 to ptr, !dbg !76
  %a.ptr357 = inttoptr i64 %call to ptr, !dbg !76
  %call358 = call i64 @Lexer.make_token(ptr %a.ptr355, ptr %a.ptr356, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), ptr %a.ptr357), !dbg !76
  store i64 %call358, ptr %tok, align 8, !dbg !76
  %self359 = load ptr, ptr %self, align 8, !dbg !76
  %v.i64360 = ptrtoint ptr %self359 to i64, !dbg !76
  %a.ptr361 = inttoptr i64 %v.i64360 to ptr, !dbg !76
  call void @Lexer.advance(ptr %a.ptr361), !dbg !76
  br label %merge348, !dbg !76

else347:                                          ; preds = %else323
  %self362 = load ptr, ptr %self, align 8, !dbg !75
  %v.i64363 = ptrtoint ptr %self362 to i64, !dbg !75
  %etag364 = call i64 @TokenKind.DotDot(), !dbg !75
  %a.ptr365 = inttoptr i64 %v.i64363 to ptr, !dbg !75
  %a.ptr366 = inttoptr i64 %etag364 to ptr, !dbg !75
  %a.ptr367 = inttoptr i64 %call to ptr, !dbg !75
  %call368 = call i64 @Lexer.make_token(ptr %a.ptr365, ptr %a.ptr366, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr %a.ptr367), !dbg !75
  store i64 %call368, ptr %tok, align 8, !dbg !75
  %self369 = load ptr, ptr %self, align 8, !dbg !75
  %v.i64370 = ptrtoint ptr %self369 to i64, !dbg !75
  %a.ptr371 = inttoptr i64 %v.i64370 to ptr, !dbg !75
  call void @Lexer.advance(ptr %a.ptr371), !dbg !75
  br label %merge348, !dbg !75

merge348:                                         ; preds = %else347, %then346
  %ifval = phi i64 [ 0, %then346 ], [ 0, %else347 ], !dbg !75
  br label %merge324, !dbg !75

then392:                                          ; preds = %else299
  %self395 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64396 = ptrtoint ptr %self395 to i64, !dbg !73
  %a.ptr397 = inttoptr i64 %v.i64396 to ptr, !dbg !73
  %call398 = call i32 @Lexer.peek(ptr %a.ptr397), !dbg !73
  %p.nat399 = sext i32 %call398 to i64, !dbg !73
  %eq400 = icmp eq i64 %p.nat399, 61, !dbg !73
  %eq.i64401 = zext i1 %eq400 to i64, !dbg !73
  %cond402 = trunc i64 %eq.i64401 to i1, !dbg !73
  br i1 %cond402, label %then403, label %else404, !dbg !73

else393:                                          ; preds = %else299
  %self455 = load ptr, ptr %self, align 8, !dbg !77
  %v.i64456 = ptrtoint ptr %self455 to i64, !dbg !77
  %s.ptr457 = inttoptr i64 %v.i64456 to ptr, !dbg !77
  %field458 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr457, i32 0, i32 4, !dbg !77
  %ch459 = load i64, ptr %field458, align 8, !dbg !77
  %eq460 = icmp eq i64 %ch459, 33, !dbg !77
  %eq.i64461 = zext i1 %eq460 to i64, !dbg !77
  %cond462 = trunc i64 %eq.i64461 to i1, !dbg !77
  br i1 %cond462, label %then463, label %else464, !dbg !77

merge394:                                         ; preds = %merge465, %merge405
  %ifval1441 = phi i64 [ %ifval454, %merge405 ], [ %ifval1440, %merge465 ], !dbg !61
  br label %merge300, !dbg !61

then403:                                          ; preds = %then392
  %self406 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64407 = ptrtoint ptr %self406 to i64, !dbg !73
  %a.ptr408 = inttoptr i64 %v.i64407 to ptr, !dbg !73
  call void @Lexer.advance(ptr %a.ptr408), !dbg !73
  %self409 = load ptr, ptr %self, align 8, !dbg !78
  %v.i64410 = ptrtoint ptr %self409 to i64, !dbg !78
  %etag411 = call i64 @TokenKind.Eq(), !dbg !78
  %a.ptr412 = inttoptr i64 %v.i64410 to ptr, !dbg !78
  %a.ptr413 = inttoptr i64 %etag411 to ptr, !dbg !78
  %a.ptr414 = inttoptr i64 %call to ptr, !dbg !78
  %call415 = call i64 @Lexer.make_token(ptr %a.ptr412, ptr %a.ptr413, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr %a.ptr414), !dbg !78
  store i64 %call415, ptr %tok, align 8, !dbg !78
  %self416 = load ptr, ptr %self, align 8, !dbg !78
  %v.i64417 = ptrtoint ptr %self416 to i64, !dbg !78
  %a.ptr418 = inttoptr i64 %v.i64417 to ptr, !dbg !78
  call void @Lexer.advance(ptr %a.ptr418), !dbg !78
  br label %merge405, !dbg !78

else404:                                          ; preds = %then392
  %self419 = load ptr, ptr %self, align 8, !dbg !78
  %v.i64420 = ptrtoint ptr %self419 to i64, !dbg !78
  %a.ptr421 = inttoptr i64 %v.i64420 to ptr, !dbg !78
  %call422 = call i32 @Lexer.peek(ptr %a.ptr421), !dbg !78
  %p.nat423 = sext i32 %call422 to i64, !dbg !78
  %eq424 = icmp eq i64 %p.nat423, 62, !dbg !78
  %eq.i64425 = zext i1 %eq424 to i64, !dbg !78
  %cond426 = trunc i64 %eq.i64425 to i1, !dbg !78
  br i1 %cond426, label %then427, label %else428, !dbg !78

merge405:                                         ; preds = %merge429, %then403
  %ifval454 = phi i64 [ 0, %then403 ], [ %ifval453, %merge429 ], !dbg !77
  br label %merge394, !dbg !77

then427:                                          ; preds = %else404
  %self430 = load ptr, ptr %self, align 8, !dbg !78
  %v.i64431 = ptrtoint ptr %self430 to i64, !dbg !78
  %a.ptr432 = inttoptr i64 %v.i64431 to ptr, !dbg !78
  call void @Lexer.advance(ptr %a.ptr432), !dbg !78
  %self433 = load ptr, ptr %self, align 8, !dbg !79
  %v.i64434 = ptrtoint ptr %self433 to i64, !dbg !79
  %etag435 = call i64 @TokenKind.FatArrow(), !dbg !79
  %a.ptr436 = inttoptr i64 %v.i64434 to ptr, !dbg !79
  %a.ptr437 = inttoptr i64 %etag435 to ptr, !dbg !79
  %a.ptr438 = inttoptr i64 %call to ptr, !dbg !79
  %call439 = call i64 @Lexer.make_token(ptr %a.ptr436, ptr %a.ptr437, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), ptr %a.ptr438), !dbg !79
  store i64 %call439, ptr %tok, align 8, !dbg !79
  %self440 = load ptr, ptr %self, align 8, !dbg !79
  %v.i64441 = ptrtoint ptr %self440 to i64, !dbg !79
  %a.ptr442 = inttoptr i64 %v.i64441 to ptr, !dbg !79
  call void @Lexer.advance(ptr %a.ptr442), !dbg !79
  br label %merge429, !dbg !79

else428:                                          ; preds = %else404
  %self443 = load ptr, ptr %self, align 8, !dbg !77
  %v.i64444 = ptrtoint ptr %self443 to i64, !dbg !77
  %etag445 = call i64 @TokenKind.Assign(), !dbg !77
  %a.ptr446 = inttoptr i64 %v.i64444 to ptr, !dbg !77
  %a.ptr447 = inttoptr i64 %etag445 to ptr, !dbg !77
  %a.ptr448 = inttoptr i64 %call to ptr, !dbg !77
  %call449 = call i64 @Lexer.make_token(ptr %a.ptr446, ptr %a.ptr447, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), ptr %a.ptr448), !dbg !77
  store i64 %call449, ptr %tok, align 8, !dbg !77
  %self450 = load ptr, ptr %self, align 8, !dbg !77
  %v.i64451 = ptrtoint ptr %self450 to i64, !dbg !77
  %a.ptr452 = inttoptr i64 %v.i64451 to ptr, !dbg !77
  call void @Lexer.advance(ptr %a.ptr452), !dbg !77
  br label %merge429, !dbg !77

merge429:                                         ; preds = %else428, %then427
  %ifval453 = phi i64 [ 0, %then427 ], [ 0, %else428 ], !dbg !77
  br label %merge405, !dbg !77

then463:                                          ; preds = %else393
  %self466 = load ptr, ptr %self, align 8, !dbg !77
  %v.i64467 = ptrtoint ptr %self466 to i64, !dbg !77
  %a.ptr468 = inttoptr i64 %v.i64467 to ptr, !dbg !77
  %call469 = call i32 @Lexer.peek(ptr %a.ptr468), !dbg !77
  %p.nat470 = sext i32 %call469 to i64, !dbg !77
  %eq471 = icmp eq i64 %p.nat470, 61, !dbg !77
  %eq.i64472 = zext i1 %eq471 to i64, !dbg !77
  %cond473 = trunc i64 %eq.i64472 to i1, !dbg !77
  br i1 %cond473, label %then474, label %else475, !dbg !77

else464:                                          ; preds = %else393
  %self501 = load ptr, ptr %self, align 8, !dbg !80
  %v.i64502 = ptrtoint ptr %self501 to i64, !dbg !80
  %s.ptr503 = inttoptr i64 %v.i64502 to ptr, !dbg !80
  %field504 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr503, i32 0, i32 4, !dbg !80
  %ch505 = load i64, ptr %field504, align 8, !dbg !80
  %eq506 = icmp eq i64 %ch505, 60, !dbg !80
  %eq.i64507 = zext i1 %eq506 to i64, !dbg !80
  %cond508 = trunc i64 %eq.i64507 to i1, !dbg !80
  br i1 %cond508, label %then509, label %else510, !dbg !80

merge465:                                         ; preds = %merge511, %merge476
  %ifval1440 = phi i64 [ %ifval500, %merge476 ], [ %ifval1439, %merge511 ], !dbg !61
  br label %merge394, !dbg !61

then474:                                          ; preds = %then463
  %self477 = load ptr, ptr %self, align 8, !dbg !77
  %v.i64478 = ptrtoint ptr %self477 to i64, !dbg !77
  %a.ptr479 = inttoptr i64 %v.i64478 to ptr, !dbg !77
  call void @Lexer.advance(ptr %a.ptr479), !dbg !77
  %self480 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64481 = ptrtoint ptr %self480 to i64, !dbg !81
  %etag482 = call i64 @TokenKind.NotEq(), !dbg !81
  %a.ptr483 = inttoptr i64 %v.i64481 to ptr, !dbg !81
  %a.ptr484 = inttoptr i64 %etag482 to ptr, !dbg !81
  %a.ptr485 = inttoptr i64 %call to ptr, !dbg !81
  %call486 = call i64 @Lexer.make_token(ptr %a.ptr483, ptr %a.ptr484, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), ptr %a.ptr485), !dbg !81
  store i64 %call486, ptr %tok, align 8, !dbg !81
  %self487 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64488 = ptrtoint ptr %self487 to i64, !dbg !81
  %a.ptr489 = inttoptr i64 %v.i64488 to ptr, !dbg !81
  call void @Lexer.advance(ptr %a.ptr489), !dbg !81
  br label %merge476, !dbg !81

else475:                                          ; preds = %then463
  %self490 = load ptr, ptr %self, align 8, !dbg !80
  %v.i64491 = ptrtoint ptr %self490 to i64, !dbg !80
  %etag492 = call i64 @TokenKind.Illegal(), !dbg !80
  %a.ptr493 = inttoptr i64 %v.i64491 to ptr, !dbg !80
  %a.ptr494 = inttoptr i64 %etag492 to ptr, !dbg !80
  %a.ptr495 = inttoptr i64 %call to ptr, !dbg !80
  %call496 = call i64 @Lexer.make_token(ptr %a.ptr493, ptr %a.ptr494, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr %a.ptr495), !dbg !80
  store i64 %call496, ptr %tok, align 8, !dbg !80
  %self497 = load ptr, ptr %self, align 8, !dbg !80
  %v.i64498 = ptrtoint ptr %self497 to i64, !dbg !80
  %a.ptr499 = inttoptr i64 %v.i64498 to ptr, !dbg !80
  call void @Lexer.advance(ptr %a.ptr499), !dbg !80
  br label %merge476, !dbg !80

merge476:                                         ; preds = %else475, %then474
  %ifval500 = phi i64 [ 0, %then474 ], [ 0, %else475 ], !dbg !80
  br label %merge465, !dbg !80

then509:                                          ; preds = %else464
  %self512 = load ptr, ptr %self, align 8, !dbg !80
  %v.i64513 = ptrtoint ptr %self512 to i64, !dbg !80
  %a.ptr514 = inttoptr i64 %v.i64513 to ptr, !dbg !80
  %call515 = call i32 @Lexer.peek(ptr %a.ptr514), !dbg !80
  %p.nat516 = sext i32 %call515 to i64, !dbg !80
  %eq517 = icmp eq i64 %p.nat516, 61, !dbg !80
  %eq.i64518 = zext i1 %eq517 to i64, !dbg !80
  %cond519 = trunc i64 %eq.i64518 to i1, !dbg !80
  br i1 %cond519, label %then520, label %else521, !dbg !80

else510:                                          ; preds = %else464
  %self597 = load ptr, ptr %self, align 8, !dbg !82
  %v.i64598 = ptrtoint ptr %self597 to i64, !dbg !82
  %s.ptr599 = inttoptr i64 %v.i64598 to ptr, !dbg !82
  %field600 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr599, i32 0, i32 4, !dbg !82
  %ch601 = load i64, ptr %field600, align 8, !dbg !82
  %eq602 = icmp eq i64 %ch601, 62, !dbg !82
  %eq.i64603 = zext i1 %eq602 to i64, !dbg !82
  %cond604 = trunc i64 %eq.i64603 to i1, !dbg !82
  br i1 %cond604, label %then605, label %else606, !dbg !82

merge511:                                         ; preds = %merge607, %merge522
  %ifval1439 = phi i64 [ %ifval596, %merge522 ], [ %ifval1438, %merge607 ], !dbg !61
  br label %merge465, !dbg !61

then520:                                          ; preds = %then509
  %self523 = load ptr, ptr %self, align 8, !dbg !80
  %v.i64524 = ptrtoint ptr %self523 to i64, !dbg !80
  %a.ptr525 = inttoptr i64 %v.i64524 to ptr, !dbg !80
  call void @Lexer.advance(ptr %a.ptr525), !dbg !80
  %self526 = load ptr, ptr %self, align 8, !dbg !83
  %v.i64527 = ptrtoint ptr %self526 to i64, !dbg !83
  %etag528 = call i64 @TokenKind.LtEq(), !dbg !83
  %a.ptr529 = inttoptr i64 %v.i64527 to ptr, !dbg !83
  %a.ptr530 = inttoptr i64 %etag528 to ptr, !dbg !83
  %a.ptr531 = inttoptr i64 %call to ptr, !dbg !83
  %call532 = call i64 @Lexer.make_token(ptr %a.ptr529, ptr %a.ptr530, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), ptr %a.ptr531), !dbg !83
  store i64 %call532, ptr %tok, align 8, !dbg !83
  %self533 = load ptr, ptr %self, align 8, !dbg !83
  %v.i64534 = ptrtoint ptr %self533 to i64, !dbg !83
  %a.ptr535 = inttoptr i64 %v.i64534 to ptr, !dbg !83
  call void @Lexer.advance(ptr %a.ptr535), !dbg !83
  br label %merge522, !dbg !83

else521:                                          ; preds = %then509
  %self536 = load ptr, ptr %self, align 8, !dbg !83
  %v.i64537 = ptrtoint ptr %self536 to i64, !dbg !83
  %a.ptr538 = inttoptr i64 %v.i64537 to ptr, !dbg !83
  %call539 = call i32 @Lexer.peek(ptr %a.ptr538), !dbg !83
  %p.nat540 = sext i32 %call539 to i64, !dbg !83
  %eq541 = icmp eq i64 %p.nat540, 60, !dbg !83
  %eq.i64542 = zext i1 %eq541 to i64, !dbg !83
  %cond543 = trunc i64 %eq.i64542 to i1, !dbg !83
  br i1 %cond543, label %then544, label %else545, !dbg !83

merge522:                                         ; preds = %merge546, %then520
  %ifval596 = phi i64 [ 0, %then520 ], [ %ifval595, %merge546 ], !dbg !82
  br label %merge511, !dbg !82

then544:                                          ; preds = %else521
  %self547 = load ptr, ptr %self, align 8, !dbg !83
  %v.i64548 = ptrtoint ptr %self547 to i64, !dbg !83
  %a.ptr549 = inttoptr i64 %v.i64548 to ptr, !dbg !83
  call void @Lexer.advance(ptr %a.ptr549), !dbg !83
  %self550 = load ptr, ptr %self, align 8, !dbg !83
  %v.i64551 = ptrtoint ptr %self550 to i64, !dbg !83
  %a.ptr552 = inttoptr i64 %v.i64551 to ptr, !dbg !83
  %call553 = call i32 @Lexer.peek(ptr %a.ptr552), !dbg !83
  %p.nat554 = sext i32 %call553 to i64, !dbg !83
  %eq555 = icmp eq i64 %p.nat554, 61, !dbg !83
  %eq.i64556 = zext i1 %eq555 to i64, !dbg !83
  %cond557 = trunc i64 %eq.i64556 to i1, !dbg !83
  br i1 %cond557, label %then558, label %else559, !dbg !83

else545:                                          ; preds = %else521
  %self585 = load ptr, ptr %self, align 8, !dbg !82
  %v.i64586 = ptrtoint ptr %self585 to i64, !dbg !82
  %etag587 = call i64 @TokenKind.Lt(), !dbg !82
  %a.ptr588 = inttoptr i64 %v.i64586 to ptr, !dbg !82
  %a.ptr589 = inttoptr i64 %etag587 to ptr, !dbg !82
  %a.ptr590 = inttoptr i64 %call to ptr, !dbg !82
  %call591 = call i64 @Lexer.make_token(ptr %a.ptr588, ptr %a.ptr589, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), ptr %a.ptr590), !dbg !82
  store i64 %call591, ptr %tok, align 8, !dbg !82
  %self592 = load ptr, ptr %self, align 8, !dbg !82
  %v.i64593 = ptrtoint ptr %self592 to i64, !dbg !82
  %a.ptr594 = inttoptr i64 %v.i64593 to ptr, !dbg !82
  call void @Lexer.advance(ptr %a.ptr594), !dbg !82
  br label %merge546, !dbg !82

merge546:                                         ; preds = %else545, %merge560
  %ifval595 = phi i64 [ %ifval584, %merge560 ], [ 0, %else545 ], !dbg !82
  br label %merge522, !dbg !82

then558:                                          ; preds = %then544
  %self561 = load ptr, ptr %self, align 8, !dbg !83
  %v.i64562 = ptrtoint ptr %self561 to i64, !dbg !83
  %a.ptr563 = inttoptr i64 %v.i64562 to ptr, !dbg !83
  call void @Lexer.advance(ptr %a.ptr563), !dbg !83
  %self564 = load ptr, ptr %self, align 8, !dbg !84
  %v.i64565 = ptrtoint ptr %self564 to i64, !dbg !84
  %etag566 = call i64 @TokenKind.ShlEq(), !dbg !84
  %a.ptr567 = inttoptr i64 %v.i64565 to ptr, !dbg !84
  %a.ptr568 = inttoptr i64 %etag566 to ptr, !dbg !84
  %a.ptr569 = inttoptr i64 %call to ptr, !dbg !84
  %call570 = call i64 @Lexer.make_token(ptr %a.ptr567, ptr %a.ptr568, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr569), !dbg !84
  store i64 %call570, ptr %tok, align 8, !dbg !84
  %self571 = load ptr, ptr %self, align 8, !dbg !84
  %v.i64572 = ptrtoint ptr %self571 to i64, !dbg !84
  %a.ptr573 = inttoptr i64 %v.i64572 to ptr, !dbg !84
  call void @Lexer.advance(ptr %a.ptr573), !dbg !84
  br label %merge560, !dbg !84

else559:                                          ; preds = %then544
  %self574 = load ptr, ptr %self, align 8, !dbg !85
  %v.i64575 = ptrtoint ptr %self574 to i64, !dbg !85
  %etag576 = call i64 @TokenKind.Shl(), !dbg !85
  %a.ptr577 = inttoptr i64 %v.i64575 to ptr, !dbg !85
  %a.ptr578 = inttoptr i64 %etag576 to ptr, !dbg !85
  %a.ptr579 = inttoptr i64 %call to ptr, !dbg !85
  %call580 = call i64 @Lexer.make_token(ptr %a.ptr577, ptr %a.ptr578, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), ptr %a.ptr579), !dbg !85
  store i64 %call580, ptr %tok, align 8, !dbg !85
  %self581 = load ptr, ptr %self, align 8, !dbg !85
  %v.i64582 = ptrtoint ptr %self581 to i64, !dbg !85
  %a.ptr583 = inttoptr i64 %v.i64582 to ptr, !dbg !85
  call void @Lexer.advance(ptr %a.ptr583), !dbg !85
  br label %merge560, !dbg !85

merge560:                                         ; preds = %else559, %then558
  %ifval584 = phi i64 [ 0, %then558 ], [ 0, %else559 ], !dbg !85
  br label %merge546, !dbg !85

then605:                                          ; preds = %else510
  %self608 = load ptr, ptr %self, align 8, !dbg !82
  %v.i64609 = ptrtoint ptr %self608 to i64, !dbg !82
  %a.ptr610 = inttoptr i64 %v.i64609 to ptr, !dbg !82
  %call611 = call i32 @Lexer.peek(ptr %a.ptr610), !dbg !82
  %p.nat612 = sext i32 %call611 to i64, !dbg !82
  %eq613 = icmp eq i64 %p.nat612, 61, !dbg !82
  %eq.i64614 = zext i1 %eq613 to i64, !dbg !82
  %cond615 = trunc i64 %eq.i64614 to i1, !dbg !82
  br i1 %cond615, label %then616, label %else617, !dbg !82

else606:                                          ; preds = %else510
  %self693 = load ptr, ptr %self, align 8, !dbg !86
  %v.i64694 = ptrtoint ptr %self693 to i64, !dbg !86
  %s.ptr695 = inttoptr i64 %v.i64694 to ptr, !dbg !86
  %field696 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr695, i32 0, i32 4, !dbg !86
  %ch697 = load i64, ptr %field696, align 8, !dbg !86
  %eq698 = icmp eq i64 %ch697, 43, !dbg !86
  %eq.i64699 = zext i1 %eq698 to i64, !dbg !86
  %cond700 = trunc i64 %eq.i64699 to i1, !dbg !86
  br i1 %cond700, label %then701, label %else702, !dbg !86

merge607:                                         ; preds = %merge703, %merge618
  %ifval1438 = phi i64 [ %ifval692, %merge618 ], [ %ifval1437, %merge703 ], !dbg !61
  br label %merge511, !dbg !61

then616:                                          ; preds = %then605
  %self619 = load ptr, ptr %self, align 8, !dbg !82
  %v.i64620 = ptrtoint ptr %self619 to i64, !dbg !82
  %a.ptr621 = inttoptr i64 %v.i64620 to ptr, !dbg !82
  call void @Lexer.advance(ptr %a.ptr621), !dbg !82
  %self622 = load ptr, ptr %self, align 8, !dbg !87
  %v.i64623 = ptrtoint ptr %self622 to i64, !dbg !87
  %etag624 = call i64 @TokenKind.GtEq(), !dbg !87
  %a.ptr625 = inttoptr i64 %v.i64623 to ptr, !dbg !87
  %a.ptr626 = inttoptr i64 %etag624 to ptr, !dbg !87
  %a.ptr627 = inttoptr i64 %call to ptr, !dbg !87
  %call628 = call i64 @Lexer.make_token(ptr %a.ptr625, ptr %a.ptr626, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), ptr %a.ptr627), !dbg !87
  store i64 %call628, ptr %tok, align 8, !dbg !87
  %self629 = load ptr, ptr %self, align 8, !dbg !87
  %v.i64630 = ptrtoint ptr %self629 to i64, !dbg !87
  %a.ptr631 = inttoptr i64 %v.i64630 to ptr, !dbg !87
  call void @Lexer.advance(ptr %a.ptr631), !dbg !87
  br label %merge618, !dbg !87

else617:                                          ; preds = %then605
  %self632 = load ptr, ptr %self, align 8, !dbg !87
  %v.i64633 = ptrtoint ptr %self632 to i64, !dbg !87
  %a.ptr634 = inttoptr i64 %v.i64633 to ptr, !dbg !87
  %call635 = call i32 @Lexer.peek(ptr %a.ptr634), !dbg !87
  %p.nat636 = sext i32 %call635 to i64, !dbg !87
  %eq637 = icmp eq i64 %p.nat636, 62, !dbg !87
  %eq.i64638 = zext i1 %eq637 to i64, !dbg !87
  %cond639 = trunc i64 %eq.i64638 to i1, !dbg !87
  br i1 %cond639, label %then640, label %else641, !dbg !87

merge618:                                         ; preds = %merge642, %then616
  %ifval692 = phi i64 [ 0, %then616 ], [ %ifval691, %merge642 ], !dbg !86
  br label %merge607, !dbg !86

then640:                                          ; preds = %else617
  %self643 = load ptr, ptr %self, align 8, !dbg !87
  %v.i64644 = ptrtoint ptr %self643 to i64, !dbg !87
  %a.ptr645 = inttoptr i64 %v.i64644 to ptr, !dbg !87
  call void @Lexer.advance(ptr %a.ptr645), !dbg !87
  %self646 = load ptr, ptr %self, align 8, !dbg !87
  %v.i64647 = ptrtoint ptr %self646 to i64, !dbg !87
  %a.ptr648 = inttoptr i64 %v.i64647 to ptr, !dbg !87
  %call649 = call i32 @Lexer.peek(ptr %a.ptr648), !dbg !87
  %p.nat650 = sext i32 %call649 to i64, !dbg !87
  %eq651 = icmp eq i64 %p.nat650, 61, !dbg !87
  %eq.i64652 = zext i1 %eq651 to i64, !dbg !87
  %cond653 = trunc i64 %eq.i64652 to i1, !dbg !87
  br i1 %cond653, label %then654, label %else655, !dbg !87

else641:                                          ; preds = %else617
  %self681 = load ptr, ptr %self, align 8, !dbg !86
  %v.i64682 = ptrtoint ptr %self681 to i64, !dbg !86
  %etag683 = call i64 @TokenKind.Gt(), !dbg !86
  %a.ptr684 = inttoptr i64 %v.i64682 to ptr, !dbg !86
  %a.ptr685 = inttoptr i64 %etag683 to ptr, !dbg !86
  %a.ptr686 = inttoptr i64 %call to ptr, !dbg !86
  %call687 = call i64 @Lexer.make_token(ptr %a.ptr684, ptr %a.ptr685, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr %a.ptr686), !dbg !86
  store i64 %call687, ptr %tok, align 8, !dbg !86
  %self688 = load ptr, ptr %self, align 8, !dbg !86
  %v.i64689 = ptrtoint ptr %self688 to i64, !dbg !86
  %a.ptr690 = inttoptr i64 %v.i64689 to ptr, !dbg !86
  call void @Lexer.advance(ptr %a.ptr690), !dbg !86
  br label %merge642, !dbg !86

merge642:                                         ; preds = %else641, %merge656
  %ifval691 = phi i64 [ %ifval680, %merge656 ], [ 0, %else641 ], !dbg !86
  br label %merge618, !dbg !86

then654:                                          ; preds = %then640
  %self657 = load ptr, ptr %self, align 8, !dbg !87
  %v.i64658 = ptrtoint ptr %self657 to i64, !dbg !87
  %a.ptr659 = inttoptr i64 %v.i64658 to ptr, !dbg !87
  call void @Lexer.advance(ptr %a.ptr659), !dbg !87
  %self660 = load ptr, ptr %self, align 8, !dbg !88
  %v.i64661 = ptrtoint ptr %self660 to i64, !dbg !88
  %etag662 = call i64 @TokenKind.ShrEq(), !dbg !88
  %a.ptr663 = inttoptr i64 %v.i64661 to ptr, !dbg !88
  %a.ptr664 = inttoptr i64 %etag662 to ptr, !dbg !88
  %a.ptr665 = inttoptr i64 %call to ptr, !dbg !88
  %call666 = call i64 @Lexer.make_token(ptr %a.ptr663, ptr %a.ptr664, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), ptr %a.ptr665), !dbg !88
  store i64 %call666, ptr %tok, align 8, !dbg !88
  %self667 = load ptr, ptr %self, align 8, !dbg !88
  %v.i64668 = ptrtoint ptr %self667 to i64, !dbg !88
  %a.ptr669 = inttoptr i64 %v.i64668 to ptr, !dbg !88
  call void @Lexer.advance(ptr %a.ptr669), !dbg !88
  br label %merge656, !dbg !88

else655:                                          ; preds = %then640
  %self670 = load ptr, ptr %self, align 8, !dbg !89
  %v.i64671 = ptrtoint ptr %self670 to i64, !dbg !89
  %etag672 = call i64 @TokenKind.Shr(), !dbg !89
  %a.ptr673 = inttoptr i64 %v.i64671 to ptr, !dbg !89
  %a.ptr674 = inttoptr i64 %etag672 to ptr, !dbg !89
  %a.ptr675 = inttoptr i64 %call to ptr, !dbg !89
  %call676 = call i64 @Lexer.make_token(ptr %a.ptr673, ptr %a.ptr674, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), ptr %a.ptr675), !dbg !89
  store i64 %call676, ptr %tok, align 8, !dbg !89
  %self677 = load ptr, ptr %self, align 8, !dbg !89
  %v.i64678 = ptrtoint ptr %self677 to i64, !dbg !89
  %a.ptr679 = inttoptr i64 %v.i64678 to ptr, !dbg !89
  call void @Lexer.advance(ptr %a.ptr679), !dbg !89
  br label %merge656, !dbg !89

merge656:                                         ; preds = %else655, %then654
  %ifval680 = phi i64 [ 0, %then654 ], [ 0, %else655 ], !dbg !89
  br label %merge642, !dbg !89

then701:                                          ; preds = %else606
  %self704 = load ptr, ptr %self, align 8, !dbg !86
  %v.i64705 = ptrtoint ptr %self704 to i64, !dbg !86
  %a.ptr706 = inttoptr i64 %v.i64705 to ptr, !dbg !86
  %call707 = call i32 @Lexer.peek(ptr %a.ptr706), !dbg !86
  %p.nat708 = sext i32 %call707 to i64, !dbg !86
  %eq709 = icmp eq i64 %p.nat708, 61, !dbg !86
  %eq.i64710 = zext i1 %eq709 to i64, !dbg !86
  %cond711 = trunc i64 %eq.i64710 to i1, !dbg !86
  br i1 %cond711, label %then712, label %else713, !dbg !86

else702:                                          ; preds = %else606
  %self789 = load ptr, ptr %self, align 8, !dbg !90
  %v.i64790 = ptrtoint ptr %self789 to i64, !dbg !90
  %s.ptr791 = inttoptr i64 %v.i64790 to ptr, !dbg !90
  %field792 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr791, i32 0, i32 4, !dbg !90
  %ch793 = load i64, ptr %field792, align 8, !dbg !90
  %eq794 = icmp eq i64 %ch793, 45, !dbg !90
  %eq.i64795 = zext i1 %eq794 to i64, !dbg !90
  %cond796 = trunc i64 %eq.i64795 to i1, !dbg !90
  br i1 %cond796, label %then797, label %else798, !dbg !90

merge703:                                         ; preds = %merge799, %merge714
  %ifval1437 = phi i64 [ %ifval788, %merge714 ], [ %ifval1436, %merge799 ], !dbg !61
  br label %merge607, !dbg !61

then712:                                          ; preds = %then701
  %self715 = load ptr, ptr %self, align 8, !dbg !86
  %v.i64716 = ptrtoint ptr %self715 to i64, !dbg !86
  %a.ptr717 = inttoptr i64 %v.i64716 to ptr, !dbg !86
  call void @Lexer.advance(ptr %a.ptr717), !dbg !86
  %self718 = load ptr, ptr %self, align 8, !dbg !91
  %v.i64719 = ptrtoint ptr %self718 to i64, !dbg !91
  %etag720 = call i64 @TokenKind.PlusEq(), !dbg !91
  %a.ptr721 = inttoptr i64 %v.i64719 to ptr, !dbg !91
  %a.ptr722 = inttoptr i64 %etag720 to ptr, !dbg !91
  %a.ptr723 = inttoptr i64 %call to ptr, !dbg !91
  %call724 = call i64 @Lexer.make_token(ptr %a.ptr721, ptr %a.ptr722, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), ptr %a.ptr723), !dbg !91
  store i64 %call724, ptr %tok, align 8, !dbg !91
  %self725 = load ptr, ptr %self, align 8, !dbg !91
  %v.i64726 = ptrtoint ptr %self725 to i64, !dbg !91
  %a.ptr727 = inttoptr i64 %v.i64726 to ptr, !dbg !91
  call void @Lexer.advance(ptr %a.ptr727), !dbg !91
  br label %merge714, !dbg !91

else713:                                          ; preds = %then701
  %self728 = load ptr, ptr %self, align 8, !dbg !91
  %v.i64729 = ptrtoint ptr %self728 to i64, !dbg !91
  %a.ptr730 = inttoptr i64 %v.i64729 to ptr, !dbg !91
  %call731 = call i32 @Lexer.peek(ptr %a.ptr730), !dbg !91
  %p.nat732 = sext i32 %call731 to i64, !dbg !91
  %eq733 = icmp eq i64 %p.nat732, 37, !dbg !91
  %eq.i64734 = zext i1 %eq733 to i64, !dbg !91
  %cond735 = trunc i64 %eq.i64734 to i1, !dbg !91
  br i1 %cond735, label %then736, label %else737, !dbg !91

merge714:                                         ; preds = %merge738, %then712
  %ifval788 = phi i64 [ 0, %then712 ], [ %ifval787, %merge738 ], !dbg !90
  br label %merge703, !dbg !90

then736:                                          ; preds = %else713
  %self739 = load ptr, ptr %self, align 8, !dbg !91
  %v.i64740 = ptrtoint ptr %self739 to i64, !dbg !91
  %a.ptr741 = inttoptr i64 %v.i64740 to ptr, !dbg !91
  call void @Lexer.advance(ptr %a.ptr741), !dbg !91
  %self742 = load ptr, ptr %self, align 8, !dbg !92
  %v.i64743 = ptrtoint ptr %self742 to i64, !dbg !92
  %etag744 = call i64 @TokenKind.PlusPercent(), !dbg !92
  %a.ptr745 = inttoptr i64 %v.i64743 to ptr, !dbg !92
  %a.ptr746 = inttoptr i64 %etag744 to ptr, !dbg !92
  %a.ptr747 = inttoptr i64 %call to ptr, !dbg !92
  %call748 = call i64 @Lexer.make_token(ptr %a.ptr745, ptr %a.ptr746, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr %a.ptr747), !dbg !92
  store i64 %call748, ptr %tok, align 8, !dbg !92
  %self749 = load ptr, ptr %self, align 8, !dbg !92
  %v.i64750 = ptrtoint ptr %self749 to i64, !dbg !92
  %a.ptr751 = inttoptr i64 %v.i64750 to ptr, !dbg !92
  call void @Lexer.advance(ptr %a.ptr751), !dbg !92
  br label %merge738, !dbg !92

else737:                                          ; preds = %else713
  %self752 = load ptr, ptr %self, align 8, !dbg !92
  %v.i64753 = ptrtoint ptr %self752 to i64, !dbg !92
  %a.ptr754 = inttoptr i64 %v.i64753 to ptr, !dbg !92
  %call755 = call i32 @Lexer.peek(ptr %a.ptr754), !dbg !92
  %p.nat756 = sext i32 %call755 to i64, !dbg !92
  %eq757 = icmp eq i64 %p.nat756, 124, !dbg !92
  %eq.i64758 = zext i1 %eq757 to i64, !dbg !92
  %cond759 = trunc i64 %eq.i64758 to i1, !dbg !92
  br i1 %cond759, label %then760, label %else761, !dbg !92

merge738:                                         ; preds = %merge762, %then736
  %ifval787 = phi i64 [ 0, %then736 ], [ %ifval786, %merge762 ], !dbg !90
  br label %merge714, !dbg !90

then760:                                          ; preds = %else737
  %self763 = load ptr, ptr %self, align 8, !dbg !92
  %v.i64764 = ptrtoint ptr %self763 to i64, !dbg !92
  %a.ptr765 = inttoptr i64 %v.i64764 to ptr, !dbg !92
  call void @Lexer.advance(ptr %a.ptr765), !dbg !92
  %self766 = load ptr, ptr %self, align 8, !dbg !93
  %v.i64767 = ptrtoint ptr %self766 to i64, !dbg !93
  %etag768 = call i64 @TokenKind.PlusPipe(), !dbg !93
  %a.ptr769 = inttoptr i64 %v.i64767 to ptr, !dbg !93
  %a.ptr770 = inttoptr i64 %etag768 to ptr, !dbg !93
  %a.ptr771 = inttoptr i64 %call to ptr, !dbg !93
  %call772 = call i64 @Lexer.make_token(ptr %a.ptr769, ptr %a.ptr770, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr %a.ptr771), !dbg !93
  store i64 %call772, ptr %tok, align 8, !dbg !93
  %self773 = load ptr, ptr %self, align 8, !dbg !93
  %v.i64774 = ptrtoint ptr %self773 to i64, !dbg !93
  %a.ptr775 = inttoptr i64 %v.i64774 to ptr, !dbg !93
  call void @Lexer.advance(ptr %a.ptr775), !dbg !93
  br label %merge762, !dbg !93

else761:                                          ; preds = %else737
  %self776 = load ptr, ptr %self, align 8, !dbg !90
  %v.i64777 = ptrtoint ptr %self776 to i64, !dbg !90
  %etag778 = call i64 @TokenKind.Plus(), !dbg !90
  %a.ptr779 = inttoptr i64 %v.i64777 to ptr, !dbg !90
  %a.ptr780 = inttoptr i64 %etag778 to ptr, !dbg !90
  %a.ptr781 = inttoptr i64 %call to ptr, !dbg !90
  %call782 = call i64 @Lexer.make_token(ptr %a.ptr779, ptr %a.ptr780, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr %a.ptr781), !dbg !90
  store i64 %call782, ptr %tok, align 8, !dbg !90
  %self783 = load ptr, ptr %self, align 8, !dbg !90
  %v.i64784 = ptrtoint ptr %self783 to i64, !dbg !90
  %a.ptr785 = inttoptr i64 %v.i64784 to ptr, !dbg !90
  call void @Lexer.advance(ptr %a.ptr785), !dbg !90
  br label %merge762, !dbg !90

merge762:                                         ; preds = %else761, %then760
  %ifval786 = phi i64 [ 0, %then760 ], [ 0, %else761 ], !dbg !90
  br label %merge738, !dbg !90

then797:                                          ; preds = %else702
  %self800 = load ptr, ptr %self, align 8, !dbg !90
  %v.i64801 = ptrtoint ptr %self800 to i64, !dbg !90
  %a.ptr802 = inttoptr i64 %v.i64801 to ptr, !dbg !90
  %call803 = call i32 @Lexer.peek(ptr %a.ptr802), !dbg !90
  %p.nat804 = sext i32 %call803 to i64, !dbg !90
  %eq805 = icmp eq i64 %p.nat804, 62, !dbg !90
  %eq.i64806 = zext i1 %eq805 to i64, !dbg !90
  %cond807 = trunc i64 %eq.i64806 to i1, !dbg !90
  br i1 %cond807, label %then808, label %else809, !dbg !90

else798:                                          ; preds = %else702
  %self910 = load ptr, ptr %self, align 8, !dbg !94
  %v.i64911 = ptrtoint ptr %self910 to i64, !dbg !94
  %s.ptr912 = inttoptr i64 %v.i64911 to ptr, !dbg !94
  %field913 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr912, i32 0, i32 4, !dbg !94
  %ch914 = load i64, ptr %field913, align 8, !dbg !94
  %eq915 = icmp eq i64 %ch914, 42, !dbg !94
  %eq.i64916 = zext i1 %eq915 to i64, !dbg !94
  %cond917 = trunc i64 %eq.i64916 to i1, !dbg !94
  br i1 %cond917, label %then918, label %else919, !dbg !94

merge799:                                         ; preds = %merge920, %merge810
  %ifval1436 = phi i64 [ %ifval909, %merge810 ], [ %ifval1435, %merge920 ], !dbg !61
  br label %merge703, !dbg !61

then808:                                          ; preds = %then797
  %self811 = load ptr, ptr %self, align 8, !dbg !90
  %v.i64812 = ptrtoint ptr %self811 to i64, !dbg !90
  %a.ptr813 = inttoptr i64 %v.i64812 to ptr, !dbg !90
  call void @Lexer.advance(ptr %a.ptr813), !dbg !90
  %self814 = load ptr, ptr %self, align 8, !dbg !95
  %v.i64815 = ptrtoint ptr %self814 to i64, !dbg !95
  %etag816 = call i64 @TokenKind.Arrow(), !dbg !95
  %a.ptr817 = inttoptr i64 %v.i64815 to ptr, !dbg !95
  %a.ptr818 = inttoptr i64 %etag816 to ptr, !dbg !95
  %a.ptr819 = inttoptr i64 %call to ptr, !dbg !95
  %call820 = call i64 @Lexer.make_token(ptr %a.ptr817, ptr %a.ptr818, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), ptr %a.ptr819), !dbg !95
  store i64 %call820, ptr %tok, align 8, !dbg !95
  %self821 = load ptr, ptr %self, align 8, !dbg !95
  %v.i64822 = ptrtoint ptr %self821 to i64, !dbg !95
  %a.ptr823 = inttoptr i64 %v.i64822 to ptr, !dbg !95
  call void @Lexer.advance(ptr %a.ptr823), !dbg !95
  br label %merge810, !dbg !95

else809:                                          ; preds = %then797
  %self824 = load ptr, ptr %self, align 8, !dbg !95
  %v.i64825 = ptrtoint ptr %self824 to i64, !dbg !95
  %a.ptr826 = inttoptr i64 %v.i64825 to ptr, !dbg !95
  %call827 = call i32 @Lexer.peek(ptr %a.ptr826), !dbg !95
  %p.nat828 = sext i32 %call827 to i64, !dbg !95
  %eq829 = icmp eq i64 %p.nat828, 61, !dbg !95
  %eq.i64830 = zext i1 %eq829 to i64, !dbg !95
  %cond831 = trunc i64 %eq.i64830 to i1, !dbg !95
  br i1 %cond831, label %then832, label %else833, !dbg !95

merge810:                                         ; preds = %merge834, %then808
  %ifval909 = phi i64 [ 0, %then808 ], [ %ifval908, %merge834 ], !dbg !94
  br label %merge799, !dbg !94

then832:                                          ; preds = %else809
  %self835 = load ptr, ptr %self, align 8, !dbg !95
  %v.i64836 = ptrtoint ptr %self835 to i64, !dbg !95
  %a.ptr837 = inttoptr i64 %v.i64836 to ptr, !dbg !95
  call void @Lexer.advance(ptr %a.ptr837), !dbg !95
  %self838 = load ptr, ptr %self, align 8, !dbg !96
  %v.i64839 = ptrtoint ptr %self838 to i64, !dbg !96
  %etag840 = call i64 @TokenKind.MinusEq(), !dbg !96
  %a.ptr841 = inttoptr i64 %v.i64839 to ptr, !dbg !96
  %a.ptr842 = inttoptr i64 %etag840 to ptr, !dbg !96
  %a.ptr843 = inttoptr i64 %call to ptr, !dbg !96
  %call844 = call i64 @Lexer.make_token(ptr %a.ptr841, ptr %a.ptr842, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr %a.ptr843), !dbg !96
  store i64 %call844, ptr %tok, align 8, !dbg !96
  %self845 = load ptr, ptr %self, align 8, !dbg !96
  %v.i64846 = ptrtoint ptr %self845 to i64, !dbg !96
  %a.ptr847 = inttoptr i64 %v.i64846 to ptr, !dbg !96
  call void @Lexer.advance(ptr %a.ptr847), !dbg !96
  br label %merge834, !dbg !96

else833:                                          ; preds = %else809
  %self848 = load ptr, ptr %self, align 8, !dbg !96
  %v.i64849 = ptrtoint ptr %self848 to i64, !dbg !96
  %a.ptr850 = inttoptr i64 %v.i64849 to ptr, !dbg !96
  %call851 = call i32 @Lexer.peek(ptr %a.ptr850), !dbg !96
  %p.nat852 = sext i32 %call851 to i64, !dbg !96
  %eq853 = icmp eq i64 %p.nat852, 37, !dbg !96
  %eq.i64854 = zext i1 %eq853 to i64, !dbg !96
  %cond855 = trunc i64 %eq.i64854 to i1, !dbg !96
  br i1 %cond855, label %then856, label %else857, !dbg !96

merge834:                                         ; preds = %merge858, %then832
  %ifval908 = phi i64 [ 0, %then832 ], [ %ifval907, %merge858 ], !dbg !94
  br label %merge810, !dbg !94

then856:                                          ; preds = %else833
  %self859 = load ptr, ptr %self, align 8, !dbg !96
  %v.i64860 = ptrtoint ptr %self859 to i64, !dbg !96
  %a.ptr861 = inttoptr i64 %v.i64860 to ptr, !dbg !96
  call void @Lexer.advance(ptr %a.ptr861), !dbg !96
  %self862 = load ptr, ptr %self, align 8, !dbg !97
  %v.i64863 = ptrtoint ptr %self862 to i64, !dbg !97
  %etag864 = call i64 @TokenKind.MinusPercent(), !dbg !97
  %a.ptr865 = inttoptr i64 %v.i64863 to ptr, !dbg !97
  %a.ptr866 = inttoptr i64 %etag864 to ptr, !dbg !97
  %a.ptr867 = inttoptr i64 %call to ptr, !dbg !97
  %call868 = call i64 @Lexer.make_token(ptr %a.ptr865, ptr %a.ptr866, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), ptr %a.ptr867), !dbg !97
  store i64 %call868, ptr %tok, align 8, !dbg !97
  %self869 = load ptr, ptr %self, align 8, !dbg !97
  %v.i64870 = ptrtoint ptr %self869 to i64, !dbg !97
  %a.ptr871 = inttoptr i64 %v.i64870 to ptr, !dbg !97
  call void @Lexer.advance(ptr %a.ptr871), !dbg !97
  br label %merge858, !dbg !97

else857:                                          ; preds = %else833
  %self872 = load ptr, ptr %self, align 8, !dbg !97
  %v.i64873 = ptrtoint ptr %self872 to i64, !dbg !97
  %a.ptr874 = inttoptr i64 %v.i64873 to ptr, !dbg !97
  %call875 = call i32 @Lexer.peek(ptr %a.ptr874), !dbg !97
  %p.nat876 = sext i32 %call875 to i64, !dbg !97
  %eq877 = icmp eq i64 %p.nat876, 124, !dbg !97
  %eq.i64878 = zext i1 %eq877 to i64, !dbg !97
  %cond879 = trunc i64 %eq.i64878 to i1, !dbg !97
  br i1 %cond879, label %then880, label %else881, !dbg !97

merge858:                                         ; preds = %merge882, %then856
  %ifval907 = phi i64 [ 0, %then856 ], [ %ifval906, %merge882 ], !dbg !94
  br label %merge834, !dbg !94

then880:                                          ; preds = %else857
  %self883 = load ptr, ptr %self, align 8, !dbg !97
  %v.i64884 = ptrtoint ptr %self883 to i64, !dbg !97
  %a.ptr885 = inttoptr i64 %v.i64884 to ptr, !dbg !97
  call void @Lexer.advance(ptr %a.ptr885), !dbg !97
  %self886 = load ptr, ptr %self, align 8, !dbg !98
  %v.i64887 = ptrtoint ptr %self886 to i64, !dbg !98
  %etag888 = call i64 @TokenKind.MinusPipe(), !dbg !98
  %a.ptr889 = inttoptr i64 %v.i64887 to ptr, !dbg !98
  %a.ptr890 = inttoptr i64 %etag888 to ptr, !dbg !98
  %a.ptr891 = inttoptr i64 %call to ptr, !dbg !98
  %call892 = call i64 @Lexer.make_token(ptr %a.ptr889, ptr %a.ptr890, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr %a.ptr891), !dbg !98
  store i64 %call892, ptr %tok, align 8, !dbg !98
  %self893 = load ptr, ptr %self, align 8, !dbg !98
  %v.i64894 = ptrtoint ptr %self893 to i64, !dbg !98
  %a.ptr895 = inttoptr i64 %v.i64894 to ptr, !dbg !98
  call void @Lexer.advance(ptr %a.ptr895), !dbg !98
  br label %merge882, !dbg !98

else881:                                          ; preds = %else857
  %self896 = load ptr, ptr %self, align 8, !dbg !94
  %v.i64897 = ptrtoint ptr %self896 to i64, !dbg !94
  %etag898 = call i64 @TokenKind.Minus(), !dbg !94
  %a.ptr899 = inttoptr i64 %v.i64897 to ptr, !dbg !94
  %a.ptr900 = inttoptr i64 %etag898 to ptr, !dbg !94
  %a.ptr901 = inttoptr i64 %call to ptr, !dbg !94
  %call902 = call i64 @Lexer.make_token(ptr %a.ptr899, ptr %a.ptr900, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr %a.ptr901), !dbg !94
  store i64 %call902, ptr %tok, align 8, !dbg !94
  %self903 = load ptr, ptr %self, align 8, !dbg !94
  %v.i64904 = ptrtoint ptr %self903 to i64, !dbg !94
  %a.ptr905 = inttoptr i64 %v.i64904 to ptr, !dbg !94
  call void @Lexer.advance(ptr %a.ptr905), !dbg !94
  br label %merge882, !dbg !94

merge882:                                         ; preds = %else881, %then880
  %ifval906 = phi i64 [ 0, %then880 ], [ 0, %else881 ], !dbg !94
  br label %merge858, !dbg !94

then918:                                          ; preds = %else798
  %self921 = load ptr, ptr %self, align 8, !dbg !94
  %v.i64922 = ptrtoint ptr %self921 to i64, !dbg !94
  %a.ptr923 = inttoptr i64 %v.i64922 to ptr, !dbg !94
  %call924 = call i32 @Lexer.peek(ptr %a.ptr923), !dbg !94
  %p.nat925 = sext i32 %call924 to i64, !dbg !94
  %eq926 = icmp eq i64 %p.nat925, 61, !dbg !94
  %eq.i64927 = zext i1 %eq926 to i64, !dbg !94
  %cond928 = trunc i64 %eq.i64927 to i1, !dbg !94
  br i1 %cond928, label %then929, label %else930, !dbg !94

else919:                                          ; preds = %else798
  %self1006 = load ptr, ptr %self, align 8, !dbg !99
  %v.i641007 = ptrtoint ptr %self1006 to i64, !dbg !99
  %s.ptr1008 = inttoptr i64 %v.i641007 to ptr, !dbg !99
  %field1009 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1008, i32 0, i32 4, !dbg !99
  %ch1010 = load i64, ptr %field1009, align 8, !dbg !99
  %eq1011 = icmp eq i64 %ch1010, 47, !dbg !99
  %eq.i641012 = zext i1 %eq1011 to i64, !dbg !99
  %cond1013 = trunc i64 %eq.i641012 to i1, !dbg !99
  br i1 %cond1013, label %then1014, label %else1015, !dbg !99

merge920:                                         ; preds = %merge1016, %merge931
  %ifval1435 = phi i64 [ %ifval1005, %merge931 ], [ %ifval1434, %merge1016 ], !dbg !61
  br label %merge799, !dbg !61

then929:                                          ; preds = %then918
  %self932 = load ptr, ptr %self, align 8, !dbg !94
  %v.i64933 = ptrtoint ptr %self932 to i64, !dbg !94
  %a.ptr934 = inttoptr i64 %v.i64933 to ptr, !dbg !94
  call void @Lexer.advance(ptr %a.ptr934), !dbg !94
  %self935 = load ptr, ptr %self, align 8, !dbg !100
  %v.i64936 = ptrtoint ptr %self935 to i64, !dbg !100
  %etag937 = call i64 @TokenKind.StarEq(), !dbg !100
  %a.ptr938 = inttoptr i64 %v.i64936 to ptr, !dbg !100
  %a.ptr939 = inttoptr i64 %etag937 to ptr, !dbg !100
  %a.ptr940 = inttoptr i64 %call to ptr, !dbg !100
  %call941 = call i64 @Lexer.make_token(ptr %a.ptr938, ptr %a.ptr939, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr %a.ptr940), !dbg !100
  store i64 %call941, ptr %tok, align 8, !dbg !100
  %self942 = load ptr, ptr %self, align 8, !dbg !100
  %v.i64943 = ptrtoint ptr %self942 to i64, !dbg !100
  %a.ptr944 = inttoptr i64 %v.i64943 to ptr, !dbg !100
  call void @Lexer.advance(ptr %a.ptr944), !dbg !100
  br label %merge931, !dbg !100

else930:                                          ; preds = %then918
  %self945 = load ptr, ptr %self, align 8, !dbg !100
  %v.i64946 = ptrtoint ptr %self945 to i64, !dbg !100
  %a.ptr947 = inttoptr i64 %v.i64946 to ptr, !dbg !100
  %call948 = call i32 @Lexer.peek(ptr %a.ptr947), !dbg !100
  %p.nat949 = sext i32 %call948 to i64, !dbg !100
  %eq950 = icmp eq i64 %p.nat949, 37, !dbg !100
  %eq.i64951 = zext i1 %eq950 to i64, !dbg !100
  %cond952 = trunc i64 %eq.i64951 to i1, !dbg !100
  br i1 %cond952, label %then953, label %else954, !dbg !100

merge931:                                         ; preds = %merge955, %then929
  %ifval1005 = phi i64 [ 0, %then929 ], [ %ifval1004, %merge955 ], !dbg !99
  br label %merge920, !dbg !99

then953:                                          ; preds = %else930
  %self956 = load ptr, ptr %self, align 8, !dbg !100
  %v.i64957 = ptrtoint ptr %self956 to i64, !dbg !100
  %a.ptr958 = inttoptr i64 %v.i64957 to ptr, !dbg !100
  call void @Lexer.advance(ptr %a.ptr958), !dbg !100
  %self959 = load ptr, ptr %self, align 8, !dbg !101
  %v.i64960 = ptrtoint ptr %self959 to i64, !dbg !101
  %etag961 = call i64 @TokenKind.StarPercent(), !dbg !101
  %a.ptr962 = inttoptr i64 %v.i64960 to ptr, !dbg !101
  %a.ptr963 = inttoptr i64 %etag961 to ptr, !dbg !101
  %a.ptr964 = inttoptr i64 %call to ptr, !dbg !101
  %call965 = call i64 @Lexer.make_token(ptr %a.ptr962, ptr %a.ptr963, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), ptr %a.ptr964), !dbg !101
  store i64 %call965, ptr %tok, align 8, !dbg !101
  %self966 = load ptr, ptr %self, align 8, !dbg !101
  %v.i64967 = ptrtoint ptr %self966 to i64, !dbg !101
  %a.ptr968 = inttoptr i64 %v.i64967 to ptr, !dbg !101
  call void @Lexer.advance(ptr %a.ptr968), !dbg !101
  br label %merge955, !dbg !101

else954:                                          ; preds = %else930
  %self969 = load ptr, ptr %self, align 8, !dbg !101
  %v.i64970 = ptrtoint ptr %self969 to i64, !dbg !101
  %a.ptr971 = inttoptr i64 %v.i64970 to ptr, !dbg !101
  %call972 = call i32 @Lexer.peek(ptr %a.ptr971), !dbg !101
  %p.nat973 = sext i32 %call972 to i64, !dbg !101
  %eq974 = icmp eq i64 %p.nat973, 124, !dbg !101
  %eq.i64975 = zext i1 %eq974 to i64, !dbg !101
  %cond976 = trunc i64 %eq.i64975 to i1, !dbg !101
  br i1 %cond976, label %then977, label %else978, !dbg !101

merge955:                                         ; preds = %merge979, %then953
  %ifval1004 = phi i64 [ 0, %then953 ], [ %ifval1003, %merge979 ], !dbg !99
  br label %merge931, !dbg !99

then977:                                          ; preds = %else954
  %self980 = load ptr, ptr %self, align 8, !dbg !101
  %v.i64981 = ptrtoint ptr %self980 to i64, !dbg !101
  %a.ptr982 = inttoptr i64 %v.i64981 to ptr, !dbg !101
  call void @Lexer.advance(ptr %a.ptr982), !dbg !101
  %self983 = load ptr, ptr %self, align 8, !dbg !102
  %v.i64984 = ptrtoint ptr %self983 to i64, !dbg !102
  %etag985 = call i64 @TokenKind.StarPipe(), !dbg !102
  %a.ptr986 = inttoptr i64 %v.i64984 to ptr, !dbg !102
  %a.ptr987 = inttoptr i64 %etag985 to ptr, !dbg !102
  %a.ptr988 = inttoptr i64 %call to ptr, !dbg !102
  %call989 = call i64 @Lexer.make_token(ptr %a.ptr986, ptr %a.ptr987, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr %a.ptr988), !dbg !102
  store i64 %call989, ptr %tok, align 8, !dbg !102
  %self990 = load ptr, ptr %self, align 8, !dbg !102
  %v.i64991 = ptrtoint ptr %self990 to i64, !dbg !102
  %a.ptr992 = inttoptr i64 %v.i64991 to ptr, !dbg !102
  call void @Lexer.advance(ptr %a.ptr992), !dbg !102
  br label %merge979, !dbg !102

else978:                                          ; preds = %else954
  %self993 = load ptr, ptr %self, align 8, !dbg !99
  %v.i64994 = ptrtoint ptr %self993 to i64, !dbg !99
  %etag995 = call i64 @TokenKind.Star(), !dbg !99
  %a.ptr996 = inttoptr i64 %v.i64994 to ptr, !dbg !99
  %a.ptr997 = inttoptr i64 %etag995 to ptr, !dbg !99
  %a.ptr998 = inttoptr i64 %call to ptr, !dbg !99
  %call999 = call i64 @Lexer.make_token(ptr %a.ptr996, ptr %a.ptr997, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), ptr %a.ptr998), !dbg !99
  store i64 %call999, ptr %tok, align 8, !dbg !99
  %self1000 = load ptr, ptr %self, align 8, !dbg !99
  %v.i641001 = ptrtoint ptr %self1000 to i64, !dbg !99
  %a.ptr1002 = inttoptr i64 %v.i641001 to ptr, !dbg !99
  call void @Lexer.advance(ptr %a.ptr1002), !dbg !99
  br label %merge979, !dbg !99

merge979:                                         ; preds = %else978, %then977
  %ifval1003 = phi i64 [ 0, %then977 ], [ 0, %else978 ], !dbg !99
  br label %merge955, !dbg !99

then1014:                                         ; preds = %else919
  %self1017 = load ptr, ptr %self, align 8, !dbg !99
  %v.i641018 = ptrtoint ptr %self1017 to i64, !dbg !99
  %a.ptr1019 = inttoptr i64 %v.i641018 to ptr, !dbg !99
  %call1020 = call i32 @Lexer.peek(ptr %a.ptr1019), !dbg !99
  %p.nat1021 = sext i32 %call1020 to i64, !dbg !99
  %eq1022 = icmp eq i64 %p.nat1021, 61, !dbg !99
  %eq.i641023 = zext i1 %eq1022 to i64, !dbg !99
  %cond1024 = trunc i64 %eq.i641023 to i1, !dbg !99
  br i1 %cond1024, label %then1025, label %else1026, !dbg !99

else1015:                                         ; preds = %else919
  %self1052 = load ptr, ptr %self, align 8, !dbg !103
  %v.i641053 = ptrtoint ptr %self1052 to i64, !dbg !103
  %s.ptr1054 = inttoptr i64 %v.i641053 to ptr, !dbg !103
  %field1055 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1054, i32 0, i32 4, !dbg !103
  %ch1056 = load i64, ptr %field1055, align 8, !dbg !103
  %eq1057 = icmp eq i64 %ch1056, 37, !dbg !103
  %eq.i641058 = zext i1 %eq1057 to i64, !dbg !103
  %cond1059 = trunc i64 %eq.i641058 to i1, !dbg !103
  br i1 %cond1059, label %then1060, label %else1061, !dbg !103

merge1016:                                        ; preds = %merge1062, %merge1027
  %ifval1434 = phi i64 [ %ifval1051, %merge1027 ], [ %ifval1433, %merge1062 ], !dbg !61
  br label %merge920, !dbg !61

then1025:                                         ; preds = %then1014
  %self1028 = load ptr, ptr %self, align 8, !dbg !99
  %v.i641029 = ptrtoint ptr %self1028 to i64, !dbg !99
  %a.ptr1030 = inttoptr i64 %v.i641029 to ptr, !dbg !99
  call void @Lexer.advance(ptr %a.ptr1030), !dbg !99
  %self1031 = load ptr, ptr %self, align 8, !dbg !104
  %v.i641032 = ptrtoint ptr %self1031 to i64, !dbg !104
  %etag1033 = call i64 @TokenKind.SlashEq(), !dbg !104
  %a.ptr1034 = inttoptr i64 %v.i641032 to ptr, !dbg !104
  %a.ptr1035 = inttoptr i64 %etag1033 to ptr, !dbg !104
  %a.ptr1036 = inttoptr i64 %call to ptr, !dbg !104
  %call1037 = call i64 @Lexer.make_token(ptr %a.ptr1034, ptr %a.ptr1035, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1036), !dbg !104
  store i64 %call1037, ptr %tok, align 8, !dbg !104
  %self1038 = load ptr, ptr %self, align 8, !dbg !104
  %v.i641039 = ptrtoint ptr %self1038 to i64, !dbg !104
  %a.ptr1040 = inttoptr i64 %v.i641039 to ptr, !dbg !104
  call void @Lexer.advance(ptr %a.ptr1040), !dbg !104
  br label %merge1027, !dbg !104

else1026:                                         ; preds = %then1014
  %self1041 = load ptr, ptr %self, align 8, !dbg !103
  %v.i641042 = ptrtoint ptr %self1041 to i64, !dbg !103
  %etag1043 = call i64 @TokenKind.Slash(), !dbg !103
  %a.ptr1044 = inttoptr i64 %v.i641042 to ptr, !dbg !103
  %a.ptr1045 = inttoptr i64 %etag1043 to ptr, !dbg !103
  %a.ptr1046 = inttoptr i64 %call to ptr, !dbg !103
  %call1047 = call i64 @Lexer.make_token(ptr %a.ptr1044, ptr %a.ptr1045, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1046), !dbg !103
  store i64 %call1047, ptr %tok, align 8, !dbg !103
  %self1048 = load ptr, ptr %self, align 8, !dbg !103
  %v.i641049 = ptrtoint ptr %self1048 to i64, !dbg !103
  %a.ptr1050 = inttoptr i64 %v.i641049 to ptr, !dbg !103
  call void @Lexer.advance(ptr %a.ptr1050), !dbg !103
  br label %merge1027, !dbg !103

merge1027:                                        ; preds = %else1026, %then1025
  %ifval1051 = phi i64 [ 0, %then1025 ], [ 0, %else1026 ], !dbg !103
  br label %merge1016, !dbg !103

then1060:                                         ; preds = %else1015
  %self1063 = load ptr, ptr %self, align 8, !dbg !103
  %v.i641064 = ptrtoint ptr %self1063 to i64, !dbg !103
  %a.ptr1065 = inttoptr i64 %v.i641064 to ptr, !dbg !103
  %call1066 = call i32 @Lexer.peek(ptr %a.ptr1065), !dbg !103
  %p.nat1067 = sext i32 %call1066 to i64, !dbg !103
  %eq1068 = icmp eq i64 %p.nat1067, 61, !dbg !103
  %eq.i641069 = zext i1 %eq1068 to i64, !dbg !103
  %cond1070 = trunc i64 %eq.i641069 to i1, !dbg !103
  br i1 %cond1070, label %then1071, label %else1072, !dbg !103

else1061:                                         ; preds = %else1015
  %self1098 = load ptr, ptr %self, align 8, !dbg !105
  %v.i641099 = ptrtoint ptr %self1098 to i64, !dbg !105
  %s.ptr1100 = inttoptr i64 %v.i641099 to ptr, !dbg !105
  %field1101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1100, i32 0, i32 4, !dbg !105
  %ch1102 = load i64, ptr %field1101, align 8, !dbg !105
  %eq1103 = icmp eq i64 %ch1102, 38, !dbg !105
  %eq.i641104 = zext i1 %eq1103 to i64, !dbg !105
  %cond1105 = trunc i64 %eq.i641104 to i1, !dbg !105
  br i1 %cond1105, label %then1106, label %else1107, !dbg !105

merge1062:                                        ; preds = %merge1108, %merge1073
  %ifval1433 = phi i64 [ %ifval1097, %merge1073 ], [ %ifval1432, %merge1108 ], !dbg !61
  br label %merge1016, !dbg !61

then1071:                                         ; preds = %then1060
  %self1074 = load ptr, ptr %self, align 8, !dbg !103
  %v.i641075 = ptrtoint ptr %self1074 to i64, !dbg !103
  %a.ptr1076 = inttoptr i64 %v.i641075 to ptr, !dbg !103
  call void @Lexer.advance(ptr %a.ptr1076), !dbg !103
  %self1077 = load ptr, ptr %self, align 8, !dbg !106
  %v.i641078 = ptrtoint ptr %self1077 to i64, !dbg !106
  %etag1079 = call i64 @TokenKind.PercentEq(), !dbg !106
  %a.ptr1080 = inttoptr i64 %v.i641078 to ptr, !dbg !106
  %a.ptr1081 = inttoptr i64 %etag1079 to ptr, !dbg !106
  %a.ptr1082 = inttoptr i64 %call to ptr, !dbg !106
  %call1083 = call i64 @Lexer.make_token(ptr %a.ptr1080, ptr %a.ptr1081, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1082), !dbg !106
  store i64 %call1083, ptr %tok, align 8, !dbg !106
  %self1084 = load ptr, ptr %self, align 8, !dbg !106
  %v.i641085 = ptrtoint ptr %self1084 to i64, !dbg !106
  %a.ptr1086 = inttoptr i64 %v.i641085 to ptr, !dbg !106
  call void @Lexer.advance(ptr %a.ptr1086), !dbg !106
  br label %merge1073, !dbg !106

else1072:                                         ; preds = %then1060
  %self1087 = load ptr, ptr %self, align 8, !dbg !105
  %v.i641088 = ptrtoint ptr %self1087 to i64, !dbg !105
  %etag1089 = call i64 @TokenKind.Percent(), !dbg !105
  %a.ptr1090 = inttoptr i64 %v.i641088 to ptr, !dbg !105
  %a.ptr1091 = inttoptr i64 %etag1089 to ptr, !dbg !105
  %a.ptr1092 = inttoptr i64 %call to ptr, !dbg !105
  %call1093 = call i64 @Lexer.make_token(ptr %a.ptr1090, ptr %a.ptr1091, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1092), !dbg !105
  store i64 %call1093, ptr %tok, align 8, !dbg !105
  %self1094 = load ptr, ptr %self, align 8, !dbg !105
  %v.i641095 = ptrtoint ptr %self1094 to i64, !dbg !105
  %a.ptr1096 = inttoptr i64 %v.i641095 to ptr, !dbg !105
  call void @Lexer.advance(ptr %a.ptr1096), !dbg !105
  br label %merge1073, !dbg !105

merge1073:                                        ; preds = %else1072, %then1071
  %ifval1097 = phi i64 [ 0, %then1071 ], [ 0, %else1072 ], !dbg !105
  br label %merge1062, !dbg !105

then1106:                                         ; preds = %else1061
  %self1109 = load ptr, ptr %self, align 8, !dbg !105
  %v.i641110 = ptrtoint ptr %self1109 to i64, !dbg !105
  %a.ptr1111 = inttoptr i64 %v.i641110 to ptr, !dbg !105
  %call1112 = call i32 @Lexer.peek(ptr %a.ptr1111), !dbg !105
  %p.nat1113 = sext i32 %call1112 to i64, !dbg !105
  %eq1114 = icmp eq i64 %p.nat1113, 61, !dbg !105
  %eq.i641115 = zext i1 %eq1114 to i64, !dbg !105
  %cond1116 = trunc i64 %eq.i641115 to i1, !dbg !105
  br i1 %cond1116, label %then1117, label %else1118, !dbg !105

else1107:                                         ; preds = %else1061
  %self1144 = load ptr, ptr %self, align 8, !dbg !107
  %v.i641145 = ptrtoint ptr %self1144 to i64, !dbg !107
  %s.ptr1146 = inttoptr i64 %v.i641145 to ptr, !dbg !107
  %field1147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1146, i32 0, i32 4, !dbg !107
  %ch1148 = load i64, ptr %field1147, align 8, !dbg !107
  %eq1149 = icmp eq i64 %ch1148, 124, !dbg !107
  %eq.i641150 = zext i1 %eq1149 to i64, !dbg !107
  %cond1151 = trunc i64 %eq.i641150 to i1, !dbg !107
  br i1 %cond1151, label %then1152, label %else1153, !dbg !107

merge1108:                                        ; preds = %merge1154, %merge1119
  %ifval1432 = phi i64 [ %ifval1143, %merge1119 ], [ %ifval1431, %merge1154 ], !dbg !61
  br label %merge1062, !dbg !61

then1117:                                         ; preds = %then1106
  %self1120 = load ptr, ptr %self, align 8, !dbg !105
  %v.i641121 = ptrtoint ptr %self1120 to i64, !dbg !105
  %a.ptr1122 = inttoptr i64 %v.i641121 to ptr, !dbg !105
  call void @Lexer.advance(ptr %a.ptr1122), !dbg !105
  %self1123 = load ptr, ptr %self, align 8, !dbg !108
  %v.i641124 = ptrtoint ptr %self1123 to i64, !dbg !108
  %etag1125 = call i64 @TokenKind.AmpEq(), !dbg !108
  %a.ptr1126 = inttoptr i64 %v.i641124 to ptr, !dbg !108
  %a.ptr1127 = inttoptr i64 %etag1125 to ptr, !dbg !108
  %a.ptr1128 = inttoptr i64 %call to ptr, !dbg !108
  %call1129 = call i64 @Lexer.make_token(ptr %a.ptr1126, ptr %a.ptr1127, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1128), !dbg !108
  store i64 %call1129, ptr %tok, align 8, !dbg !108
  %self1130 = load ptr, ptr %self, align 8, !dbg !108
  %v.i641131 = ptrtoint ptr %self1130 to i64, !dbg !108
  %a.ptr1132 = inttoptr i64 %v.i641131 to ptr, !dbg !108
  call void @Lexer.advance(ptr %a.ptr1132), !dbg !108
  br label %merge1119, !dbg !108

else1118:                                         ; preds = %then1106
  %self1133 = load ptr, ptr %self, align 8, !dbg !107
  %v.i641134 = ptrtoint ptr %self1133 to i64, !dbg !107
  %etag1135 = call i64 @TokenKind.Amp(), !dbg !107
  %a.ptr1136 = inttoptr i64 %v.i641134 to ptr, !dbg !107
  %a.ptr1137 = inttoptr i64 %etag1135 to ptr, !dbg !107
  %a.ptr1138 = inttoptr i64 %call to ptr, !dbg !107
  %call1139 = call i64 @Lexer.make_token(ptr %a.ptr1136, ptr %a.ptr1137, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1138), !dbg !107
  store i64 %call1139, ptr %tok, align 8, !dbg !107
  %self1140 = load ptr, ptr %self, align 8, !dbg !107
  %v.i641141 = ptrtoint ptr %self1140 to i64, !dbg !107
  %a.ptr1142 = inttoptr i64 %v.i641141 to ptr, !dbg !107
  call void @Lexer.advance(ptr %a.ptr1142), !dbg !107
  br label %merge1119, !dbg !107

merge1119:                                        ; preds = %else1118, %then1117
  %ifval1143 = phi i64 [ 0, %then1117 ], [ 0, %else1118 ], !dbg !107
  br label %merge1108, !dbg !107

then1152:                                         ; preds = %else1107
  %self1155 = load ptr, ptr %self, align 8, !dbg !107
  %v.i641156 = ptrtoint ptr %self1155 to i64, !dbg !107
  %a.ptr1157 = inttoptr i64 %v.i641156 to ptr, !dbg !107
  %call1158 = call i32 @Lexer.peek(ptr %a.ptr1157), !dbg !107
  %p.nat1159 = sext i32 %call1158 to i64, !dbg !107
  %eq1160 = icmp eq i64 %p.nat1159, 61, !dbg !107
  %eq.i641161 = zext i1 %eq1160 to i64, !dbg !107
  %cond1162 = trunc i64 %eq.i641161 to i1, !dbg !107
  br i1 %cond1162, label %then1163, label %else1164, !dbg !107

else1153:                                         ; preds = %else1107
  %self1190 = load ptr, ptr %self, align 8, !dbg !109
  %v.i641191 = ptrtoint ptr %self1190 to i64, !dbg !109
  %s.ptr1192 = inttoptr i64 %v.i641191 to ptr, !dbg !109
  %field1193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1192, i32 0, i32 4, !dbg !109
  %ch1194 = load i64, ptr %field1193, align 8, !dbg !109
  %eq1195 = icmp eq i64 %ch1194, 94, !dbg !109
  %eq.i641196 = zext i1 %eq1195 to i64, !dbg !109
  %cond1197 = trunc i64 %eq.i641196 to i1, !dbg !109
  br i1 %cond1197, label %then1198, label %else1199, !dbg !109

merge1154:                                        ; preds = %merge1200, %merge1165
  %ifval1431 = phi i64 [ %ifval1189, %merge1165 ], [ %ifval1430, %merge1200 ], !dbg !61
  br label %merge1108, !dbg !61

then1163:                                         ; preds = %then1152
  %self1166 = load ptr, ptr %self, align 8, !dbg !107
  %v.i641167 = ptrtoint ptr %self1166 to i64, !dbg !107
  %a.ptr1168 = inttoptr i64 %v.i641167 to ptr, !dbg !107
  call void @Lexer.advance(ptr %a.ptr1168), !dbg !107
  %self1169 = load ptr, ptr %self, align 8, !dbg !110
  %v.i641170 = ptrtoint ptr %self1169 to i64, !dbg !110
  %etag1171 = call i64 @TokenKind.PipeEq(), !dbg !110
  %a.ptr1172 = inttoptr i64 %v.i641170 to ptr, !dbg !110
  %a.ptr1173 = inttoptr i64 %etag1171 to ptr, !dbg !110
  %a.ptr1174 = inttoptr i64 %call to ptr, !dbg !110
  %call1175 = call i64 @Lexer.make_token(ptr %a.ptr1172, ptr %a.ptr1173, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1174), !dbg !110
  store i64 %call1175, ptr %tok, align 8, !dbg !110
  %self1176 = load ptr, ptr %self, align 8, !dbg !110
  %v.i641177 = ptrtoint ptr %self1176 to i64, !dbg !110
  %a.ptr1178 = inttoptr i64 %v.i641177 to ptr, !dbg !110
  call void @Lexer.advance(ptr %a.ptr1178), !dbg !110
  br label %merge1165, !dbg !110

else1164:                                         ; preds = %then1152
  %self1179 = load ptr, ptr %self, align 8, !dbg !109
  %v.i641180 = ptrtoint ptr %self1179 to i64, !dbg !109
  %etag1181 = call i64 @TokenKind.Pipe(), !dbg !109
  %a.ptr1182 = inttoptr i64 %v.i641180 to ptr, !dbg !109
  %a.ptr1183 = inttoptr i64 %etag1181 to ptr, !dbg !109
  %a.ptr1184 = inttoptr i64 %call to ptr, !dbg !109
  %call1185 = call i64 @Lexer.make_token(ptr %a.ptr1182, ptr %a.ptr1183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1184), !dbg !109
  store i64 %call1185, ptr %tok, align 8, !dbg !109
  %self1186 = load ptr, ptr %self, align 8, !dbg !109
  %v.i641187 = ptrtoint ptr %self1186 to i64, !dbg !109
  %a.ptr1188 = inttoptr i64 %v.i641187 to ptr, !dbg !109
  call void @Lexer.advance(ptr %a.ptr1188), !dbg !109
  br label %merge1165, !dbg !109

merge1165:                                        ; preds = %else1164, %then1163
  %ifval1189 = phi i64 [ 0, %then1163 ], [ 0, %else1164 ], !dbg !109
  br label %merge1154, !dbg !109

then1198:                                         ; preds = %else1153
  %self1201 = load ptr, ptr %self, align 8, !dbg !109
  %v.i641202 = ptrtoint ptr %self1201 to i64, !dbg !109
  %a.ptr1203 = inttoptr i64 %v.i641202 to ptr, !dbg !109
  %call1204 = call i32 @Lexer.peek(ptr %a.ptr1203), !dbg !109
  %p.nat1205 = sext i32 %call1204 to i64, !dbg !109
  %eq1206 = icmp eq i64 %p.nat1205, 61, !dbg !109
  %eq.i641207 = zext i1 %eq1206 to i64, !dbg !109
  %cond1208 = trunc i64 %eq.i641207 to i1, !dbg !109
  br i1 %cond1208, label %then1209, label %else1210, !dbg !109

else1199:                                         ; preds = %else1153
  %self1236 = load ptr, ptr %self, align 8, !dbg !111
  %v.i641237 = ptrtoint ptr %self1236 to i64, !dbg !111
  %s.ptr1238 = inttoptr i64 %v.i641237 to ptr, !dbg !111
  %field1239 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1238, i32 0, i32 4, !dbg !111
  %ch1240 = load i64, ptr %field1239, align 8, !dbg !111
  %eq1241 = icmp eq i64 %ch1240, 63, !dbg !111
  %eq.i641242 = zext i1 %eq1241 to i64, !dbg !111
  %cond1243 = trunc i64 %eq.i641242 to i1, !dbg !111
  br i1 %cond1243, label %then1244, label %else1245, !dbg !111

merge1200:                                        ; preds = %merge1246, %merge1211
  %ifval1430 = phi i64 [ %ifval1235, %merge1211 ], [ %ifval1429, %merge1246 ], !dbg !61
  br label %merge1154, !dbg !61

then1209:                                         ; preds = %then1198
  %self1212 = load ptr, ptr %self, align 8, !dbg !109
  %v.i641213 = ptrtoint ptr %self1212 to i64, !dbg !109
  %a.ptr1214 = inttoptr i64 %v.i641213 to ptr, !dbg !109
  call void @Lexer.advance(ptr %a.ptr1214), !dbg !109
  %self1215 = load ptr, ptr %self, align 8, !dbg !112
  %v.i641216 = ptrtoint ptr %self1215 to i64, !dbg !112
  %etag1217 = call i64 @TokenKind.CaretEq(), !dbg !112
  %a.ptr1218 = inttoptr i64 %v.i641216 to ptr, !dbg !112
  %a.ptr1219 = inttoptr i64 %etag1217 to ptr, !dbg !112
  %a.ptr1220 = inttoptr i64 %call to ptr, !dbg !112
  %call1221 = call i64 @Lexer.make_token(ptr %a.ptr1218, ptr %a.ptr1219, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1220), !dbg !112
  store i64 %call1221, ptr %tok, align 8, !dbg !112
  %self1222 = load ptr, ptr %self, align 8, !dbg !112
  %v.i641223 = ptrtoint ptr %self1222 to i64, !dbg !112
  %a.ptr1224 = inttoptr i64 %v.i641223 to ptr, !dbg !112
  call void @Lexer.advance(ptr %a.ptr1224), !dbg !112
  br label %merge1211, !dbg !112

else1210:                                         ; preds = %then1198
  %self1225 = load ptr, ptr %self, align 8, !dbg !111
  %v.i641226 = ptrtoint ptr %self1225 to i64, !dbg !111
  %etag1227 = call i64 @TokenKind.Caret(), !dbg !111
  %a.ptr1228 = inttoptr i64 %v.i641226 to ptr, !dbg !111
  %a.ptr1229 = inttoptr i64 %etag1227 to ptr, !dbg !111
  %a.ptr1230 = inttoptr i64 %call to ptr, !dbg !111
  %call1231 = call i64 @Lexer.make_token(ptr %a.ptr1228, ptr %a.ptr1229, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1230), !dbg !111
  store i64 %call1231, ptr %tok, align 8, !dbg !111
  %self1232 = load ptr, ptr %self, align 8, !dbg !111
  %v.i641233 = ptrtoint ptr %self1232 to i64, !dbg !111
  %a.ptr1234 = inttoptr i64 %v.i641233 to ptr, !dbg !111
  call void @Lexer.advance(ptr %a.ptr1234), !dbg !111
  br label %merge1211, !dbg !111

merge1211:                                        ; preds = %else1210, %then1209
  %ifval1235 = phi i64 [ 0, %then1209 ], [ 0, %else1210 ], !dbg !111
  br label %merge1200, !dbg !111

then1244:                                         ; preds = %else1199
  %self1247 = load ptr, ptr %self, align 8, !dbg !111
  %v.i641248 = ptrtoint ptr %self1247 to i64, !dbg !111
  %a.ptr1249 = inttoptr i64 %v.i641248 to ptr, !dbg !111
  %call1250 = call i32 @Lexer.peek(ptr %a.ptr1249), !dbg !111
  %p.nat1251 = sext i32 %call1250 to i64, !dbg !111
  %eq1252 = icmp eq i64 %p.nat1251, 63, !dbg !111
  %eq.i641253 = zext i1 %eq1252 to i64, !dbg !111
  %cond1254 = trunc i64 %eq.i641253 to i1, !dbg !111
  br i1 %cond1254, label %then1255, label %else1256, !dbg !111

else1245:                                         ; preds = %else1199
  %self1282 = load ptr, ptr %self, align 8, !dbg !113
  %v.i641283 = ptrtoint ptr %self1282 to i64, !dbg !113
  %s.ptr1284 = inttoptr i64 %v.i641283 to ptr, !dbg !113
  %field1285 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1284, i32 0, i32 4, !dbg !113
  %ch1286 = load i64, ptr %field1285, align 8, !dbg !113
  %eq1287 = icmp eq i64 %ch1286, 64, !dbg !113
  %eq.i641288 = zext i1 %eq1287 to i64, !dbg !113
  %cond1289 = trunc i64 %eq.i641288 to i1, !dbg !113
  br i1 %cond1289, label %then1290, label %else1291, !dbg !113

merge1246:                                        ; preds = %merge1292, %merge1257
  %ifval1429 = phi i64 [ %ifval1281, %merge1257 ], [ %ifval1428, %merge1292 ], !dbg !61
  br label %merge1200, !dbg !61

then1255:                                         ; preds = %then1244
  %self1258 = load ptr, ptr %self, align 8, !dbg !111
  %v.i641259 = ptrtoint ptr %self1258 to i64, !dbg !111
  %a.ptr1260 = inttoptr i64 %v.i641259 to ptr, !dbg !111
  call void @Lexer.advance(ptr %a.ptr1260), !dbg !111
  %self1261 = load ptr, ptr %self, align 8, !dbg !114
  %v.i641262 = ptrtoint ptr %self1261 to i64, !dbg !114
  %etag1263 = call i64 @TokenKind.Question2(), !dbg !114
  %a.ptr1264 = inttoptr i64 %v.i641262 to ptr, !dbg !114
  %a.ptr1265 = inttoptr i64 %etag1263 to ptr, !dbg !114
  %a.ptr1266 = inttoptr i64 %call to ptr, !dbg !114
  %call1267 = call i64 @Lexer.make_token(ptr %a.ptr1264, ptr %a.ptr1265, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1266), !dbg !114
  store i64 %call1267, ptr %tok, align 8, !dbg !114
  %self1268 = load ptr, ptr %self, align 8, !dbg !114
  %v.i641269 = ptrtoint ptr %self1268 to i64, !dbg !114
  %a.ptr1270 = inttoptr i64 %v.i641269 to ptr, !dbg !114
  call void @Lexer.advance(ptr %a.ptr1270), !dbg !114
  br label %merge1257, !dbg !114

else1256:                                         ; preds = %then1244
  %self1271 = load ptr, ptr %self, align 8, !dbg !113
  %v.i641272 = ptrtoint ptr %self1271 to i64, !dbg !113
  %etag1273 = call i64 @TokenKind.Illegal(), !dbg !113
  %a.ptr1274 = inttoptr i64 %v.i641272 to ptr, !dbg !113
  %a.ptr1275 = inttoptr i64 %etag1273 to ptr, !dbg !113
  %a.ptr1276 = inttoptr i64 %call to ptr, !dbg !113
  %call1277 = call i64 @Lexer.make_token(ptr %a.ptr1274, ptr %a.ptr1275, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1276), !dbg !113
  store i64 %call1277, ptr %tok, align 8, !dbg !113
  %self1278 = load ptr, ptr %self, align 8, !dbg !113
  %v.i641279 = ptrtoint ptr %self1278 to i64, !dbg !113
  %a.ptr1280 = inttoptr i64 %v.i641279 to ptr, !dbg !113
  call void @Lexer.advance(ptr %a.ptr1280), !dbg !113
  br label %merge1257, !dbg !113

merge1257:                                        ; preds = %else1256, %then1255
  %ifval1281 = phi i64 [ 0, %then1255 ], [ 0, %else1256 ], !dbg !113
  br label %merge1246, !dbg !113

then1290:                                         ; preds = %else1245
  %self1293 = load ptr, ptr %self, align 8, !dbg !115
  %v.i641294 = ptrtoint ptr %self1293 to i64, !dbg !115
  %etag1295 = call i64 @TokenKind.At(), !dbg !115
  %a.ptr1296 = inttoptr i64 %v.i641294 to ptr, !dbg !115
  %a.ptr1297 = inttoptr i64 %etag1295 to ptr, !dbg !115
  %a.ptr1298 = inttoptr i64 %call to ptr, !dbg !115
  %call1299 = call i64 @Lexer.make_token(ptr %a.ptr1296, ptr %a.ptr1297, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), ptr %a.ptr1298), !dbg !115
  store i64 %call1299, ptr %tok, align 8, !dbg !115
  %self1300 = load ptr, ptr %self, align 8, !dbg !115
  %v.i641301 = ptrtoint ptr %self1300 to i64, !dbg !115
  %a.ptr1302 = inttoptr i64 %v.i641301 to ptr, !dbg !115
  call void @Lexer.advance(ptr %a.ptr1302), !dbg !115
  br label %merge1292, !dbg !115

else1291:                                         ; preds = %else1245
  %self1303 = load ptr, ptr %self, align 8, !dbg !115
  %v.i641304 = ptrtoint ptr %self1303 to i64, !dbg !115
  %s.ptr1305 = inttoptr i64 %v.i641304 to ptr, !dbg !115
  %field1306 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1305, i32 0, i32 4, !dbg !115
  %ch1307 = load i64, ptr %field1306, align 8, !dbg !115
  %eq1308 = icmp eq i64 %ch1307, 39, !dbg !115
  %eq.i641309 = zext i1 %eq1308 to i64, !dbg !115
  %cond1310 = trunc i64 %eq.i641309 to i1, !dbg !115
  br i1 %cond1310, label %then1311, label %else1312, !dbg !115

merge1292:                                        ; preds = %merge1313, %then1290
  %ifval1428 = phi i64 [ 0, %then1290 ], [ %ifval1427, %merge1313 ], !dbg !61
  br label %merge1246, !dbg !61

then1311:                                         ; preds = %else1291
  %self1314 = load ptr, ptr %self, align 8, !dbg !116
  %v.i641315 = ptrtoint ptr %self1314 to i64, !dbg !116
  %a.ptr1316 = inttoptr i64 %v.i641315 to ptr, !dbg !116
  %a.ptr1317 = inttoptr i64 %call to ptr, !dbg !116
  %call1318 = call i64 @Lexer.scan_char_literal(ptr %a.ptr1316, ptr %a.ptr1317), !dbg !116
  store i64 %call1318, ptr %tok, align 8, !dbg !116
  br label %merge1313, !dbg !116

else1312:                                         ; preds = %else1291
  %self1319 = load ptr, ptr %self, align 8, !dbg !116
  %v.i641320 = ptrtoint ptr %self1319 to i64, !dbg !116
  %s.ptr1321 = inttoptr i64 %v.i641320 to ptr, !dbg !116
  %field1322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1321, i32 0, i32 4, !dbg !116
  %ch1323 = load i64, ptr %field1322, align 8, !dbg !116
  %eq1324 = icmp eq i64 %ch1323, 34, !dbg !116
  %eq.i641325 = zext i1 %eq1324 to i64, !dbg !116
  %cond1326 = trunc i64 %eq.i641325 to i1, !dbg !116
  br i1 %cond1326, label %then1327, label %else1328, !dbg !116

merge1313:                                        ; preds = %merge1329, %then1311
  %ifval1427 = phi i64 [ %call1318, %then1311 ], [ %ifval1426, %merge1329 ], !dbg !61
  br label %merge1292, !dbg !61

then1327:                                         ; preds = %else1312
  %self1330 = load ptr, ptr %self, align 8, !dbg !117
  %v.i641331 = ptrtoint ptr %self1330 to i64, !dbg !117
  %a.ptr1332 = inttoptr i64 %v.i641331 to ptr, !dbg !117
  %a.ptr1333 = inttoptr i64 %call to ptr, !dbg !117
  %call1334 = call i64 @Lexer.scan_string(ptr %a.ptr1332, ptr %a.ptr1333), !dbg !117
  store i64 %call1334, ptr %tok, align 8, !dbg !117
  br label %merge1329, !dbg !117

else1328:                                         ; preds = %else1312
  %self1335 = load ptr, ptr %self, align 8, !dbg !117
  %v.i641336 = ptrtoint ptr %self1335 to i64, !dbg !117
  %s.ptr1337 = inttoptr i64 %v.i641336 to ptr, !dbg !117
  %field1338 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1337, i32 0, i32 4, !dbg !117
  %ch1339 = load i64, ptr %field1338, align 8, !dbg !117
  %a.i32 = trunc i64 %ch1339 to i32, !dbg !117
  %call1340 = call i1 @is_digit(i32 %a.i32), !dbg !117
  %p.nat1341 = zext i1 %call1340 to i64, !dbg !117
  %cond1342 = trunc i64 %p.nat1341 to i1, !dbg !117
  br i1 %cond1342, label %then1343, label %else1344, !dbg !117

merge1329:                                        ; preds = %merge1345, %then1327
  %ifval1426 = phi i64 [ %call1334, %then1327 ], [ %ifval1425, %merge1345 ], !dbg !61
  br label %merge1313, !dbg !61

then1343:                                         ; preds = %else1328
  %self1346 = load ptr, ptr %self, align 8, !dbg !118
  %v.i641347 = ptrtoint ptr %self1346 to i64, !dbg !118
  %a.ptr1348 = inttoptr i64 %v.i641347 to ptr, !dbg !118
  %a.ptr1349 = inttoptr i64 %call to ptr, !dbg !118
  %call1350 = call i64 @Lexer.scan_number(ptr %a.ptr1348, ptr %a.ptr1349), !dbg !118
  store i64 %call1350, ptr %tok, align 8, !dbg !118
  br label %merge1345, !dbg !118

else1344:                                         ; preds = %else1328
  %self1351 = load ptr, ptr %self, align 8, !dbg !118
  %v.i641352 = ptrtoint ptr %self1351 to i64, !dbg !118
  %s.ptr1353 = inttoptr i64 %v.i641352 to ptr, !dbg !118
  %field1354 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1353, i32 0, i32 4, !dbg !118
  %ch1355 = load i64, ptr %field1354, align 8, !dbg !118
  %a.i321356 = trunc i64 %ch1355 to i32, !dbg !118
  %call1357 = call i1 @is_ident_start(i32 %a.i321356), !dbg !118
  %p.nat1358 = zext i1 %call1357 to i64, !dbg !118
  %cond1359 = trunc i64 %p.nat1358 to i1, !dbg !118
  br i1 %cond1359, label %then1360, label %else1361, !dbg !118

merge1345:                                        ; preds = %merge1362, %then1343
  %ifval1425 = phi i64 [ %call1350, %then1343 ], [ %ifval1424, %merge1362 ], !dbg !61
  br label %merge1329, !dbg !61

then1360:                                         ; preds = %else1344
  %self1363 = load ptr, ptr %self, align 8, !dbg !119
  %v.i641364 = ptrtoint ptr %self1363 to i64, !dbg !119
  %a.ptr1365 = inttoptr i64 %v.i641364 to ptr, !dbg !119
  %a.ptr1366 = inttoptr i64 %call to ptr, !dbg !119
  %call1367 = call i64 @Lexer.scan_ident(ptr %a.ptr1365, ptr %a.ptr1366), !dbg !119
  store i64 %call1367, ptr %tok, align 8, !dbg !119
  %tok1368 = load i64, ptr %tok, align 8, !dbg !120
  %call1369 = call i64 @Token.__field_get_lexeme(i64 %tok1368), !dbg !120
  %lex = alloca i64, align 8, !dbg !120
  store i64 %call1369, ptr %lex, align 8, !dbg !120
    #dbg_declare(ptr %lex, !49, !DIExpression(), !121)
  %call1370 = call i64 @strlen(i64 %call1369), !dbg !120
  %eq1371 = icmp eq i64 %call1370, 1, !dbg !120
  %eq.i641372 = zext i1 %eq1371 to i64, !dbg !120
  %and.l = trunc i64 %eq.i641372 to i1, !dbg !120
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !120

else1361:                                         ; preds = %else1344
  %self1398 = load ptr, ptr %self, align 8, !dbg !61
  %v.i641399 = ptrtoint ptr %self1398 to i64, !dbg !61
  %etag1400 = call i64 @TokenKind.Illegal(), !dbg !61
  %self1401 = load ptr, ptr %self, align 8, !dbg !61
  %v.i641402 = ptrtoint ptr %self1401 to i64, !dbg !61
  %s.ptr1403 = inttoptr i64 %v.i641402 to ptr, !dbg !61
  %field1404 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1403, i32 0, i32 0, !dbg !61
  %source = load i64, ptr %field1404, align 8, !dbg !61
  %self1405 = load ptr, ptr %self, align 8, !dbg !61
  %v.i641406 = ptrtoint ptr %self1405 to i64, !dbg !61
  %s.ptr1407 = inttoptr i64 %v.i641406 to ptr, !dbg !61
  %field1408 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1407, i32 0, i32 2, !dbg !61
  %pos1409 = load i64, ptr %field1408, align 8, !dbg !61
  %self1410 = load ptr, ptr %self, align 8, !dbg !61
  %v.i641411 = ptrtoint ptr %self1410 to i64, !dbg !61
  %s.ptr1412 = inttoptr i64 %v.i641411 to ptr, !dbg !61
  %field1413 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1412, i32 0, i32 2, !dbg !61
  %pos1414 = load i64, ptr %field1413, align 8, !dbg !61
  %add = add i64 %pos1414, 1, !dbg !61
  %call1415 = call ptr @slice(i64 %source, i64 %pos1409, i64 %add), !dbg !61
  %r.nat = ptrtoint ptr %call1415 to i64, !dbg !61
  %a.ptr1416 = inttoptr i64 %v.i641399 to ptr, !dbg !61
  %a.ptr1417 = inttoptr i64 %etag1400 to ptr, !dbg !61
  %a.ptr1418 = inttoptr i64 %r.nat to ptr, !dbg !61
  %a.ptr1419 = inttoptr i64 %call to ptr, !dbg !61
  %call1420 = call i64 @Lexer.make_token(ptr %a.ptr1416, ptr %a.ptr1417, ptr %a.ptr1418, ptr %a.ptr1419), !dbg !61
  store i64 %call1420, ptr %tok, align 8, !dbg !61
  %self1421 = load ptr, ptr %self, align 8, !dbg !61
  %v.i641422 = ptrtoint ptr %self1421 to i64, !dbg !61
  %a.ptr1423 = inttoptr i64 %v.i641422 to ptr, !dbg !61
  call void @Lexer.advance(ptr %a.ptr1423), !dbg !61
  br label %merge1362, !dbg !61

merge1362:                                        ; preds = %else1361, %merge1391
  %ifval1424 = phi i64 [ %ifval1397, %merge1391 ], [ 0, %else1361 ], !dbg !61
  br label %merge1345, !dbg !61

and.rhs:                                          ; preds = %then1360
  %call1373 = call i64 @byte_at(i64 %call1369, i64 0), !dbg !120
  %eq1374 = icmp eq i64 %call1373, 114, !dbg !120
  %eq.i641375 = zext i1 %eq1374 to i64, !dbg !120
  %and.r = trunc i64 %eq.i641375 to i1, !dbg !120
  br label %and.merge, !dbg !120

and.merge:                                        ; preds = %and.rhs, %then1360
  %and = phi i64 [ 0, %then1360 ], [ %eq.i641375, %and.rhs ], !dbg !120
  %and.l1376 = trunc i64 %and to i1, !dbg !120
  br i1 %and.l1376, label %and.rhs1377, label %and.merge1378, !dbg !120

and.rhs1377:                                      ; preds = %and.merge
  %self1379 = load ptr, ptr %self, align 8, !dbg !120
  %v.i641380 = ptrtoint ptr %self1379 to i64, !dbg !120
  %s.ptr1381 = inttoptr i64 %v.i641380 to ptr, !dbg !120
  %field1382 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1381, i32 0, i32 4, !dbg !120
  %ch1383 = load i64, ptr %field1382, align 8, !dbg !120
  %eq1384 = icmp eq i64 %ch1383, 34, !dbg !120
  %eq.i641385 = zext i1 %eq1384 to i64, !dbg !120
  %and.r1386 = trunc i64 %eq.i641385 to i1, !dbg !120
  br label %and.merge1378, !dbg !120

and.merge1378:                                    ; preds = %and.rhs1377, %and.merge
  %and1387 = phi i64 [ 0, %and.merge ], [ %eq.i641385, %and.rhs1377 ], !dbg !120
  %cond1388 = trunc i64 %and1387 to i1, !dbg !120
  br i1 %cond1388, label %then1389, label %else1390, !dbg !120

then1389:                                         ; preds = %and.merge1378
  %self1392 = load ptr, ptr %self, align 8, !dbg !122
  %v.i641393 = ptrtoint ptr %self1392 to i64, !dbg !122
  %a.ptr1394 = inttoptr i64 %v.i641393 to ptr, !dbg !122
  %a.ptr1395 = inttoptr i64 %call to ptr, !dbg !122
  %call1396 = call i64 @Lexer.scan_raw_string(ptr %a.ptr1394, ptr %a.ptr1395), !dbg !122
  store i64 %call1396, ptr %tok, align 8, !dbg !122
  br label %merge1391, !dbg !122

else1390:                                         ; preds = %and.merge1378
  br label %merge1391, !dbg !122

merge1391:                                        ; preds = %else1390, %then1389
  %ifval1397 = phi i64 [ %call1396, %then1389 ], [ 0, %else1390 ], !dbg !122
  br label %merge1362, !dbg !122
}

declare i64 @List.push(i64, i64)

declare i64 @Token.__field_get_kind(i64)

declare i64 @TokenKind.EOF()

define void @Lexer.skip_whitespace_and_comments(ptr %0) !dbg !123 {
entry:
  %self = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %self, align 8, !dbg !126
  br label %while.cond, !dbg !128

while.cond:                                       ; preds = %post.break, %while.end93, %while.end40, %entry
  br i1 true, label %while.body, label %while.end, !dbg !128

while.body:                                       ; preds = %while.cond
  br label %while.cond1, !dbg !129

while.end:                                        ; preds = %merge84, %while.cond
  ret void, !dbg !130

while.cond1:                                      ; preds = %while.body2, %while.body
  %self4 = load ptr, ptr %self, align 8, !dbg !129
  %v.i64 = ptrtoint ptr %self4 to i64, !dbg !129
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !129
  %ch = load i64, ptr %field, align 8, !dbg !129
  %eq = icmp eq i64 %ch, 32, !dbg !129
  %eq.i64 = zext i1 %eq to i64, !dbg !129
  %or.l = trunc i64 %eq.i64 to i1, !dbg !129
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !129

while.body2:                                      ; preds = %or.merge14
  %self23 = load ptr, ptr %self, align 8, !dbg !129
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !129
  %a.ptr = inttoptr i64 %v.i6424 to ptr, !dbg !129
  call void @Lexer.advance(ptr %a.ptr), !dbg !129
  br label %while.cond1, !dbg !129

while.end3:                                       ; preds = %or.merge14
  %self25 = load ptr, ptr %self, align 8, !dbg !129
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !129
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !129
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !129
  %ch29 = load i64, ptr %field28, align 8, !dbg !129
  %eq30 = icmp eq i64 %ch29, 47, !dbg !129
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !129
  %and.l = trunc i64 %eq.i6431 to i1, !dbg !129
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !129

or.rhs:                                           ; preds = %while.cond1
  %self5 = load ptr, ptr %self, align 8, !dbg !129
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !129
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !129
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !129
  %ch9 = load i64, ptr %field8, align 8, !dbg !129
  %eq10 = icmp eq i64 %ch9, 9, !dbg !129
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !129
  br label %or.merge, !dbg !129

or.merge:                                         ; preds = %or.rhs, %while.cond1
  %or = phi i64 [ 1, %while.cond1 ], [ %eq.i6411, %or.rhs ], !dbg !129
  %or.l12 = trunc i64 %or to i1, !dbg !129
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !129

or.rhs13:                                         ; preds = %or.merge
  %self15 = load ptr, ptr %self, align 8, !dbg !129
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !129
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !129
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !129
  %ch19 = load i64, ptr %field18, align 8, !dbg !129
  %eq20 = icmp eq i64 %ch19, 13, !dbg !129
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !129
  br label %or.merge14, !dbg !129

or.merge14:                                       ; preds = %or.rhs13, %or.merge
  %or22 = phi i64 [ 1, %or.merge ], [ %eq.i6421, %or.rhs13 ], !dbg !129
  %cond = trunc i64 %or22 to i1, !dbg !129
  br i1 %cond, label %while.body2, label %while.end3, !dbg !129

and.rhs:                                          ; preds = %while.end3
  %self32 = load ptr, ptr %self, align 8, !dbg !129
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !129
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !129
  %call = call i32 @Lexer.peek(ptr %a.ptr34), !dbg !129
  %p.nat = sext i32 %call to i64, !dbg !129
  %eq35 = icmp eq i64 %p.nat, 47, !dbg !129
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !129
  %and.r = trunc i64 %eq.i6436 to i1, !dbg !129
  br label %and.merge, !dbg !129

and.merge:                                        ; preds = %and.rhs, %while.end3
  %and = phi i64 [ 0, %while.end3 ], [ %eq.i6436, %and.rhs ], !dbg !129
  %cond37 = trunc i64 %and to i1, !dbg !129
  br i1 %cond37, label %then, label %else, !dbg !129

then:                                             ; preds = %and.merge
  br label %while.cond38, !dbg !131

else:                                             ; preds = %and.merge
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !132
  %self62 = load ptr, ptr %self, align 8, !dbg !132
  %v.i6463 = ptrtoint ptr %self62 to i64, !dbg !132
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !132
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 4, !dbg !132
  %ch66 = load i64, ptr %field65, align 8, !dbg !132
  %eq67 = icmp eq i64 %ch66, 47, !dbg !132
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !132
  %and.l69 = trunc i64 %eq.i6468 to i1, !dbg !132
  br i1 %and.l69, label %and.rhs70, label %and.merge71, !dbg !132

while.cond38:                                     ; preds = %while.body39, %then
  %self41 = load ptr, ptr %self, align 8, !dbg !131
  %v.i6442 = ptrtoint ptr %self41 to i64, !dbg !131
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !131
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !131
  %ch45 = load i64, ptr %field44, align 8, !dbg !131
  %ne = icmp ne i64 %ch45, 10, !dbg !131
  %ne.i64 = zext i1 %ne to i64, !dbg !131
  %and.l46 = trunc i64 %ne.i64 to i1, !dbg !131
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !131

while.body39:                                     ; preds = %and.merge48
  %self59 = load ptr, ptr %self, align 8, !dbg !131
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !131
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !131
  call void @Lexer.advance(ptr %a.ptr61), !dbg !131
  br label %while.cond38, !dbg !131

while.end40:                                      ; preds = %and.merge48
  br label %while.cond, !dbg !132

and.rhs47:                                        ; preds = %while.cond38
  %self49 = load ptr, ptr %self, align 8, !dbg !131
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !131
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !131
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 4, !dbg !131
  %ch53 = load i64, ptr %field52, align 8, !dbg !131
  %ne54 = icmp ne i64 %ch53, -1, !dbg !131
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !131
  %and.r56 = trunc i64 %ne.i6455 to i1, !dbg !131
  br label %and.merge48, !dbg !131

and.merge48:                                      ; preds = %and.rhs47, %while.cond38
  %and57 = phi i64 [ 0, %while.cond38 ], [ %ne.i6455, %and.rhs47 ], !dbg !131
  %cond58 = trunc i64 %and57 to i1, !dbg !131
  br i1 %cond58, label %while.body39, label %while.end40, !dbg !131

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !132

and.rhs70:                                        ; preds = %merge
  %self72 = load ptr, ptr %self, align 8, !dbg !132
  %v.i6473 = ptrtoint ptr %self72 to i64, !dbg !132
  %a.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !132
  %call75 = call i32 @Lexer.peek(ptr %a.ptr74), !dbg !132
  %p.nat76 = sext i32 %call75 to i64, !dbg !132
  %eq77 = icmp eq i64 %p.nat76, 42, !dbg !132
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !132
  %and.r79 = trunc i64 %eq.i6478 to i1, !dbg !132
  br label %and.merge71, !dbg !132

and.merge71:                                      ; preds = %and.rhs70, %merge
  %and80 = phi i64 [ 0, %merge ], [ %eq.i6478, %and.rhs70 ], !dbg !132
  %cond81 = trunc i64 %and80 to i1, !dbg !132
  br i1 %cond81, label %then82, label %else83, !dbg !132

then82:                                           ; preds = %and.merge71
  %self85 = load ptr, ptr %self, align 8, !dbg !132
  %v.i6486 = ptrtoint ptr %self85 to i64, !dbg !132
  %a.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !132
  call void @Lexer.advance(ptr %a.ptr87), !dbg !132
  %self88 = load ptr, ptr %self, align 8, !dbg !132
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !132
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !132
  call void @Lexer.advance(ptr %a.ptr90), !dbg !132
  %depth = alloca i64, align 8, !dbg !133
  store i64 1, ptr %depth, align 8, !dbg !133
    #dbg_declare(ptr %depth, !125, !DIExpression(), !134)
  br label %while.cond91, !dbg !135

else83:                                           ; preds = %and.merge71
  br label %merge84, !dbg !136

merge84:                                          ; preds = %else83, %post.cont187
  %ifval188 = phi i64 [ 0, %post.cont187 ], [ 0, %else83 ], !dbg !136
  br label %while.end, !dbg !130

while.cond91:                                     ; preds = %merge130, %then82
  %depth94 = load i64, ptr %depth, align 8, !dbg !135
  %gt = icmp sgt i64 %depth94, 0, !dbg !135
  %gt.i64 = zext i1 %gt to i64, !dbg !135
  %and.l95 = trunc i64 %gt.i64 to i1, !dbg !135
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !135

while.body92:                                     ; preds = %and.merge97
  %self108 = load ptr, ptr %self, align 8, !dbg !135
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !135
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !135
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 4, !dbg !135
  %ch112 = load i64, ptr %field111, align 8, !dbg !135
  %eq113 = icmp eq i64 %ch112, 47, !dbg !135
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !135
  %and.l115 = trunc i64 %eq.i64114 to i1, !dbg !135
  br i1 %and.l115, label %and.rhs116, label %and.merge117, !dbg !135

while.end93:                                      ; preds = %and.merge97
  br label %while.cond, !dbg !136

and.rhs96:                                        ; preds = %while.cond91
  %self98 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6499 = ptrtoint ptr %self98 to i64, !dbg !135
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !135
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 4, !dbg !135
  %ch102 = load i64, ptr %field101, align 8, !dbg !135
  %ne103 = icmp ne i64 %ch102, -1, !dbg !135
  %ne.i64104 = zext i1 %ne103 to i64, !dbg !135
  %and.r105 = trunc i64 %ne.i64104 to i1, !dbg !135
  br label %and.merge97, !dbg !135

and.merge97:                                      ; preds = %and.rhs96, %while.cond91
  %and106 = phi i64 [ 0, %while.cond91 ], [ %ne.i64104, %and.rhs96 ], !dbg !135
  %cond107 = trunc i64 %and106 to i1, !dbg !135
  br i1 %cond107, label %while.body92, label %while.end93, !dbg !135

and.rhs116:                                       ; preds = %while.body92
  %self118 = load ptr, ptr %self, align 8, !dbg !135
  %v.i64119 = ptrtoint ptr %self118 to i64, !dbg !135
  %a.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !135
  %call121 = call i32 @Lexer.peek(ptr %a.ptr120), !dbg !135
  %p.nat122 = sext i32 %call121 to i64, !dbg !135
  %eq123 = icmp eq i64 %p.nat122, 42, !dbg !135
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !135
  %and.r125 = trunc i64 %eq.i64124 to i1, !dbg !135
  br label %and.merge117, !dbg !135

and.merge117:                                     ; preds = %and.rhs116, %while.body92
  %and126 = phi i64 [ 0, %while.body92 ], [ %eq.i64124, %and.rhs116 ], !dbg !135
  %cond127 = trunc i64 %and126 to i1, !dbg !135
  br i1 %cond127, label %then128, label %else129, !dbg !135

then128:                                          ; preds = %and.merge117
  %self131 = load ptr, ptr %self, align 8, !dbg !135
  %v.i64132 = ptrtoint ptr %self131 to i64, !dbg !135
  %a.ptr133 = inttoptr i64 %v.i64132 to ptr, !dbg !135
  call void @Lexer.advance(ptr %a.ptr133), !dbg !135
  %self134 = load ptr, ptr %self, align 8, !dbg !135
  %v.i64135 = ptrtoint ptr %self134 to i64, !dbg !135
  %a.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !135
  call void @Lexer.advance(ptr %a.ptr136), !dbg !135
  %cur = load i64, ptr %depth, align 8, !dbg !137
  %addaug = add i64 %cur, 1, !dbg !137
  store i64 %addaug, ptr %depth, align 8, !dbg !137
  br label %merge130, !dbg !137

else129:                                          ; preds = %and.merge117
  %self137 = load ptr, ptr %self, align 8, !dbg !137
  %v.i64138 = ptrtoint ptr %self137 to i64, !dbg !137
  %s.ptr139 = inttoptr i64 %v.i64138 to ptr, !dbg !137
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 4, !dbg !137
  %ch141 = load i64, ptr %field140, align 8, !dbg !137
  %eq142 = icmp eq i64 %ch141, 42, !dbg !137
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !137
  %and.l144 = trunc i64 %eq.i64143 to i1, !dbg !137
  br i1 %and.l144, label %and.rhs145, label %and.merge146, !dbg !137

merge130:                                         ; preds = %merge159, %then128
  %ifval186 = phi i64 [ 1, %then128 ], [ %ifval185, %merge159 ], !dbg !138
  br label %while.cond91, !dbg !138

and.rhs145:                                       ; preds = %else129
  %self147 = load ptr, ptr %self, align 8, !dbg !137
  %v.i64148 = ptrtoint ptr %self147 to i64, !dbg !137
  %a.ptr149 = inttoptr i64 %v.i64148 to ptr, !dbg !137
  %call150 = call i32 @Lexer.peek(ptr %a.ptr149), !dbg !137
  %p.nat151 = sext i32 %call150 to i64, !dbg !137
  %eq152 = icmp eq i64 %p.nat151, 47, !dbg !137
  %eq.i64153 = zext i1 %eq152 to i64, !dbg !137
  %and.r154 = trunc i64 %eq.i64153 to i1, !dbg !137
  br label %and.merge146, !dbg !137

and.merge146:                                     ; preds = %and.rhs145, %else129
  %and155 = phi i64 [ 0, %else129 ], [ %eq.i64153, %and.rhs145 ], !dbg !137
  %cond156 = trunc i64 %and155 to i1, !dbg !137
  br i1 %cond156, label %then157, label %else158, !dbg !137

then157:                                          ; preds = %and.merge146
  %self160 = load ptr, ptr %self, align 8, !dbg !137
  %v.i64161 = ptrtoint ptr %self160 to i64, !dbg !137
  %a.ptr162 = inttoptr i64 %v.i64161 to ptr, !dbg !137
  call void @Lexer.advance(ptr %a.ptr162), !dbg !137
  %self163 = load ptr, ptr %self, align 8, !dbg !137
  %v.i64164 = ptrtoint ptr %self163 to i64, !dbg !137
  %a.ptr165 = inttoptr i64 %v.i64164 to ptr, !dbg !137
  call void @Lexer.advance(ptr %a.ptr165), !dbg !137
  %cur166 = load i64, ptr %depth, align 8, !dbg !138
  %subaug = sub i64 %cur166, 1, !dbg !138
  store i64 %subaug, ptr %depth, align 8, !dbg !138
  br label %merge159, !dbg !138

else158:                                          ; preds = %and.merge146
  %self167 = load ptr, ptr %self, align 8, !dbg !138
  %v.i64168 = ptrtoint ptr %self167 to i64, !dbg !138
  %s.ptr169 = inttoptr i64 %v.i64168 to ptr, !dbg !138
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 4, !dbg !138
  %ch171 = load i64, ptr %field170, align 8, !dbg !138
  %eq172 = icmp eq i64 %ch171, 10, !dbg !138
  %eq.i64173 = zext i1 %eq172 to i64, !dbg !138
  %cond174 = trunc i64 %eq.i64173 to i1, !dbg !138
  br i1 %cond174, label %then175, label %else176, !dbg !138

merge159:                                         ; preds = %merge177, %then157
  %ifval185 = phi i64 [ 1, %then157 ], [ %ifval184, %merge177 ], !dbg !138
  br label %merge130, !dbg !138

then175:                                          ; preds = %else158
  %self178 = load ptr, ptr %self, align 8, !dbg !138
  %v.i64179 = ptrtoint ptr %self178 to i64, !dbg !138
  %a.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !138
  call void @Lexer.consume_newline(ptr %a.ptr180), !dbg !138
  br label %merge177, !dbg !138

else176:                                          ; preds = %else158
  %self181 = load ptr, ptr %self, align 8, !dbg !138
  %v.i64182 = ptrtoint ptr %self181 to i64, !dbg !138
  %a.ptr183 = inttoptr i64 %v.i64182 to ptr, !dbg !138
  call void @Lexer.advance(ptr %a.ptr183), !dbg !138
  br label %merge177, !dbg !138

merge177:                                         ; preds = %else176, %then175
  %ifval184 = phi i64 [ 0, %then175 ], [ 0, %else176 ], !dbg !138
  br label %merge159, !dbg !138

post.cont187:                                     ; No predecessors!
  br label %merge84, !dbg !136

post.break:                                       ; No predecessors!
  br label %while.cond, !dbg !130
}

define void @Lexer.consume_newline(ptr %0) !dbg !127 {
entry:
  %self = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %self, align 8, !dbg !63
  %self1 = load ptr, ptr %self, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !63
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  call void @Lexer.advance(ptr %a.ptr), !dbg !63
  %self2 = load ptr, ptr %self, align 8, !dbg !139
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !139
  %fcur = load i64, ptr %field, align 8, !dbg !139
  %addaug = add i64 %fcur, 1, !dbg !139
  store i64 %addaug, ptr %field, align 8, !dbg !139
  %self4 = load ptr, ptr %self, align 8, !dbg !126
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !126
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !126
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 6, !dbg !126
  store i64 1, ptr %field7, align 8, !dbg !126
  ret void, !dbg !126
}

declare i64 @TokenKind.Newline()

declare i64 @TokenKind.Illegal()

declare i64 @TokenKind.LParen()

declare i64 @TokenKind.RParen()

declare i64 @TokenKind.LBrace()

declare i64 @TokenKind.RBrace()

declare i64 @TokenKind.LBracket()

declare i64 @TokenKind.RBracket()

declare i64 @TokenKind.Comma()

declare i64 @TokenKind.Colon()

declare i64 @TokenKind.Semicolon()

declare i64 @TokenKind.Tilde()

declare i64 @TokenKind.DotDotEq()

declare i64 @TokenKind.DotDotDot()

declare i64 @TokenKind.DotDot()

declare i64 @TokenKind.Dot()

declare i64 @TokenKind.Eq()

declare i64 @TokenKind.FatArrow()

declare i64 @TokenKind.Assign()

declare i64 @TokenKind.NotEq()

declare i64 @TokenKind.LtEq()

declare i64 @TokenKind.ShlEq()

declare i64 @TokenKind.Shl()

declare i64 @TokenKind.Lt()

declare i64 @TokenKind.GtEq()

declare i64 @TokenKind.ShrEq()

declare i64 @TokenKind.Shr()

declare i64 @TokenKind.Gt()

declare i64 @TokenKind.PlusEq()

declare i64 @TokenKind.PlusPercent()

declare i64 @TokenKind.PlusPipe()

declare i64 @TokenKind.Plus()

declare i64 @TokenKind.Arrow()

declare i64 @TokenKind.MinusEq()

declare i64 @TokenKind.MinusPercent()

declare i64 @TokenKind.MinusPipe()

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.StarEq()

declare i64 @TokenKind.StarPercent()

declare i64 @TokenKind.StarPipe()

declare i64 @TokenKind.Star()

declare i64 @TokenKind.SlashEq()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.PercentEq()

declare i64 @TokenKind.Percent()

declare i64 @TokenKind.AmpEq()

declare i64 @TokenKind.Amp()

declare i64 @TokenKind.PipeEq()

declare i64 @TokenKind.Pipe()

declare i64 @TokenKind.CaretEq()

declare i64 @TokenKind.Caret()

declare i64 @TokenKind.Question2()

declare i64 @TokenKind.At()

define i64 @Lexer.scan_char_literal(ptr %0, i64 %1) !dbg !140 {
entry:
  %self = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %self, align 8, !dbg !144
  %start_pos = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %start_pos, align 8, !dbg !144
  %self1 = load ptr, ptr %self, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !144
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  call void @Lexer.advance(ptr %a.ptr), !dbg !144
  %val = alloca i64, align 8, !dbg !150
  store i64 0, ptr %val, align 8, !dbg !150
    #dbg_declare(ptr %val, !142, !DIExpression(), !151)
  %self2 = load ptr, ptr %self, align 8, !dbg !150
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !150
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !150
  %ch = load i64, ptr %field, align 8, !dbg !150
  %eq = icmp eq i64 %ch, 92, !dbg !150
  %eq.i64 = zext i1 %eq to i64, !dbg !150
  %cond = trunc i64 %eq.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  %self4 = load ptr, ptr %self, align 8, !dbg !150
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !150
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !150
  call void @Lexer.advance(ptr %a.ptr6), !dbg !150
  %self7 = load ptr, ptr %self, align 8, !dbg !150
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !150
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !150
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !150
  %ch11 = load i64, ptr %field10, align 8, !dbg !150
  %eq12 = icmp eq i64 %ch11, -1, !dbg !150
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !150
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !150
  br i1 %cond14, label %then15, label %else16, !dbg !150

else:                                             ; preds = %entry
  %self108 = load ptr, ptr %self, align 8, !dbg !152
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !152
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !152
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 4, !dbg !152
  %ch112 = load i64, ptr %field111, align 8, !dbg !152
  %ne113 = icmp ne i64 %ch112, -1, !dbg !152
  %ne.i64114 = zext i1 %ne113 to i64, !dbg !152
  %and.l = trunc i64 %ne.i64114 to i1, !dbg !152
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !152

merge:                                            ; preds = %merge125, %merge103
  %ifval135 = phi i64 [ %ifval107, %merge103 ], [ %ifval134, %merge125 ], !dbg !153
  %self136 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64137 = ptrtoint ptr %self136 to i64, !dbg !153
  %s.ptr138 = inttoptr i64 %v.i64137 to ptr, !dbg !153
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 4, !dbg !153
  %ch140 = load i64, ptr %field139, align 8, !dbg !153
  %eq141 = icmp eq i64 %ch140, 39, !dbg !153
  %eq.i64142 = zext i1 %eq141 to i64, !dbg !153
  %cond143 = trunc i64 %eq.i64142 to i1, !dbg !153
  br i1 %cond143, label %then144, label %else145, !dbg !153

then15:                                           ; preds = %then
  store i64 0, ptr %val, align 8, !dbg !154
  br label %merge17, !dbg !154

else16:                                           ; preds = %then
  %self18 = load ptr, ptr %self, align 8, !dbg !154
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !154
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !154
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !154
  %ch22 = load i64, ptr %field21, align 8, !dbg !154
  %eq23 = icmp eq i64 %ch22, 110, !dbg !154
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !154
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !154
  br i1 %cond25, label %then26, label %else27, !dbg !154

merge17:                                          ; preds = %merge28, %then15
  %ifval94 = phi i64 [ 0, %then15 ], [ %ifval93, %merge28 ], !dbg !152
  %self95 = load ptr, ptr %self, align 8, !dbg !152
  %v.i6496 = ptrtoint ptr %self95 to i64, !dbg !152
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !152
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 4, !dbg !152
  %ch99 = load i64, ptr %field98, align 8, !dbg !152
  %ne = icmp ne i64 %ch99, -1, !dbg !152
  %ne.i64 = zext i1 %ne to i64, !dbg !152
  %cond100 = trunc i64 %ne.i64 to i1, !dbg !152
  br i1 %cond100, label %then101, label %else102, !dbg !152

then26:                                           ; preds = %else16
  store i64 10, ptr %val, align 8, !dbg !155
  br label %merge28, !dbg !155

else27:                                           ; preds = %else16
  %self29 = load ptr, ptr %self, align 8, !dbg !155
  %v.i6430 = ptrtoint ptr %self29 to i64, !dbg !155
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !155
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !155
  %ch33 = load i64, ptr %field32, align 8, !dbg !155
  %eq34 = icmp eq i64 %ch33, 116, !dbg !155
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !155
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !155
  br i1 %cond36, label %then37, label %else38, !dbg !155

merge28:                                          ; preds = %merge39, %then26
  %ifval93 = phi i64 [ 10, %then26 ], [ %ifval92, %merge39 ], !dbg !152
  br label %merge17, !dbg !152

then37:                                           ; preds = %else27
  store i64 9, ptr %val, align 8, !dbg !156
  br label %merge39, !dbg !156

else38:                                           ; preds = %else27
  %self40 = load ptr, ptr %self, align 8, !dbg !156
  %v.i6441 = ptrtoint ptr %self40 to i64, !dbg !156
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !156
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 4, !dbg !156
  %ch44 = load i64, ptr %field43, align 8, !dbg !156
  %eq45 = icmp eq i64 %ch44, 114, !dbg !156
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !156
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !156
  br i1 %cond47, label %then48, label %else49, !dbg !156

merge39:                                          ; preds = %merge50, %then37
  %ifval92 = phi i64 [ 9, %then37 ], [ %ifval91, %merge50 ], !dbg !152
  br label %merge28, !dbg !152

then48:                                           ; preds = %else38
  store i64 13, ptr %val, align 8, !dbg !157
  br label %merge50, !dbg !157

else49:                                           ; preds = %else38
  %self51 = load ptr, ptr %self, align 8, !dbg !157
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !157
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !157
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 4, !dbg !157
  %ch55 = load i64, ptr %field54, align 8, !dbg !157
  %eq56 = icmp eq i64 %ch55, 48, !dbg !157
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !157
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !157
  br i1 %cond58, label %then59, label %else60, !dbg !157

merge50:                                          ; preds = %merge61, %then48
  %ifval91 = phi i64 [ 13, %then48 ], [ %ifval90, %merge61 ], !dbg !152
  br label %merge39, !dbg !152

then59:                                           ; preds = %else49
  store i64 0, ptr %val, align 8, !dbg !158
  br label %merge61, !dbg !158

else60:                                           ; preds = %else49
  %self62 = load ptr, ptr %self, align 8, !dbg !158
  %v.i6463 = ptrtoint ptr %self62 to i64, !dbg !158
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !158
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 4, !dbg !158
  %ch66 = load i64, ptr %field65, align 8, !dbg !158
  %eq67 = icmp eq i64 %ch66, 92, !dbg !158
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !158
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !158
  br i1 %cond69, label %then70, label %else71, !dbg !158

merge61:                                          ; preds = %merge72, %then59
  %ifval90 = phi i64 [ 0, %then59 ], [ %ifval89, %merge72 ], !dbg !152
  br label %merge50, !dbg !152

then70:                                           ; preds = %else60
  store i64 92, ptr %val, align 8, !dbg !159
  br label %merge72, !dbg !159

else71:                                           ; preds = %else60
  %self73 = load ptr, ptr %self, align 8, !dbg !159
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !159
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !159
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 4, !dbg !159
  %ch77 = load i64, ptr %field76, align 8, !dbg !159
  %eq78 = icmp eq i64 %ch77, 39, !dbg !159
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !159
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !159
  br i1 %cond80, label %then81, label %else82, !dbg !159

merge72:                                          ; preds = %merge83, %then70
  %ifval89 = phi i64 [ 92, %then70 ], [ %ifval, %merge83 ], !dbg !152
  br label %merge61, !dbg !152

then81:                                           ; preds = %else71
  store i64 39, ptr %val, align 8, !dbg !160
  br label %merge83, !dbg !160

else82:                                           ; preds = %else71
  %self84 = load ptr, ptr %self, align 8, !dbg !152
  %v.i6485 = ptrtoint ptr %self84 to i64, !dbg !152
  %s.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !152
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 4, !dbg !152
  %ch88 = load i64, ptr %field87, align 8, !dbg !152
  store i64 %ch88, ptr %val, align 8, !dbg !152
  br label %merge83, !dbg !152

merge83:                                          ; preds = %else82, %then81
  %ifval = phi i64 [ 39, %then81 ], [ %ch88, %else82 ], !dbg !152
  br label %merge72, !dbg !152

then101:                                          ; preds = %merge17
  %self104 = load ptr, ptr %self, align 8, !dbg !152
  %v.i64105 = ptrtoint ptr %self104 to i64, !dbg !152
  %a.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !152
  call void @Lexer.advance(ptr %a.ptr106), !dbg !152
  br label %merge103, !dbg !152

else102:                                          ; preds = %merge17
  br label %merge103, !dbg !152

merge103:                                         ; preds = %else102, %then101
  %ifval107 = phi i64 [ 0, %then101 ], [ 0, %else102 ], !dbg !152
  br label %merge, !dbg !152

and.rhs:                                          ; preds = %else
  %self115 = load ptr, ptr %self, align 8, !dbg !152
  %v.i64116 = ptrtoint ptr %self115 to i64, !dbg !152
  %s.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !152
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 4, !dbg !152
  %ch119 = load i64, ptr %field118, align 8, !dbg !152
  %ne120 = icmp ne i64 %ch119, 39, !dbg !152
  %ne.i64121 = zext i1 %ne120 to i64, !dbg !152
  %and.r = trunc i64 %ne.i64121 to i1, !dbg !152
  br label %and.merge, !dbg !152

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %ne.i64121, %and.rhs ], !dbg !152
  %cond122 = trunc i64 %and to i1, !dbg !152
  br i1 %cond122, label %then123, label %else124, !dbg !152

then123:                                          ; preds = %and.merge
  %self126 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64127 = ptrtoint ptr %self126 to i64, !dbg !153
  %s.ptr128 = inttoptr i64 %v.i64127 to ptr, !dbg !153
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 4, !dbg !153
  %ch130 = load i64, ptr %field129, align 8, !dbg !153
  store i64 %ch130, ptr %val, align 8, !dbg !153
  %self131 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64132 = ptrtoint ptr %self131 to i64, !dbg !153
  %a.ptr133 = inttoptr i64 %v.i64132 to ptr, !dbg !153
  call void @Lexer.advance(ptr %a.ptr133), !dbg !153
  br label %merge125, !dbg !153

else124:                                          ; preds = %and.merge
  br label %merge125, !dbg !153

merge125:                                         ; preds = %else124, %then123
  %ifval134 = phi i64 [ 0, %then123 ], [ 0, %else124 ], !dbg !153
  br label %merge, !dbg !153

then144:                                          ; preds = %merge
  %self147 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64148 = ptrtoint ptr %self147 to i64, !dbg !153
  %a.ptr149 = inttoptr i64 %v.i64148 to ptr, !dbg !153
  call void @Lexer.advance(ptr %a.ptr149), !dbg !153
  br label %merge146, !dbg !153

else145:                                          ; preds = %merge
  br label %merge146, !dbg !153

merge146:                                         ; preds = %else145, %then144
  %ifval150 = phi i64 [ 0, %then144 ], [ 0, %else145 ], !dbg !153
  %val151 = load i64, ptr %val, align 8, !dbg !161
  %istr = call ptr @__vela_i64_to_string(i64 %val151), !dbg !161
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !161
  %val_str = alloca i64, align 8, !dbg !161
  store i64 %istr.i64, ptr %val_str, align 8, !dbg !161
    #dbg_declare(ptr %val_str, !143, !DIExpression(), !162)
  %self152 = load ptr, ptr %self, align 8, !dbg !163
  %v.i64153 = ptrtoint ptr %self152 to i64, !dbg !163
  %etag = call i64 @TokenKind.IntLit(), !dbg !163
  %start_pos154 = load i64, ptr %start_pos, align 8, !dbg !163
  %a.ptr155 = inttoptr i64 %v.i64153 to ptr, !dbg !163
  %a.ptr156 = inttoptr i64 %etag to ptr, !dbg !163
  %a.ptr157 = inttoptr i64 %istr.i64 to ptr, !dbg !163
  %a.ptr158 = inttoptr i64 %start_pos154 to ptr, !dbg !163
  %call = call i64 @Lexer.make_token(ptr %a.ptr155, ptr %a.ptr156, ptr %a.ptr157, ptr %a.ptr158), !dbg !163
  ret i64 %call, !dbg !163
}

define i64 @Lexer.scan_string(ptr %0, i64 %1) !dbg !164 {
entry:
  %self = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %self, align 8, !dbg !168
  %start_pos = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %start_pos, align 8, !dbg !168
  %self1 = load ptr, ptr %self, align 8, !dbg !168
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !168
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !168
  call void @Lexer.advance(ptr %a.ptr), !dbg !168
  %self2 = load ptr, ptr %self, align 8, !dbg !174
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !174
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !174
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !174
  %pos = load i64, ptr %field, align 8, !dbg !174
  %start = alloca i64, align 8, !dbg !174
  store i64 %pos, ptr %start, align 8, !dbg !174
    #dbg_declare(ptr %start, !166, !DIExpression(), !175)
  br label %while.cond, !dbg !176

while.cond:                                       ; preds = %merge, %entry
  %self4 = load ptr, ptr %self, align 8, !dbg !176
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !176
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !176
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !176
  %ch = load i64, ptr %field7, align 8, !dbg !176
  %ne = icmp ne i64 %ch, 34, !dbg !176
  %ne.i64 = zext i1 %ne to i64, !dbg !176
  %and.l = trunc i64 %ne.i64 to i1, !dbg !176
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !176

while.body:                                       ; preds = %and.merge17
  %self27 = load ptr, ptr %self, align 8, !dbg !176
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !176
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !176
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !176
  %ch31 = load i64, ptr %field30, align 8, !dbg !176
  %eq = icmp eq i64 %ch31, 92, !dbg !176
  %eq.i64 = zext i1 %eq to i64, !dbg !176
  %cond32 = trunc i64 %eq.i64 to i1, !dbg !176
  br i1 %cond32, label %then, label %else, !dbg !176

while.end:                                        ; preds = %and.merge17
  %self39 = load ptr, ptr %self, align 8, !dbg !177
  %v.i6440 = ptrtoint ptr %self39 to i64, !dbg !177
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !177
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !177
  %source = load i64, ptr %field42, align 8, !dbg !177
  %self43 = load ptr, ptr %self, align 8, !dbg !177
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !177
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !177
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !177
  %pos47 = load i64, ptr %field46, align 8, !dbg !177
  %call = call ptr @slice(i64 %source, i64 %pos, i64 %pos47), !dbg !177
  %r.nat = ptrtoint ptr %call to i64, !dbg !177
  %lit = alloca i64, align 8, !dbg !177
  store i64 %r.nat, ptr %lit, align 8, !dbg !177
    #dbg_declare(ptr %lit, !167, !DIExpression(), !178)
  %self48 = load ptr, ptr %self, align 8, !dbg !177
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !177
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !177
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 4, !dbg !177
  %ch52 = load i64, ptr %field51, align 8, !dbg !177
  %eq53 = icmp eq i64 %ch52, 34, !dbg !177
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !177
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !177
  br i1 %cond55, label %then56, label %else57, !dbg !177

and.rhs:                                          ; preds = %while.cond
  %self8 = load ptr, ptr %self, align 8, !dbg !176
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !176
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !176
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !176
  %ch12 = load i64, ptr %field11, align 8, !dbg !176
  %ne13 = icmp ne i64 %ch12, -1, !dbg !176
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !176
  %and.r = trunc i64 %ne.i6414 to i1, !dbg !176
  br label %and.merge, !dbg !176

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %ne.i6414, %and.rhs ], !dbg !176
  %and.l15 = trunc i64 %and to i1, !dbg !176
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !176

and.rhs16:                                        ; preds = %and.merge
  %self18 = load ptr, ptr %self, align 8, !dbg !176
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !176
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !176
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !176
  %ch22 = load i64, ptr %field21, align 8, !dbg !176
  %ne23 = icmp ne i64 %ch22, 10, !dbg !176
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !176
  %and.r25 = trunc i64 %ne.i6424 to i1, !dbg !176
  br label %and.merge17, !dbg !176

and.merge17:                                      ; preds = %and.rhs16, %and.merge
  %and26 = phi i64 [ 0, %and.merge ], [ %ne.i6424, %and.rhs16 ], !dbg !176
  %cond = trunc i64 %and26 to i1, !dbg !176
  br i1 %cond, label %while.body, label %while.end, !dbg !176

then:                                             ; preds = %while.body
  %self33 = load ptr, ptr %self, align 8, !dbg !176
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !176
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !176
  call void @Lexer.advance(ptr %a.ptr35), !dbg !176
  br label %merge, !dbg !176

else:                                             ; preds = %while.body
  br label %merge, !dbg !176

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !176
  %self36 = load ptr, ptr %self, align 8, !dbg !176
  %v.i6437 = ptrtoint ptr %self36 to i64, !dbg !176
  %a.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !176
  call void @Lexer.advance(ptr %a.ptr38), !dbg !176
  br label %while.cond, !dbg !176

then56:                                           ; preds = %while.end
  %self59 = load ptr, ptr %self, align 8, !dbg !177
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !177
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !177
  call void @Lexer.advance(ptr %a.ptr61), !dbg !177
  br label %merge58, !dbg !177

else57:                                           ; preds = %while.end
  br label %merge58, !dbg !177

merge58:                                          ; preds = %else57, %then56
  %ifval62 = phi i64 [ 0, %then56 ], [ 0, %else57 ], !dbg !177
  %self63 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6464 = ptrtoint ptr %self63 to i64, !dbg !179
  %etag = call i64 @TokenKind.StringLit(), !dbg !179
  %start_pos65 = load i64, ptr %start_pos, align 8, !dbg !179
  %a.ptr66 = inttoptr i64 %v.i6464 to ptr, !dbg !179
  %a.ptr67 = inttoptr i64 %etag to ptr, !dbg !179
  %a.ptr68 = inttoptr i64 %r.nat to ptr, !dbg !179
  %a.ptr69 = inttoptr i64 %start_pos65 to ptr, !dbg !179
  %call70 = call i64 @Lexer.make_token(ptr %a.ptr66, ptr %a.ptr67, ptr %a.ptr68, ptr %a.ptr69), !dbg !179
  ret i64 %call70, !dbg !179
}

define internal i1 @is_digit(i32 %0) !dbg !180 {
entry:
  %ch = alloca i64, align 8, !dbg !163
  %p.nat = sext i32 %0 to i64, !dbg !163
  store i64 %p.nat, ptr %ch, align 8, !dbg !163
  %ch1 = load i64, ptr %ch, align 8, !dbg !181
  %ge = icmp sge i64 %ch1, 48, !dbg !181
  %ge.i64 = zext i1 %ge to i64, !dbg !181
  %and.l = trunc i64 %ge.i64 to i1, !dbg !181
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !181

and.rhs:                                          ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !181
  %le = icmp sle i64 %ch2, 57, !dbg !181
  %le.i64 = zext i1 %le to i64, !dbg !181
  %and.r = trunc i64 %le.i64 to i1, !dbg !181
  br label %and.merge, !dbg !181

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !181
  %r.i1 = trunc i64 %and to i1, !dbg !181
  ret i1 %r.i1, !dbg !181
}

define i64 @Lexer.scan_number(ptr %0, i64 %1) !dbg !145 {
entry:
  %self = alloca ptr, align 8, !dbg !182
  store ptr %0, ptr %self, align 8, !dbg !182
  %start_pos = alloca i64, align 8, !dbg !182
  store i64 %1, ptr %start_pos, align 8, !dbg !182
  %self1 = load ptr, ptr %self, align 8, !dbg !190
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !190
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !190
  %pos = load i64, ptr %field, align 8, !dbg !190
  %start = alloca i64, align 8, !dbg !190
  store i64 %pos, ptr %start, align 8, !dbg !190
    #dbg_declare(ptr %start, !147, !DIExpression(), !191)
  %is_float = alloca i64, align 8, !dbg !192
  store i64 0, ptr %is_float, align 8, !dbg !192
    #dbg_declare(ptr %is_float, !148, !DIExpression(), !193)
  %self2 = load ptr, ptr %self, align 8, !dbg !192
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !192
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !192
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !192
  %ch = load i64, ptr %field5, align 8, !dbg !192
  %eq = icmp eq i64 %ch, 48, !dbg !192
  %eq.i64 = zext i1 %eq to i64, !dbg !192
  %and.l = trunc i64 %eq.i64 to i1, !dbg !192
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !192

and.rhs:                                          ; preds = %entry
  %self6 = load ptr, ptr %self, align 8, !dbg !192
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !192
  %a.ptr = inttoptr i64 %v.i647 to ptr, !dbg !192
  %call = call i32 @Lexer.peek(ptr %a.ptr), !dbg !192
  %p.nat = sext i32 %call to i64, !dbg !192
  %eq8 = icmp eq i64 %p.nat, 120, !dbg !192
  %eq.i649 = zext i1 %eq8 to i64, !dbg !192
  %or.l = trunc i64 %eq.i649 to i1, !dbg !192
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !192

and.merge:                                        ; preds = %or.merge, %entry
  %and = phi i64 [ 0, %entry ], [ %or, %or.merge ], !dbg !192
  %cond = trunc i64 %and to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

or.rhs:                                           ; preds = %and.rhs
  %self10 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !192
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !192
  %call13 = call i32 @Lexer.peek(ptr %a.ptr12), !dbg !192
  %p.nat14 = sext i32 %call13 to i64, !dbg !192
  %eq15 = icmp eq i64 %p.nat14, 88, !dbg !192
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !192
  br label %or.merge, !dbg !192

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %eq.i6416, %or.rhs ], !dbg !192
  %and.r = trunc i64 %or to i1, !dbg !192
  br label %and.merge, !dbg !192

then:                                             ; preds = %and.merge
  %self17 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !192
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !192
  call void @Lexer.advance(ptr %a.ptr19), !dbg !192
  %self20 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !192
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !192
  call void @Lexer.advance(ptr %a.ptr22), !dbg !192
  br label %while.cond, !dbg !194

else:                                             ; preds = %and.merge
  br label %merge, !dbg !195

merge:                                            ; preds = %else
  %self63 = load ptr, ptr %self, align 8, !dbg !195
  %v.i6464 = ptrtoint ptr %self63 to i64, !dbg !195
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !195
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 4, !dbg !195
  %ch67 = load i64, ptr %field66, align 8, !dbg !195
  %eq68 = icmp eq i64 %ch67, 48, !dbg !195
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !195
  %and.l70 = trunc i64 %eq.i6469 to i1, !dbg !195
  br i1 %and.l70, label %and.rhs71, label %and.merge72, !dbg !195

while.cond:                                       ; preds = %while.body, %then
  %self23 = load ptr, ptr %self, align 8, !dbg !194
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !194
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !194
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !194
  %ch27 = load i64, ptr %field26, align 8, !dbg !194
  %a.i32 = trunc i64 %ch27 to i32, !dbg !194
  %call28 = call i1 @is_hex_digit(i32 %a.i32), !dbg !194
  %p.nat29 = zext i1 %call28 to i64, !dbg !194
  %or.l30 = trunc i64 %p.nat29 to i1, !dbg !194
  br i1 %or.l30, label %or.merge32, label %or.rhs31, !dbg !194

while.body:                                       ; preds = %or.merge32
  %self42 = load ptr, ptr %self, align 8, !dbg !194
  %v.i6443 = ptrtoint ptr %self42 to i64, !dbg !194
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !194
  call void @Lexer.advance(ptr %a.ptr44), !dbg !194
  br label %while.cond, !dbg !194

while.end:                                        ; preds = %or.merge32
  %self45 = load ptr, ptr %self, align 8, !dbg !195
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !195
  %etag = call i64 @TokenKind.IntLit(), !dbg !195
  %self47 = load ptr, ptr %self, align 8, !dbg !195
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !195
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !195
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !195
  %source = load i64, ptr %field50, align 8, !dbg !195
  %self51 = load ptr, ptr %self, align 8, !dbg !195
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !195
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !195
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !195
  %pos55 = load i64, ptr %field54, align 8, !dbg !195
  %call56 = call ptr @slice(i64 %source, i64 %pos, i64 %pos55), !dbg !195
  %r.nat = ptrtoint ptr %call56 to i64, !dbg !195
  %start_pos57 = load i64, ptr %start_pos, align 8, !dbg !195
  %a.ptr58 = inttoptr i64 %v.i6446 to ptr, !dbg !195
  %a.ptr59 = inttoptr i64 %etag to ptr, !dbg !195
  %a.ptr60 = inttoptr i64 %r.nat to ptr, !dbg !195
  %a.ptr61 = inttoptr i64 %start_pos57 to ptr, !dbg !195
  %call62 = call i64 @Lexer.make_token(ptr %a.ptr58, ptr %a.ptr59, ptr %a.ptr60, ptr %a.ptr61), !dbg !195
  ret i64 %call62, !dbg !195

or.rhs31:                                         ; preds = %while.cond
  %self33 = load ptr, ptr %self, align 8, !dbg !194
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !194
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !194
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 4, !dbg !194
  %ch37 = load i64, ptr %field36, align 8, !dbg !194
  %eq38 = icmp eq i64 %ch37, 95, !dbg !194
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !194
  br label %or.merge32, !dbg !194

or.merge32:                                       ; preds = %or.rhs31, %while.cond
  %or40 = phi i64 [ 1, %while.cond ], [ %eq.i6439, %or.rhs31 ], !dbg !194
  %cond41 = trunc i64 %or40 to i1, !dbg !194
  br i1 %cond41, label %while.body, label %while.end, !dbg !194

and.rhs71:                                        ; preds = %merge
  %self73 = load ptr, ptr %self, align 8, !dbg !195
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !195
  %a.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !195
  %call76 = call i32 @Lexer.peek(ptr %a.ptr75), !dbg !195
  %p.nat77 = sext i32 %call76 to i64, !dbg !195
  %eq78 = icmp eq i64 %p.nat77, 98, !dbg !195
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !195
  %or.l80 = trunc i64 %eq.i6479 to i1, !dbg !195
  br i1 %or.l80, label %or.merge82, label %or.rhs81, !dbg !195

and.merge72:                                      ; preds = %or.merge82, %merge
  %and92 = phi i64 [ 0, %merge ], [ %or90, %or.merge82 ], !dbg !195
  %cond93 = trunc i64 %and92 to i1, !dbg !195
  br i1 %cond93, label %then94, label %else95, !dbg !195

or.rhs81:                                         ; preds = %and.rhs71
  %self83 = load ptr, ptr %self, align 8, !dbg !195
  %v.i6484 = ptrtoint ptr %self83 to i64, !dbg !195
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !195
  %call86 = call i32 @Lexer.peek(ptr %a.ptr85), !dbg !195
  %p.nat87 = sext i32 %call86 to i64, !dbg !195
  %eq88 = icmp eq i64 %p.nat87, 66, !dbg !195
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !195
  br label %or.merge82, !dbg !195

or.merge82:                                       ; preds = %or.rhs81, %and.rhs71
  %or90 = phi i64 [ 1, %and.rhs71 ], [ %eq.i6489, %or.rhs81 ], !dbg !195
  %and.r91 = trunc i64 %or90 to i1, !dbg !195
  br label %and.merge72, !dbg !195

then94:                                           ; preds = %and.merge72
  %self97 = load ptr, ptr %self, align 8, !dbg !195
  %v.i6498 = ptrtoint ptr %self97 to i64, !dbg !195
  %a.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !195
  call void @Lexer.advance(ptr %a.ptr99), !dbg !195
  %self100 = load ptr, ptr %self, align 8, !dbg !195
  %v.i64101 = ptrtoint ptr %self100 to i64, !dbg !195
  %a.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !195
  call void @Lexer.advance(ptr %a.ptr102), !dbg !195
  br label %while.cond103, !dbg !196

else95:                                           ; preds = %and.merge72
  br label %merge96, !dbg !197

merge96:                                          ; preds = %else95
  br label %while.cond160, !dbg !198

while.cond103:                                    ; preds = %while.body104, %then94
  %self106 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64107 = ptrtoint ptr %self106 to i64, !dbg !196
  %s.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !196
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 4, !dbg !196
  %ch110 = load i64, ptr %field109, align 8, !dbg !196
  %eq111 = icmp eq i64 %ch110, 48, !dbg !196
  %eq.i64112 = zext i1 %eq111 to i64, !dbg !196
  %or.l113 = trunc i64 %eq.i64112 to i1, !dbg !196
  br i1 %or.l113, label %or.merge115, label %or.rhs114, !dbg !196

while.body104:                                    ; preds = %or.merge126
  %self136 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64137 = ptrtoint ptr %self136 to i64, !dbg !196
  %a.ptr138 = inttoptr i64 %v.i64137 to ptr, !dbg !196
  call void @Lexer.advance(ptr %a.ptr138), !dbg !196
  br label %while.cond103, !dbg !196

while.end105:                                     ; preds = %or.merge126
  %self139 = load ptr, ptr %self, align 8, !dbg !197
  %v.i64140 = ptrtoint ptr %self139 to i64, !dbg !197
  %etag141 = call i64 @TokenKind.IntLit(), !dbg !197
  %self142 = load ptr, ptr %self, align 8, !dbg !197
  %v.i64143 = ptrtoint ptr %self142 to i64, !dbg !197
  %s.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !197
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 0, !dbg !197
  %source146 = load i64, ptr %field145, align 8, !dbg !197
  %self147 = load ptr, ptr %self, align 8, !dbg !197
  %v.i64148 = ptrtoint ptr %self147 to i64, !dbg !197
  %s.ptr149 = inttoptr i64 %v.i64148 to ptr, !dbg !197
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 2, !dbg !197
  %pos151 = load i64, ptr %field150, align 8, !dbg !197
  %call152 = call ptr @slice(i64 %source146, i64 %pos, i64 %pos151), !dbg !197
  %r.nat153 = ptrtoint ptr %call152 to i64, !dbg !197
  %start_pos154 = load i64, ptr %start_pos, align 8, !dbg !197
  %a.ptr155 = inttoptr i64 %v.i64140 to ptr, !dbg !197
  %a.ptr156 = inttoptr i64 %etag141 to ptr, !dbg !197
  %a.ptr157 = inttoptr i64 %r.nat153 to ptr, !dbg !197
  %a.ptr158 = inttoptr i64 %start_pos154 to ptr, !dbg !197
  %call159 = call i64 @Lexer.make_token(ptr %a.ptr155, ptr %a.ptr156, ptr %a.ptr157, ptr %a.ptr158), !dbg !197
  ret i64 %call159, !dbg !197

or.rhs114:                                        ; preds = %while.cond103
  %self116 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64117 = ptrtoint ptr %self116 to i64, !dbg !196
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !196
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 4, !dbg !196
  %ch120 = load i64, ptr %field119, align 8, !dbg !196
  %eq121 = icmp eq i64 %ch120, 49, !dbg !196
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !196
  br label %or.merge115, !dbg !196

or.merge115:                                      ; preds = %or.rhs114, %while.cond103
  %or123 = phi i64 [ 1, %while.cond103 ], [ %eq.i64122, %or.rhs114 ], !dbg !196
  %or.l124 = trunc i64 %or123 to i1, !dbg !196
  br i1 %or.l124, label %or.merge126, label %or.rhs125, !dbg !196

or.rhs125:                                        ; preds = %or.merge115
  %self127 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64128 = ptrtoint ptr %self127 to i64, !dbg !196
  %s.ptr129 = inttoptr i64 %v.i64128 to ptr, !dbg !196
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 4, !dbg !196
  %ch131 = load i64, ptr %field130, align 8, !dbg !196
  %eq132 = icmp eq i64 %ch131, 95, !dbg !196
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !196
  br label %or.merge126, !dbg !196

or.merge126:                                      ; preds = %or.rhs125, %or.merge115
  %or134 = phi i64 [ 1, %or.merge115 ], [ %eq.i64133, %or.rhs125 ], !dbg !196
  %cond135 = trunc i64 %or134 to i1, !dbg !196
  br i1 %cond135, label %while.body104, label %while.end105, !dbg !196

while.cond160:                                    ; preds = %while.body161, %merge96
  %self163 = load ptr, ptr %self, align 8, !dbg !198
  %v.i64164 = ptrtoint ptr %self163 to i64, !dbg !198
  %s.ptr165 = inttoptr i64 %v.i64164 to ptr, !dbg !198
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 4, !dbg !198
  %ch167 = load i64, ptr %field166, align 8, !dbg !198
  %a.i32168 = trunc i64 %ch167 to i32, !dbg !198
  %call169 = call i1 @is_digit(i32 %a.i32168), !dbg !198
  %p.nat170 = zext i1 %call169 to i64, !dbg !198
  %or.l171 = trunc i64 %p.nat170 to i1, !dbg !198
  br i1 %or.l171, label %or.merge173, label %or.rhs172, !dbg !198

while.body161:                                    ; preds = %or.merge173
  %self183 = load ptr, ptr %self, align 8, !dbg !198
  %v.i64184 = ptrtoint ptr %self183 to i64, !dbg !198
  %a.ptr185 = inttoptr i64 %v.i64184 to ptr, !dbg !198
  call void @Lexer.advance(ptr %a.ptr185), !dbg !198
  br label %while.cond160, !dbg !198

while.end162:                                     ; preds = %or.merge173
  %self186 = load ptr, ptr %self, align 8, !dbg !198
  %v.i64187 = ptrtoint ptr %self186 to i64, !dbg !198
  %s.ptr188 = inttoptr i64 %v.i64187 to ptr, !dbg !198
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 4, !dbg !198
  %ch190 = load i64, ptr %field189, align 8, !dbg !198
  %eq191 = icmp eq i64 %ch190, 46, !dbg !198
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !198
  %and.l193 = trunc i64 %eq.i64192 to i1, !dbg !198
  br i1 %and.l193, label %and.rhs194, label %and.merge195, !dbg !198

or.rhs172:                                        ; preds = %while.cond160
  %self174 = load ptr, ptr %self, align 8, !dbg !198
  %v.i64175 = ptrtoint ptr %self174 to i64, !dbg !198
  %s.ptr176 = inttoptr i64 %v.i64175 to ptr, !dbg !198
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 4, !dbg !198
  %ch178 = load i64, ptr %field177, align 8, !dbg !198
  %eq179 = icmp eq i64 %ch178, 95, !dbg !198
  %eq.i64180 = zext i1 %eq179 to i64, !dbg !198
  br label %or.merge173, !dbg !198

or.merge173:                                      ; preds = %or.rhs172, %while.cond160
  %or181 = phi i64 [ 1, %while.cond160 ], [ %eq.i64180, %or.rhs172 ], !dbg !198
  %cond182 = trunc i64 %or181 to i1, !dbg !198
  br i1 %cond182, label %while.body161, label %while.end162, !dbg !198

and.rhs194:                                       ; preds = %while.end162
  %self196 = load ptr, ptr %self, align 8, !dbg !198
  %v.i64197 = ptrtoint ptr %self196 to i64, !dbg !198
  %a.ptr198 = inttoptr i64 %v.i64197 to ptr, !dbg !198
  %call199 = call i32 @Lexer.peek(ptr %a.ptr198), !dbg !198
  %p.nat200 = sext i32 %call199 to i64, !dbg !198
  %ne = icmp ne i64 %p.nat200, 46, !dbg !198
  %ne.i64 = zext i1 %ne to i64, !dbg !198
  %and.r201 = trunc i64 %ne.i64 to i1, !dbg !198
  br label %and.merge195, !dbg !198

and.merge195:                                     ; preds = %and.rhs194, %while.end162
  %and202 = phi i64 [ 0, %while.end162 ], [ %ne.i64, %and.rhs194 ], !dbg !198
  %cond203 = trunc i64 %and202 to i1, !dbg !198
  br i1 %cond203, label %then204, label %else205, !dbg !198

then204:                                          ; preds = %and.merge195
  store i64 1, ptr %is_float, align 8, !dbg !199
  %self207 = load ptr, ptr %self, align 8, !dbg !199
  %v.i64208 = ptrtoint ptr %self207 to i64, !dbg !199
  %a.ptr209 = inttoptr i64 %v.i64208 to ptr, !dbg !199
  call void @Lexer.advance(ptr %a.ptr209), !dbg !199
  br label %while.cond210, !dbg !200

else205:                                          ; preds = %and.merge195
  br label %merge206, !dbg !200

merge206:                                         ; preds = %else205, %while.end212
  %ifval = phi i64 [ 0, %while.end212 ], [ 0, %else205 ], !dbg !200
  %self236 = load ptr, ptr %self, align 8, !dbg !200
  %v.i64237 = ptrtoint ptr %self236 to i64, !dbg !200
  %s.ptr238 = inttoptr i64 %v.i64237 to ptr, !dbg !200
  %field239 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr238, i32 0, i32 4, !dbg !200
  %ch240 = load i64, ptr %field239, align 8, !dbg !200
  %eq241 = icmp eq i64 %ch240, 101, !dbg !200
  %eq.i64242 = zext i1 %eq241 to i64, !dbg !200
  %or.l243 = trunc i64 %eq.i64242 to i1, !dbg !200
  br i1 %or.l243, label %or.merge245, label %or.rhs244, !dbg !200

while.cond210:                                    ; preds = %while.body211, %then204
  %self213 = load ptr, ptr %self, align 8, !dbg !200
  %v.i64214 = ptrtoint ptr %self213 to i64, !dbg !200
  %s.ptr215 = inttoptr i64 %v.i64214 to ptr, !dbg !200
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 4, !dbg !200
  %ch217 = load i64, ptr %field216, align 8, !dbg !200
  %a.i32218 = trunc i64 %ch217 to i32, !dbg !200
  %call219 = call i1 @is_digit(i32 %a.i32218), !dbg !200
  %p.nat220 = zext i1 %call219 to i64, !dbg !200
  %or.l221 = trunc i64 %p.nat220 to i1, !dbg !200
  br i1 %or.l221, label %or.merge223, label %or.rhs222, !dbg !200

while.body211:                                    ; preds = %or.merge223
  %self233 = load ptr, ptr %self, align 8, !dbg !200
  %v.i64234 = ptrtoint ptr %self233 to i64, !dbg !200
  %a.ptr235 = inttoptr i64 %v.i64234 to ptr, !dbg !200
  call void @Lexer.advance(ptr %a.ptr235), !dbg !200
  br label %while.cond210, !dbg !200

while.end212:                                     ; preds = %or.merge223
  br label %merge206, !dbg !200

or.rhs222:                                        ; preds = %while.cond210
  %self224 = load ptr, ptr %self, align 8, !dbg !200
  %v.i64225 = ptrtoint ptr %self224 to i64, !dbg !200
  %s.ptr226 = inttoptr i64 %v.i64225 to ptr, !dbg !200
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr226, i32 0, i32 4, !dbg !200
  %ch228 = load i64, ptr %field227, align 8, !dbg !200
  %eq229 = icmp eq i64 %ch228, 95, !dbg !200
  %eq.i64230 = zext i1 %eq229 to i64, !dbg !200
  br label %or.merge223, !dbg !200

or.merge223:                                      ; preds = %or.rhs222, %while.cond210
  %or231 = phi i64 [ 1, %while.cond210 ], [ %eq.i64230, %or.rhs222 ], !dbg !200
  %cond232 = trunc i64 %or231 to i1, !dbg !200
  br i1 %cond232, label %while.body211, label %while.end212, !dbg !200

or.rhs244:                                        ; preds = %merge206
  %self246 = load ptr, ptr %self, align 8, !dbg !200
  %v.i64247 = ptrtoint ptr %self246 to i64, !dbg !200
  %s.ptr248 = inttoptr i64 %v.i64247 to ptr, !dbg !200
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 4, !dbg !200
  %ch250 = load i64, ptr %field249, align 8, !dbg !200
  %eq251 = icmp eq i64 %ch250, 69, !dbg !200
  %eq.i64252 = zext i1 %eq251 to i64, !dbg !200
  br label %or.merge245, !dbg !200

or.merge245:                                      ; preds = %or.rhs244, %merge206
  %or253 = phi i64 [ 1, %merge206 ], [ %eq.i64252, %or.rhs244 ], !dbg !200
  %cond254 = trunc i64 %or253 to i1, !dbg !200
  br i1 %cond254, label %then255, label %else256, !dbg !200

then255:                                          ; preds = %or.merge245
  store i64 1, ptr %is_float, align 8, !dbg !201
  %self258 = load ptr, ptr %self, align 8, !dbg !201
  %v.i64259 = ptrtoint ptr %self258 to i64, !dbg !201
  %a.ptr260 = inttoptr i64 %v.i64259 to ptr, !dbg !201
  call void @Lexer.advance(ptr %a.ptr260), !dbg !201
  %self261 = load ptr, ptr %self, align 8, !dbg !201
  %v.i64262 = ptrtoint ptr %self261 to i64, !dbg !201
  %s.ptr263 = inttoptr i64 %v.i64262 to ptr, !dbg !201
  %field264 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr263, i32 0, i32 4, !dbg !201
  %ch265 = load i64, ptr %field264, align 8, !dbg !201
  %eq266 = icmp eq i64 %ch265, 43, !dbg !201
  %eq.i64267 = zext i1 %eq266 to i64, !dbg !201
  %or.l268 = trunc i64 %eq.i64267 to i1, !dbg !201
  br i1 %or.l268, label %or.merge270, label %or.rhs269, !dbg !201

else256:                                          ; preds = %or.merge245
  br label %merge257, !dbg !202

merge257:                                         ; preds = %else256, %while.end289
  %ifval313 = phi i64 [ 0, %while.end289 ], [ 0, %else256 ], !dbg !202
  %self314 = load ptr, ptr %self, align 8, !dbg !203
  %v.i64315 = ptrtoint ptr %self314 to i64, !dbg !203
  %s.ptr316 = inttoptr i64 %v.i64315 to ptr, !dbg !203
  %field317 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr316, i32 0, i32 0, !dbg !203
  %source318 = load i64, ptr %field317, align 8, !dbg !203
  %self319 = load ptr, ptr %self, align 8, !dbg !203
  %v.i64320 = ptrtoint ptr %self319 to i64, !dbg !203
  %s.ptr321 = inttoptr i64 %v.i64320 to ptr, !dbg !203
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr321, i32 0, i32 2, !dbg !203
  %pos323 = load i64, ptr %field322, align 8, !dbg !203
  %call324 = call ptr @slice(i64 %source318, i64 %pos, i64 %pos323), !dbg !203
  %r.nat325 = ptrtoint ptr %call324 to i64, !dbg !203
  %lit = alloca i64, align 8, !dbg !203
  store i64 %r.nat325, ptr %lit, align 8, !dbg !203
    #dbg_declare(ptr %lit, !149, !DIExpression(), !204)
  %is_float326 = load i64, ptr %is_float, align 8, !dbg !203
  %cond327 = trunc i64 %is_float326 to i1, !dbg !203
  br i1 %cond327, label %then328, label %else329, !dbg !203

or.rhs269:                                        ; preds = %then255
  %self271 = load ptr, ptr %self, align 8, !dbg !201
  %v.i64272 = ptrtoint ptr %self271 to i64, !dbg !201
  %s.ptr273 = inttoptr i64 %v.i64272 to ptr, !dbg !201
  %field274 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr273, i32 0, i32 4, !dbg !201
  %ch275 = load i64, ptr %field274, align 8, !dbg !201
  %eq276 = icmp eq i64 %ch275, 45, !dbg !201
  %eq.i64277 = zext i1 %eq276 to i64, !dbg !201
  br label %or.merge270, !dbg !201

or.merge270:                                      ; preds = %or.rhs269, %then255
  %or278 = phi i64 [ 1, %then255 ], [ %eq.i64277, %or.rhs269 ], !dbg !201
  %cond279 = trunc i64 %or278 to i1, !dbg !201
  br i1 %cond279, label %then280, label %else281, !dbg !201

then280:                                          ; preds = %or.merge270
  %self283 = load ptr, ptr %self, align 8, !dbg !201
  %v.i64284 = ptrtoint ptr %self283 to i64, !dbg !201
  %a.ptr285 = inttoptr i64 %v.i64284 to ptr, !dbg !201
  call void @Lexer.advance(ptr %a.ptr285), !dbg !201
  br label %merge282, !dbg !201

else281:                                          ; preds = %or.merge270
  br label %merge282, !dbg !201

merge282:                                         ; preds = %else281, %then280
  %ifval286 = phi i64 [ 0, %then280 ], [ 0, %else281 ], !dbg !201
  br label %while.cond287, !dbg !202

while.cond287:                                    ; preds = %while.body288, %merge282
  %self290 = load ptr, ptr %self, align 8, !dbg !202
  %v.i64291 = ptrtoint ptr %self290 to i64, !dbg !202
  %s.ptr292 = inttoptr i64 %v.i64291 to ptr, !dbg !202
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr292, i32 0, i32 4, !dbg !202
  %ch294 = load i64, ptr %field293, align 8, !dbg !202
  %a.i32295 = trunc i64 %ch294 to i32, !dbg !202
  %call296 = call i1 @is_digit(i32 %a.i32295), !dbg !202
  %p.nat297 = zext i1 %call296 to i64, !dbg !202
  %or.l298 = trunc i64 %p.nat297 to i1, !dbg !202
  br i1 %or.l298, label %or.merge300, label %or.rhs299, !dbg !202

while.body288:                                    ; preds = %or.merge300
  %self310 = load ptr, ptr %self, align 8, !dbg !202
  %v.i64311 = ptrtoint ptr %self310 to i64, !dbg !202
  %a.ptr312 = inttoptr i64 %v.i64311 to ptr, !dbg !202
  call void @Lexer.advance(ptr %a.ptr312), !dbg !202
  br label %while.cond287, !dbg !202

while.end289:                                     ; preds = %or.merge300
  br label %merge257, !dbg !202

or.rhs299:                                        ; preds = %while.cond287
  %self301 = load ptr, ptr %self, align 8, !dbg !202
  %v.i64302 = ptrtoint ptr %self301 to i64, !dbg !202
  %s.ptr303 = inttoptr i64 %v.i64302 to ptr, !dbg !202
  %field304 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr303, i32 0, i32 4, !dbg !202
  %ch305 = load i64, ptr %field304, align 8, !dbg !202
  %eq306 = icmp eq i64 %ch305, 95, !dbg !202
  %eq.i64307 = zext i1 %eq306 to i64, !dbg !202
  br label %or.merge300, !dbg !202

or.merge300:                                      ; preds = %or.rhs299, %while.cond287
  %or308 = phi i64 [ 1, %while.cond287 ], [ %eq.i64307, %or.rhs299 ], !dbg !202
  %cond309 = trunc i64 %or308 to i1, !dbg !202
  br i1 %cond309, label %while.body288, label %while.end289, !dbg !202

then328:                                          ; preds = %merge257
  %self331 = load ptr, ptr %self, align 8, !dbg !205
  %v.i64332 = ptrtoint ptr %self331 to i64, !dbg !205
  %etag333 = call i64 @TokenKind.FloatLit(), !dbg !205
  %start_pos334 = load i64, ptr %start_pos, align 8, !dbg !205
  %a.ptr335 = inttoptr i64 %v.i64332 to ptr, !dbg !205
  %a.ptr336 = inttoptr i64 %etag333 to ptr, !dbg !205
  %a.ptr337 = inttoptr i64 %r.nat325 to ptr, !dbg !205
  %a.ptr338 = inttoptr i64 %start_pos334 to ptr, !dbg !205
  %call339 = call i64 @Lexer.make_token(ptr %a.ptr335, ptr %a.ptr336, ptr %a.ptr337, ptr %a.ptr338), !dbg !205
  ret i64 %call339, !dbg !205

else329:                                          ; preds = %merge257
  br label %merge330, !dbg !205

merge330:                                         ; preds = %else329
  %self340 = load ptr, ptr %self, align 8, !dbg !144
  %v.i64341 = ptrtoint ptr %self340 to i64, !dbg !144
  %etag342 = call i64 @TokenKind.IntLit(), !dbg !144
  %start_pos343 = load i64, ptr %start_pos, align 8, !dbg !144
  %a.ptr344 = inttoptr i64 %v.i64341 to ptr, !dbg !144
  %a.ptr345 = inttoptr i64 %etag342 to ptr, !dbg !144
  %a.ptr346 = inttoptr i64 %r.nat325 to ptr, !dbg !144
  %a.ptr347 = inttoptr i64 %start_pos343 to ptr, !dbg !144
  %call348 = call i64 @Lexer.make_token(ptr %a.ptr344, ptr %a.ptr345, ptr %a.ptr346, ptr %a.ptr347), !dbg !144
  ret i64 %call348, !dbg !144
}

define internal i1 @is_ident_start(i32 %0) !dbg !206 {
entry:
  %ch = alloca i64, align 8, !dbg !207
  %p.nat = sext i32 %0 to i64, !dbg !207
  store i64 %p.nat, ptr %ch, align 8, !dbg !207
  %ch1 = load i64, ptr %ch, align 8, !dbg !209
  %eq = icmp eq i64 %ch1, 95, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %or.l = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !209

or.rhs:                                           ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !209
  %ge = icmp sge i64 %ch2, 65, !dbg !209
  %ge.i64 = zext i1 %ge to i64, !dbg !209
  %and.l = trunc i64 %ge.i64 to i1, !dbg !209
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !209

or.merge:                                         ; preds = %and.merge, %entry
  %or = phi i64 [ 1, %entry ], [ %and, %and.merge ], !dbg !209
  %or.l4 = trunc i64 %or to i1, !dbg !209
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !209

and.rhs:                                          ; preds = %or.rhs
  %ch3 = load i64, ptr %ch, align 8, !dbg !209
  %le = icmp sle i64 %ch3, 90, !dbg !209
  %le.i64 = zext i1 %le to i64, !dbg !209
  %and.r = trunc i64 %le.i64 to i1, !dbg !209
  br label %and.merge, !dbg !209

and.merge:                                        ; preds = %and.rhs, %or.rhs
  %and = phi i64 [ 0, %or.rhs ], [ %le.i64, %and.rhs ], !dbg !209
  br label %or.merge, !dbg !209

or.rhs5:                                          ; preds = %or.merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !209
  %ge8 = icmp sge i64 %ch7, 97, !dbg !209
  %ge.i649 = zext i1 %ge8 to i64, !dbg !209
  %and.l10 = trunc i64 %ge.i649 to i1, !dbg !209
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !209

or.merge6:                                        ; preds = %and.merge12, %or.merge
  %or18 = phi i64 [ 1, %or.merge ], [ %and17, %and.merge12 ], !dbg !209
  %r.i1 = trunc i64 %or18 to i1, !dbg !209
  ret i1 %r.i1, !dbg !209

and.rhs11:                                        ; preds = %or.rhs5
  %ch13 = load i64, ptr %ch, align 8, !dbg !209
  %le14 = icmp sle i64 %ch13, 122, !dbg !209
  %le.i6415 = zext i1 %le14 to i64, !dbg !209
  %and.r16 = trunc i64 %le.i6415 to i1, !dbg !209
  br label %and.merge12, !dbg !209

and.merge12:                                      ; preds = %and.rhs11, %or.rhs5
  %and17 = phi i64 [ 0, %or.rhs5 ], [ %le.i6415, %and.rhs11 ], !dbg !209
  br label %or.merge6, !dbg !209
}

define i64 @Lexer.scan_ident(ptr %0, i64 %1) !dbg !169 {
entry:
  %self = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %self, align 8, !dbg !130
  %start_pos = alloca i64, align 8, !dbg !130
  store i64 %1, ptr %start_pos, align 8, !dbg !130
  %self1 = load ptr, ptr %self, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !210
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !210
  %pos = load i64, ptr %field, align 8, !dbg !210
  %start = alloca i64, align 8, !dbg !210
  store i64 %pos, ptr %start, align 8, !dbg !210
    #dbg_declare(ptr %start, !171, !DIExpression(), !211)
  br label %while.cond, !dbg !212

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !212
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !212
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !212
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !212
  %ch = load i64, ptr %field5, align 8, !dbg !212
  %a.i32 = trunc i64 %ch to i32, !dbg !212
  %call = call i1 @is_ident_cont(i32 %a.i32), !dbg !212
  %p.nat = zext i1 %call to i64, !dbg !212
  %cond = trunc i64 %p.nat to i1, !dbg !212
  br i1 %cond, label %while.body, label %while.end, !dbg !212

while.body:                                       ; preds = %while.cond
  %self6 = load ptr, ptr %self, align 8, !dbg !212
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !212
  %a.ptr = inttoptr i64 %v.i647 to ptr, !dbg !212
  call void @Lexer.advance(ptr %a.ptr), !dbg !212
  br label %while.cond, !dbg !212

while.end:                                        ; preds = %while.cond
  %self8 = load ptr, ptr %self, align 8, !dbg !213
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !213
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !213
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !213
  %source = load i64, ptr %field11, align 8, !dbg !213
  %self12 = load ptr, ptr %self, align 8, !dbg !213
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !213
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !213
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !213
  %pos16 = load i64, ptr %field15, align 8, !dbg !213
  %call17 = call ptr @slice(i64 %source, i64 %pos, i64 %pos16), !dbg !213
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !213
  %lit = alloca i64, align 8, !dbg !213
  store i64 %r.nat, ptr %lit, align 8, !dbg !213
    #dbg_declare(ptr %lit, !172, !DIExpression(), !214)
  %call18 = call i64 @keyword_lookup(i64 %r.nat), !dbg !215
  %kind = alloca i64, align 8, !dbg !215
  store i64 %call18, ptr %kind, align 8, !dbg !215
    #dbg_declare(ptr %kind, !173, !DIExpression(), !216)
  %self19 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6420 = ptrtoint ptr %self19 to i64, !dbg !168
  %start_pos21 = load i64, ptr %start_pos, align 8, !dbg !168
  %a.ptr22 = inttoptr i64 %v.i6420 to ptr, !dbg !168
  %a.ptr23 = inttoptr i64 %call18 to ptr, !dbg !168
  %a.ptr24 = inttoptr i64 %r.nat to ptr, !dbg !168
  %a.ptr25 = inttoptr i64 %start_pos21 to ptr, !dbg !168
  %call26 = call i64 @Lexer.make_token(ptr %a.ptr22, ptr %a.ptr23, ptr %a.ptr24, ptr %a.ptr25), !dbg !168
  ret i64 %call26, !dbg !168
}

declare i64 @Token.__field_get_lexeme(i64)

define i64 @Lexer.scan_raw_string(ptr %0, i64 %1) !dbg !183 {
entry:
  %self = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %self, align 8, !dbg !179
  %start_pos = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %start_pos, align 8, !dbg !179
  %self1 = load ptr, ptr %self, align 8, !dbg !179
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !179
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !179
  %ch = load i64, ptr %field, align 8, !dbg !179
  %eq = icmp eq i64 %ch, 34, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %and.l = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !179

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !179
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !179
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !179
  %call = call i32 @Lexer.peek(ptr %a.ptr), !dbg !179
  %p.nat = sext i32 %call to i64, !dbg !179
  %eq4 = icmp eq i64 %p.nat, 34, !dbg !179
  %eq.i645 = zext i1 %eq4 to i64, !dbg !179
  %and.r = trunc i64 %eq.i645 to i1, !dbg !179
  br label %and.merge, !dbg !179

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i645, %and.rhs ], !dbg !179
  %and.l6 = trunc i64 %and to i1, !dbg !179
  br i1 %and.l6, label %and.rhs7, label %and.merge8, !dbg !179

and.rhs7:                                         ; preds = %and.merge
  %self9 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !179
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !179
  %call12 = call i32 @Lexer.peek2(ptr %a.ptr11), !dbg !179
  %p.nat13 = sext i32 %call12 to i64, !dbg !179
  %eq14 = icmp eq i64 %p.nat13, 34, !dbg !179
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !179
  %and.r16 = trunc i64 %eq.i6415 to i1, !dbg !179
  br label %and.merge8, !dbg !179

and.merge8:                                       ; preds = %and.rhs7, %and.merge
  %and17 = phi i64 [ 0, %and.merge ], [ %eq.i6415, %and.rhs7 ], !dbg !179
  %cond = trunc i64 %and17 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %and.merge8
  %self18 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !179
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !179
  call void @Lexer.advance(ptr %a.ptr20), !dbg !179
  %self21 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !179
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !179
  call void @Lexer.advance(ptr %a.ptr23), !dbg !179
  %self24 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !179
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !179
  call void @Lexer.advance(ptr %a.ptr26), !dbg !179
  %self27 = load ptr, ptr %self, align 8, !dbg !217
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !217
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !217
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !217
  %pos = load i64, ptr %field30, align 8, !dbg !217
  %start = alloca i64, align 8, !dbg !217
  store i64 %pos, ptr %start, align 8, !dbg !217
    #dbg_declare(ptr %start, !185, !DIExpression(), !218)
  br label %while.cond, !dbg !219

else:                                             ; preds = %and.merge8
  br label %merge, !dbg !220

merge:                                            ; preds = %else
  %self138 = load ptr, ptr %self, align 8, !dbg !220
  %v.i64139 = ptrtoint ptr %self138 to i64, !dbg !220
  %a.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !220
  call void @Lexer.advance(ptr %a.ptr140), !dbg !220
  %self141 = load ptr, ptr %self, align 8, !dbg !221
  %v.i64142 = ptrtoint ptr %self141 to i64, !dbg !221
  %s.ptr143 = inttoptr i64 %v.i64142 to ptr, !dbg !221
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 2, !dbg !221
  %pos145 = load i64, ptr %field144, align 8, !dbg !221
  %start146 = alloca i64, align 8, !dbg !221
  store i64 %pos145, ptr %start146, align 8, !dbg !221
    #dbg_declare(ptr %start146, !188, !DIExpression(), !222)
  br label %while.cond147, !dbg !223

while.cond:                                       ; preds = %merge109, %then
  %self31 = load ptr, ptr %self, align 8, !dbg !219
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !219
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !219
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !219
  %ch35 = load i64, ptr %field34, align 8, !dbg !219
  %ne = icmp ne i64 %ch35, -1, !dbg !219
  %ne.i64 = zext i1 %ne to i64, !dbg !219
  %cond36 = trunc i64 %ne.i64 to i1, !dbg !219
  br i1 %cond36, label %while.body, label %while.end, !dbg !219

while.body:                                       ; preds = %while.cond
  %self37 = load ptr, ptr %self, align 8, !dbg !219
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !219
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !219
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !219
  %ch41 = load i64, ptr %field40, align 8, !dbg !219
  %eq42 = icmp eq i64 %ch41, 34, !dbg !219
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !219
  %and.l44 = trunc i64 %eq.i6443 to i1, !dbg !219
  br i1 %and.l44, label %and.rhs45, label %and.merge46, !dbg !219

while.end:                                        ; preds = %while.cond
  %self116 = load ptr, ptr %self, align 8, !dbg !224
  %v.i64117 = ptrtoint ptr %self116 to i64, !dbg !224
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !224
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 0, !dbg !224
  %source120 = load i64, ptr %field119, align 8, !dbg !224
  %self121 = load ptr, ptr %self, align 8, !dbg !224
  %v.i64122 = ptrtoint ptr %self121 to i64, !dbg !224
  %s.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !224
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 2, !dbg !224
  %pos125 = load i64, ptr %field124, align 8, !dbg !224
  %call126 = call ptr @slice(i64 %source120, i64 %pos, i64 %pos125), !dbg !224
  %r.nat127 = ptrtoint ptr %call126 to i64, !dbg !224
  %lit128 = alloca i64, align 8, !dbg !224
  store i64 %r.nat127, ptr %lit128, align 8, !dbg !224
    #dbg_declare(ptr %lit128, !187, !DIExpression(), !225)
  %self129 = load ptr, ptr %self, align 8, !dbg !220
  %v.i64130 = ptrtoint ptr %self129 to i64, !dbg !220
  %etag131 = call i64 @TokenKind.MultiLineRawStringLit(), !dbg !220
  %start_pos132 = load i64, ptr %start_pos, align 8, !dbg !220
  %a.ptr133 = inttoptr i64 %v.i64130 to ptr, !dbg !220
  %a.ptr134 = inttoptr i64 %etag131 to ptr, !dbg !220
  %a.ptr135 = inttoptr i64 %r.nat127 to ptr, !dbg !220
  %a.ptr136 = inttoptr i64 %start_pos132 to ptr, !dbg !220
  %call137 = call i64 @Lexer.make_token(ptr %a.ptr133, ptr %a.ptr134, ptr %a.ptr135, ptr %a.ptr136), !dbg !220
  ret i64 %call137, !dbg !220

and.rhs45:                                        ; preds = %while.body
  %self47 = load ptr, ptr %self, align 8, !dbg !219
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !219
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !219
  %call50 = call i32 @Lexer.peek(ptr %a.ptr49), !dbg !219
  %p.nat51 = sext i32 %call50 to i64, !dbg !219
  %eq52 = icmp eq i64 %p.nat51, 34, !dbg !219
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !219
  %and.r54 = trunc i64 %eq.i6453 to i1, !dbg !219
  br label %and.merge46, !dbg !219

and.merge46:                                      ; preds = %and.rhs45, %while.body
  %and55 = phi i64 [ 0, %while.body ], [ %eq.i6453, %and.rhs45 ], !dbg !219
  %and.l56 = trunc i64 %and55 to i1, !dbg !219
  br i1 %and.l56, label %and.rhs57, label %and.merge58, !dbg !219

and.rhs57:                                        ; preds = %and.merge46
  %self59 = load ptr, ptr %self, align 8, !dbg !219
  %v.i6460 = ptrtoint ptr %self59 to i64, !dbg !219
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !219
  %call62 = call i32 @Lexer.peek2(ptr %a.ptr61), !dbg !219
  %p.nat63 = sext i32 %call62 to i64, !dbg !219
  %eq64 = icmp eq i64 %p.nat63, 34, !dbg !219
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !219
  %and.r66 = trunc i64 %eq.i6465 to i1, !dbg !219
  br label %and.merge58, !dbg !219

and.merge58:                                      ; preds = %and.rhs57, %and.merge46
  %and67 = phi i64 [ 0, %and.merge46 ], [ %eq.i6465, %and.rhs57 ], !dbg !219
  %cond68 = trunc i64 %and67 to i1, !dbg !219
  br i1 %cond68, label %then69, label %else70, !dbg !219

then69:                                           ; preds = %and.merge58
  %self72 = load ptr, ptr %self, align 8, !dbg !226
  %v.i6473 = ptrtoint ptr %self72 to i64, !dbg !226
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !226
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !226
  %source = load i64, ptr %field75, align 8, !dbg !226
  %self76 = load ptr, ptr %self, align 8, !dbg !226
  %v.i6477 = ptrtoint ptr %self76 to i64, !dbg !226
  %s.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !226
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !226
  %pos80 = load i64, ptr %field79, align 8, !dbg !226
  %call81 = call ptr @slice(i64 %source, i64 %pos, i64 %pos80), !dbg !226
  %r.nat = ptrtoint ptr %call81 to i64, !dbg !226
  %lit = alloca i64, align 8, !dbg !226
  store i64 %r.nat, ptr %lit, align 8, !dbg !226
    #dbg_declare(ptr %lit, !186, !DIExpression(), !227)
  %self82 = load ptr, ptr %self, align 8, !dbg !226
  %v.i6483 = ptrtoint ptr %self82 to i64, !dbg !226
  %a.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !226
  call void @Lexer.advance(ptr %a.ptr84), !dbg !226
  %self85 = load ptr, ptr %self, align 8, !dbg !226
  %v.i6486 = ptrtoint ptr %self85 to i64, !dbg !226
  %a.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !226
  call void @Lexer.advance(ptr %a.ptr87), !dbg !226
  %self88 = load ptr, ptr %self, align 8, !dbg !226
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !226
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !226
  call void @Lexer.advance(ptr %a.ptr90), !dbg !226
  %self91 = load ptr, ptr %self, align 8, !dbg !228
  %v.i6492 = ptrtoint ptr %self91 to i64, !dbg !228
  %etag = call i64 @TokenKind.MultiLineRawStringLit(), !dbg !228
  %start_pos93 = load i64, ptr %start_pos, align 8, !dbg !228
  %a.ptr94 = inttoptr i64 %v.i6492 to ptr, !dbg !228
  %a.ptr95 = inttoptr i64 %etag to ptr, !dbg !228
  %a.ptr96 = inttoptr i64 %r.nat to ptr, !dbg !228
  %a.ptr97 = inttoptr i64 %start_pos93 to ptr, !dbg !228
  %call98 = call i64 @Lexer.make_token(ptr %a.ptr94, ptr %a.ptr95, ptr %a.ptr96, ptr %a.ptr97), !dbg !228
  ret i64 %call98, !dbg !228

else70:                                           ; preds = %and.merge58
  br label %merge71, !dbg !228

merge71:                                          ; preds = %else70
  %self99 = load ptr, ptr %self, align 8, !dbg !228
  %v.i64100 = ptrtoint ptr %self99 to i64, !dbg !228
  %s.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !228
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 4, !dbg !228
  %ch103 = load i64, ptr %field102, align 8, !dbg !228
  %eq104 = icmp eq i64 %ch103, 10, !dbg !228
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !228
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !228
  br i1 %cond106, label %then107, label %else108, !dbg !228

then107:                                          ; preds = %merge71
  %self110 = load ptr, ptr %self, align 8, !dbg !228
  %v.i64111 = ptrtoint ptr %self110 to i64, !dbg !228
  %a.ptr112 = inttoptr i64 %v.i64111 to ptr, !dbg !228
  call void @Lexer.consume_newline(ptr %a.ptr112), !dbg !228
  br label %merge109, !dbg !228

else108:                                          ; preds = %merge71
  %self113 = load ptr, ptr %self, align 8, !dbg !228
  %v.i64114 = ptrtoint ptr %self113 to i64, !dbg !228
  %a.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !228
  call void @Lexer.advance(ptr %a.ptr115), !dbg !228
  br label %merge109, !dbg !228

merge109:                                         ; preds = %else108, %then107
  %ifval = phi i64 [ 0, %then107 ], [ 0, %else108 ], !dbg !228
  br label %while.cond, !dbg !228

while.cond147:                                    ; preds = %while.body148, %merge
  %self150 = load ptr, ptr %self, align 8, !dbg !223
  %v.i64151 = ptrtoint ptr %self150 to i64, !dbg !223
  %s.ptr152 = inttoptr i64 %v.i64151 to ptr, !dbg !223
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 4, !dbg !223
  %ch154 = load i64, ptr %field153, align 8, !dbg !223
  %ne155 = icmp ne i64 %ch154, 34, !dbg !223
  %ne.i64156 = zext i1 %ne155 to i64, !dbg !223
  %and.l157 = trunc i64 %ne.i64156 to i1, !dbg !223
  br i1 %and.l157, label %and.rhs158, label %and.merge159, !dbg !223

while.body148:                                    ; preds = %and.merge171
  %self182 = load ptr, ptr %self, align 8, !dbg !223
  %v.i64183 = ptrtoint ptr %self182 to i64, !dbg !223
  %a.ptr184 = inttoptr i64 %v.i64183 to ptr, !dbg !223
  call void @Lexer.advance(ptr %a.ptr184), !dbg !223
  br label %while.cond147, !dbg !223

while.end149:                                     ; preds = %and.merge171
  %self185 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64186 = ptrtoint ptr %self185 to i64, !dbg !229
  %s.ptr187 = inttoptr i64 %v.i64186 to ptr, !dbg !229
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 0, !dbg !229
  %source189 = load i64, ptr %field188, align 8, !dbg !229
  %self190 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64191 = ptrtoint ptr %self190 to i64, !dbg !229
  %s.ptr192 = inttoptr i64 %v.i64191 to ptr, !dbg !229
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 2, !dbg !229
  %pos194 = load i64, ptr %field193, align 8, !dbg !229
  %call195 = call ptr @slice(i64 %source189, i64 %pos145, i64 %pos194), !dbg !229
  %r.nat196 = ptrtoint ptr %call195 to i64, !dbg !229
  %lit197 = alloca i64, align 8, !dbg !229
  store i64 %r.nat196, ptr %lit197, align 8, !dbg !229
    #dbg_declare(ptr %lit197, !189, !DIExpression(), !230)
  %self198 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64199 = ptrtoint ptr %self198 to i64, !dbg !229
  %s.ptr200 = inttoptr i64 %v.i64199 to ptr, !dbg !229
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr200, i32 0, i32 4, !dbg !229
  %ch202 = load i64, ptr %field201, align 8, !dbg !229
  %eq203 = icmp eq i64 %ch202, 34, !dbg !229
  %eq.i64204 = zext i1 %eq203 to i64, !dbg !229
  %cond205 = trunc i64 %eq.i64204 to i1, !dbg !229
  br i1 %cond205, label %then206, label %else207, !dbg !229

and.rhs158:                                       ; preds = %while.cond147
  %self160 = load ptr, ptr %self, align 8, !dbg !223
  %v.i64161 = ptrtoint ptr %self160 to i64, !dbg !223
  %s.ptr162 = inttoptr i64 %v.i64161 to ptr, !dbg !223
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 4, !dbg !223
  %ch164 = load i64, ptr %field163, align 8, !dbg !223
  %ne165 = icmp ne i64 %ch164, -1, !dbg !223
  %ne.i64166 = zext i1 %ne165 to i64, !dbg !223
  %and.r167 = trunc i64 %ne.i64166 to i1, !dbg !223
  br label %and.merge159, !dbg !223

and.merge159:                                     ; preds = %and.rhs158, %while.cond147
  %and168 = phi i64 [ 0, %while.cond147 ], [ %ne.i64166, %and.rhs158 ], !dbg !223
  %and.l169 = trunc i64 %and168 to i1, !dbg !223
  br i1 %and.l169, label %and.rhs170, label %and.merge171, !dbg !223

and.rhs170:                                       ; preds = %and.merge159
  %self172 = load ptr, ptr %self, align 8, !dbg !223
  %v.i64173 = ptrtoint ptr %self172 to i64, !dbg !223
  %s.ptr174 = inttoptr i64 %v.i64173 to ptr, !dbg !223
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr174, i32 0, i32 4, !dbg !223
  %ch176 = load i64, ptr %field175, align 8, !dbg !223
  %ne177 = icmp ne i64 %ch176, 10, !dbg !223
  %ne.i64178 = zext i1 %ne177 to i64, !dbg !223
  %and.r179 = trunc i64 %ne.i64178 to i1, !dbg !223
  br label %and.merge171, !dbg !223

and.merge171:                                     ; preds = %and.rhs170, %and.merge159
  %and180 = phi i64 [ 0, %and.merge159 ], [ %ne.i64178, %and.rhs170 ], !dbg !223
  %cond181 = trunc i64 %and180 to i1, !dbg !223
  br i1 %cond181, label %while.body148, label %while.end149, !dbg !223

then206:                                          ; preds = %while.end149
  %self209 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64210 = ptrtoint ptr %self209 to i64, !dbg !229
  %a.ptr211 = inttoptr i64 %v.i64210 to ptr, !dbg !229
  call void @Lexer.advance(ptr %a.ptr211), !dbg !229
  br label %merge208, !dbg !229

else207:                                          ; preds = %while.end149
  br label %merge208, !dbg !229

merge208:                                         ; preds = %else207, %then206
  %ifval212 = phi i64 [ 0, %then206 ], [ 0, %else207 ], !dbg !229
  %self213 = load ptr, ptr %self, align 8, !dbg !182
  %v.i64214 = ptrtoint ptr %self213 to i64, !dbg !182
  %etag215 = call i64 @TokenKind.RawStringLit(), !dbg !182
  %start_pos216 = load i64, ptr %start_pos, align 8, !dbg !182
  %a.ptr217 = inttoptr i64 %v.i64214 to ptr, !dbg !182
  %a.ptr218 = inttoptr i64 %etag215 to ptr, !dbg !182
  %a.ptr219 = inttoptr i64 %r.nat196 to ptr, !dbg !182
  %a.ptr220 = inttoptr i64 %start_pos216 to ptr, !dbg !182
  %call221 = call i64 @Lexer.make_token(ptr %a.ptr217, ptr %a.ptr218, ptr %a.ptr219, ptr %a.ptr220), !dbg !182
  ret i64 %call221, !dbg !182
}

declare ptr @slice(ptr, i64, i64)

declare i64 @ends_stmt(i64)

define internal i1 @is_ident_cont(i32 %0) !dbg !231 {
entry:
  %ch = alloca i64, align 8, !dbg !209
  %p.nat = sext i32 %0 to i64, !dbg !209
  store i64 %p.nat, ptr %ch, align 8, !dbg !209
  %ch1 = load i64, ptr %ch, align 8, !dbg !232
  %a.i32 = trunc i64 %ch1 to i32, !dbg !232
  %call = call i1 @is_ident_start(i32 %a.i32), !dbg !232
  %p.nat2 = zext i1 %call to i64, !dbg !232
  %or.l = trunc i64 %p.nat2 to i1, !dbg !232
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !232

or.rhs:                                           ; preds = %entry
  %ch3 = load i64, ptr %ch, align 8, !dbg !232
  %a.i324 = trunc i64 %ch3 to i32, !dbg !232
  %call5 = call i1 @is_digit(i32 %a.i324), !dbg !232
  %p.nat6 = zext i1 %call5 to i64, !dbg !232
  br label %or.merge, !dbg !232

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat6, %or.rhs ], !dbg !232
  %r.i1 = trunc i64 %or to i1, !dbg !232
  ret i1 %r.i1, !dbg !232
}

declare i64 @keyword_lookup(i64)

declare i64 @TokenKind.StringLit()

declare i64 @TokenKind.MultiLineRawStringLit()

declare i64 @TokenKind.RawStringLit()

define internal i1 @is_hex_digit(i32 %0) !dbg !208 {
entry:
  %ch = alloca i64, align 8, !dbg !181
  %p.nat = sext i32 %0 to i64, !dbg !181
  store i64 %p.nat, ptr %ch, align 8, !dbg !181
  %ch1 = load i64, ptr %ch, align 8, !dbg !207
  %a.i32 = trunc i64 %ch1 to i32, !dbg !207
  %call = call i1 @is_digit(i32 %a.i32), !dbg !207
  %p.nat2 = zext i1 %call to i64, !dbg !207
  %or.l = trunc i64 %p.nat2 to i1, !dbg !207
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !207

or.rhs:                                           ; preds = %entry
  %ch3 = load i64, ptr %ch, align 8, !dbg !207
  %ge = icmp sge i64 %ch3, 97, !dbg !207
  %ge.i64 = zext i1 %ge to i64, !dbg !207
  %and.l = trunc i64 %ge.i64 to i1, !dbg !207
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !207

or.merge:                                         ; preds = %and.merge, %entry
  %or = phi i64 [ 1, %entry ], [ %and, %and.merge ], !dbg !207
  %or.l5 = trunc i64 %or to i1, !dbg !207
  br i1 %or.l5, label %or.merge7, label %or.rhs6, !dbg !207

and.rhs:                                          ; preds = %or.rhs
  %ch4 = load i64, ptr %ch, align 8, !dbg !207
  %le = icmp sle i64 %ch4, 102, !dbg !207
  %le.i64 = zext i1 %le to i64, !dbg !207
  %and.r = trunc i64 %le.i64 to i1, !dbg !207
  br label %and.merge, !dbg !207

and.merge:                                        ; preds = %and.rhs, %or.rhs
  %and = phi i64 [ 0, %or.rhs ], [ %le.i64, %and.rhs ], !dbg !207
  br label %or.merge, !dbg !207

or.rhs6:                                          ; preds = %or.merge
  %ch8 = load i64, ptr %ch, align 8, !dbg !207
  %ge9 = icmp sge i64 %ch8, 65, !dbg !207
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !207
  %and.l11 = trunc i64 %ge.i6410 to i1, !dbg !207
  br i1 %and.l11, label %and.rhs12, label %and.merge13, !dbg !207

or.merge7:                                        ; preds = %and.merge13, %or.merge
  %or19 = phi i64 [ 1, %or.merge ], [ %and18, %and.merge13 ], !dbg !207
  %r.i1 = trunc i64 %or19 to i1, !dbg !207
  ret i1 %r.i1, !dbg !207

and.rhs12:                                        ; preds = %or.rhs6
  %ch14 = load i64, ptr %ch, align 8, !dbg !207
  %le15 = icmp sle i64 %ch14, 70, !dbg !207
  %le.i6416 = zext i1 %le15 to i64, !dbg !207
  %and.r17 = trunc i64 %le.i6416 to i1, !dbg !207
  br label %and.merge13, !dbg !207

and.merge13:                                      ; preds = %and.rhs12, %or.rhs6
  %and18 = phi i64 [ 0, %or.rhs6 ], [ %le.i6416, %and.rhs12 ], !dbg !207
  br label %or.merge7, !dbg !207
}

declare i64 @TokenKind.IntLit()

declare i64 @TokenKind.FloatLit()

declare ptr @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/lexer/lexer.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lexer.new", linkageName: "Lexer.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "l", scope: !2, file: !1, line: 19, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 19, column: 9, scope: !2)
!9 = !DILocation(line: 19, scope: !2)
!10 = !DILocation(line: 30, column: 9, scope: !2)
!11 = distinct !DISubprogram(name: "Lexer.advance", linkageName: "Lexer.advance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 35, column: 21, scope: !11)
!13 = !DILocation(line: 36, column: 22, scope: !11)
!14 = !DILocation(line: 37, column: 22, scope: !11)
!15 = !DILocation(line: 38, column: 13, scope: !11)
!16 = !DILocation(line: 40, column: 17, scope: !11)
!17 = !DILocation(line: 41, column: 18, scope: !11)
!18 = !DILocation(line: 42, column: 23, scope: !11)
!19 = !DILocation(line: 43, column: 18, scope: !11)
!20 = distinct !DISubprogram(name: "Lexer.peek", linkageName: "Lexer.peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 48, column: 13, scope: !20)
!22 = !DILocation(line: 50, column: 9, scope: !20)
!23 = distinct !DISubprogram(name: "Lexer.peek2", linkageName: "Lexer.peek2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25}
!25 = !DILocalVariable(name: "p", scope: !23, file: !1, line: 54, type: !7)
!26 = !DILocation(line: 54, column: 9, scope: !23)
!27 = !DILocation(line: 54, scope: !23)
!28 = !DILocation(line: 56, column: 13, scope: !23)
!29 = !DILocation(line: 58, column: 9, scope: !23)
!30 = distinct !DISubprogram(name: "Lexer.cur_pos", linkageName: "Lexer.cur_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 62, column: 9, scope: !30)
!32 = distinct !DISubprogram(name: "Lexer.make_token", linkageName: "Lexer.make_token", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 66, column: 9, scope: !32)
!34 = distinct !DISubprogram(name: "Lexer.tokenize", linkageName: "Lexer.tokenize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37}
!36 = !DILocalVariable(name: "tokens", scope: !34, file: !1, line: 70, type: !7)
!37 = !DILocalVariable(name: "t", scope: !34, file: !1, line: 72, type: !7)
!38 = !DILocation(line: 70, column: 9, scope: !34)
!39 = !DILocation(line: 70, scope: !34)
!40 = !DILocation(line: 71, column: 9, scope: !34)
!41 = !DILocation(line: 72, column: 13, scope: !34)
!42 = !DILocation(line: 72, scope: !34)
!43 = !DILocation(line: 78, column: 9, scope: !34)
!44 = !DILocation(line: 75, column: 17, scope: !34)
!45 = distinct !DISubprogram(name: "Lexer.next_token", linkageName: "Lexer.next_token", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49}
!47 = !DILocalVariable(name: "pos", scope: !45, file: !1, line: 83, type: !7)
!48 = !DILocalVariable(name: "tok", scope: !45, file: !1, line: 104, type: !7)
!49 = !DILocalVariable(name: "lex", scope: !45, file: !1, line: 335, type: !7)
!50 = !DILocation(line: 83, column: 9, scope: !45)
!51 = !DILocation(line: 83, scope: !45)
!52 = !DILocation(line: 93, column: 13, scope: !45)
!53 = !DILocation(line: 88, column: 32, scope: !45)
!54 = !DILocation(line: 90, column: 17, scope: !45)
!55 = !DILocation(line: 101, column: 13, scope: !45)
!56 = !DILocation(line: 104, column: 9, scope: !45)
!57 = !DILocation(line: 104, scope: !45)
!58 = !DILocation(line: 98, column: 32, scope: !45)
!59 = !DILocation(line: 99, column: 17, scope: !45)
!60 = !DILocation(line: 107, column: 17, scope: !45)
!61 = !DILocation(line: 340, column: 17, scope: !45)
!62 = !DILocation(line: 344, column: 24, scope: !45)
!63 = !DILocation(line: 345, column: 9, scope: !45)
!64 = !DILocation(line: 110, column: 17, scope: !45)
!65 = !DILocation(line: 113, column: 17, scope: !45)
!66 = !DILocation(line: 116, column: 17, scope: !45)
!67 = !DILocation(line: 119, column: 17, scope: !45)
!68 = !DILocation(line: 122, column: 17, scope: !45)
!69 = !DILocation(line: 125, column: 17, scope: !45)
!70 = !DILocation(line: 128, column: 17, scope: !45)
!71 = !DILocation(line: 131, column: 17, scope: !45)
!72 = !DILocation(line: 134, column: 17, scope: !45)
!73 = !DILocation(line: 152, column: 21, scope: !45)
!74 = !DILocation(line: 141, column: 25, scope: !45)
!75 = !DILocation(line: 148, column: 25, scope: !45)
!76 = !DILocation(line: 145, column: 25, scope: !45)
!77 = !DILocation(line: 165, column: 21, scope: !45)
!78 = !DILocation(line: 158, column: 21, scope: !45)
!79 = !DILocation(line: 162, column: 21, scope: !45)
!80 = !DILocation(line: 174, column: 21, scope: !45)
!81 = !DILocation(line: 171, column: 21, scope: !45)
!82 = !DILocation(line: 193, column: 21, scope: !45)
!83 = !DILocation(line: 180, column: 21, scope: !45)
!84 = !DILocation(line: 186, column: 25, scope: !45)
!85 = !DILocation(line: 189, column: 25, scope: !45)
!86 = !DILocation(line: 212, column: 21, scope: !45)
!87 = !DILocation(line: 199, column: 21, scope: !45)
!88 = !DILocation(line: 205, column: 25, scope: !45)
!89 = !DILocation(line: 208, column: 25, scope: !45)
!90 = !DILocation(line: 229, column: 21, scope: !45)
!91 = !DILocation(line: 218, column: 21, scope: !45)
!92 = !DILocation(line: 222, column: 21, scope: !45)
!93 = !DILocation(line: 226, column: 21, scope: !45)
!94 = !DILocation(line: 250, column: 21, scope: !45)
!95 = !DILocation(line: 235, column: 21, scope: !45)
!96 = !DILocation(line: 239, column: 21, scope: !45)
!97 = !DILocation(line: 243, column: 21, scope: !45)
!98 = !DILocation(line: 247, column: 21, scope: !45)
!99 = !DILocation(line: 267, column: 21, scope: !45)
!100 = !DILocation(line: 256, column: 21, scope: !45)
!101 = !DILocation(line: 260, column: 21, scope: !45)
!102 = !DILocation(line: 264, column: 21, scope: !45)
!103 = !DILocation(line: 276, column: 21, scope: !45)
!104 = !DILocation(line: 273, column: 21, scope: !45)
!105 = !DILocation(line: 285, column: 21, scope: !45)
!106 = !DILocation(line: 282, column: 21, scope: !45)
!107 = !DILocation(line: 294, column: 21, scope: !45)
!108 = !DILocation(line: 291, column: 21, scope: !45)
!109 = !DILocation(line: 303, column: 21, scope: !45)
!110 = !DILocation(line: 300, column: 21, scope: !45)
!111 = !DILocation(line: 312, column: 21, scope: !45)
!112 = !DILocation(line: 309, column: 21, scope: !45)
!113 = !DILocation(line: 321, column: 21, scope: !45)
!114 = !DILocation(line: 318, column: 21, scope: !45)
!115 = !DILocation(line: 325, column: 17, scope: !45)
!116 = !DILocation(line: 328, column: 17, scope: !45)
!117 = !DILocation(line: 330, column: 17, scope: !45)
!118 = !DILocation(line: 332, column: 17, scope: !45)
!119 = !DILocation(line: 334, column: 17, scope: !45)
!120 = !DILocation(line: 335, column: 13, scope: !45)
!121 = !DILocation(line: 335, scope: !45)
!122 = !DILocation(line: 337, column: 21, scope: !45)
!123 = distinct !DISubprogram(name: "Lexer.skip_whitespace_and_comments", linkageName: "Lexer.skip_whitespace_and_comments", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "depth", scope: !123, file: !1, line: 368, type: !7)
!126 = !DILocation(line: 351, column: 18, scope: !127)
!127 = distinct !DISubprogram(name: "Lexer.consume_newline", linkageName: "Lexer.consume_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = !DILocation(line: 355, column: 9, scope: !123)
!129 = !DILocation(line: 356, column: 13, scope: !123)
!130 = !DILocation(line: 386, column: 13, scope: !123)
!131 = !DILocation(line: 360, column: 17, scope: !123)
!132 = !DILocation(line: 363, column: 17, scope: !123)
!133 = !DILocation(line: 368, column: 17, scope: !123)
!134 = !DILocation(line: 368, scope: !123)
!135 = !DILocation(line: 369, column: 17, scope: !123)
!136 = !DILocation(line: 384, column: 17, scope: !123)
!137 = !DILocation(line: 373, column: 31, scope: !123)
!138 = !DILocation(line: 377, column: 31, scope: !123)
!139 = !DILocation(line: 350, column: 19, scope: !127)
!140 = distinct !DISubprogram(name: "Lexer.scan_char_literal", linkageName: "Lexer.scan_char_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143}
!142 = !DILocalVariable(name: "val", scope: !140, file: !1, line: 509, type: !7)
!143 = !DILocalVariable(name: "val_str", scope: !140, file: !1, line: 528, type: !7)
!144 = !DILocation(line: 500, column: 9, scope: !145)
!145 = distinct !DISubprogram(name: "Lexer.scan_number", linkageName: "Lexer.scan_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149}
!147 = !DILocalVariable(name: "start", scope: !145, file: !1, line: 452, type: !7)
!148 = !DILocalVariable(name: "is_float", scope: !145, file: !1, line: 453, type: !7)
!149 = !DILocalVariable(name: "lit", scope: !145, file: !1, line: 496, type: !7)
!150 = !DILocation(line: 509, column: 9, scope: !140)
!151 = !DILocation(line: 509, scope: !140)
!152 = !DILocation(line: 519, column: 24, scope: !140)
!153 = !DILocation(line: 522, column: 17, scope: !140)
!154 = !DILocation(line: 512, column: 36, scope: !140)
!155 = !DILocation(line: 513, column: 42, scope: !140)
!156 = !DILocation(line: 514, column: 42, scope: !140)
!157 = !DILocation(line: 515, column: 42, scope: !140)
!158 = !DILocation(line: 516, column: 41, scope: !140)
!159 = !DILocation(line: 517, column: 41, scope: !140)
!160 = !DILocation(line: 518, column: 41, scope: !140)
!161 = !DILocation(line: 528, column: 9, scope: !140)
!162 = !DILocation(line: 528, scope: !140)
!163 = !DILocation(line: 529, column: 9, scope: !140)
!164 = distinct !DISubprogram(name: "Lexer.scan_string", linkageName: "Lexer.scan_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167}
!166 = !DILocalVariable(name: "start", scope: !164, file: !1, line: 402, type: !7)
!167 = !DILocalVariable(name: "lit", scope: !164, file: !1, line: 409, type: !7)
!168 = !DILocation(line: 397, column: 9, scope: !169)
!169 = distinct !DISubprogram(name: "Lexer.scan_ident", linkageName: "Lexer.scan_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172, !173}
!171 = !DILocalVariable(name: "start", scope: !169, file: !1, line: 391, type: !7)
!172 = !DILocalVariable(name: "lit", scope: !169, file: !1, line: 395, type: !7)
!173 = !DILocalVariable(name: "kind", scope: !169, file: !1, line: 396, type: !7)
!174 = !DILocation(line: 402, column: 9, scope: !164)
!175 = !DILocation(line: 402, scope: !164)
!176 = !DILocation(line: 403, column: 9, scope: !164)
!177 = !DILocation(line: 409, column: 9, scope: !164)
!178 = !DILocation(line: 409, scope: !164)
!179 = !DILocation(line: 413, column: 9, scope: !164)
!180 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!181 = !DILocation(line: 534, column: 5, scope: !180)
!182 = !DILocation(line: 448, column: 9, scope: !183)
!183 = distinct !DISubprogram(name: "Lexer.scan_raw_string", linkageName: "Lexer.scan_raw_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185, !186, !187, !188, !189}
!185 = !DILocalVariable(name: "start", scope: !183, file: !1, line: 421, type: !7)
!186 = !DILocalVariable(name: "lit", scope: !183, file: !1, line: 424, type: !7)
!187 = !DILocalVariable(name: "lit", scope: !183, file: !1, line: 436, type: !7)
!188 = !DILocalVariable(name: "start", scope: !183, file: !1, line: 440, type: !7)
!189 = !DILocalVariable(name: "lit", scope: !183, file: !1, line: 444, type: !7)
!190 = !DILocation(line: 452, column: 9, scope: !145)
!191 = !DILocation(line: 452, scope: !145)
!192 = !DILocation(line: 453, column: 9, scope: !145)
!193 = !DILocation(line: 453, scope: !145)
!194 = !DILocation(line: 458, column: 13, scope: !145)
!195 = !DILocation(line: 461, column: 13, scope: !145)
!196 = !DILocation(line: 467, column: 13, scope: !145)
!197 = !DILocation(line: 470, column: 13, scope: !145)
!198 = !DILocation(line: 473, column: 9, scope: !145)
!199 = !DILocation(line: 478, column: 22, scope: !145)
!200 = !DILocation(line: 480, column: 13, scope: !145)
!201 = !DILocation(line: 486, column: 22, scope: !145)
!202 = !DILocation(line: 491, column: 13, scope: !145)
!203 = !DILocation(line: 496, column: 9, scope: !145)
!204 = !DILocation(line: 496, scope: !145)
!205 = !DILocation(line: 498, column: 13, scope: !145)
!206 = distinct !DISubprogram(name: "is_ident_start", linkageName: "is_ident_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!207 = !DILocation(line: 538, column: 5, scope: !208)
!208 = distinct !DISubprogram(name: "is_hex_digit", linkageName: "is_hex_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = !DILocation(line: 542, column: 5, scope: !206)
!210 = !DILocation(line: 391, column: 9, scope: !169)
!211 = !DILocation(line: 391, scope: !169)
!212 = !DILocation(line: 392, column: 9, scope: !169)
!213 = !DILocation(line: 395, column: 9, scope: !169)
!214 = !DILocation(line: 395, scope: !169)
!215 = !DILocation(line: 396, column: 9, scope: !169)
!216 = !DILocation(line: 396, scope: !169)
!217 = !DILocation(line: 421, column: 13, scope: !183)
!218 = !DILocation(line: 421, scope: !183)
!219 = !DILocation(line: 422, column: 13, scope: !183)
!220 = !DILocation(line: 437, column: 13, scope: !183)
!221 = !DILocation(line: 440, column: 9, scope: !183)
!222 = !DILocation(line: 440, scope: !183)
!223 = !DILocation(line: 441, column: 9, scope: !183)
!224 = !DILocation(line: 436, column: 13, scope: !183)
!225 = !DILocation(line: 436, scope: !183)
!226 = !DILocation(line: 424, column: 21, scope: !183)
!227 = !DILocation(line: 424, scope: !183)
!228 = !DILocation(line: 428, column: 21, scope: !183)
!229 = !DILocation(line: 444, column: 9, scope: !183)
!230 = !DILocation(line: 444, scope: !183)
!231 = distinct !DISubprogram(name: "is_ident_cont", linkageName: "is_ident_cont", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!232 = !DILocation(line: 546, column: 5, scope: !231)
