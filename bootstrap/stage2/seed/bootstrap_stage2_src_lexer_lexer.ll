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
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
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
@.vstr.48 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"vela: error: '&&' is not a Vela operator; use 'and' instead\00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"&&\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"&=\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"|=\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"^=\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"??\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>

declare i64 @eprintln(i64)

define i64 @Lexer.__field_get_source(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %source = load i64, ptr %f.ptr, align 8
  ret i64 %source
}

define i64 @Lexer.__field_set_source(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_filename(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %filename = load i64, ptr %f.ptr, align 8
  ret i64 %filename
}

define i64 @Lexer.__field_set_filename(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @Lexer.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_read_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %read_pos = load i64, ptr %f.ptr, align 8
  ret i64 %read_pos
}

define i64 @Lexer.__field_set_read_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_ch(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %ch = load i64, ptr %f.ptr, align 8
  ret i64 %ch
}

define i64 @Lexer.__field_set_ch(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Lexer.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %col = load i64, ptr %f.ptr, align 8
  ret i64 %col
}

define i64 @Lexer.__field_set_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.__field_get_prev_ends(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %prev_ends = load i64, ptr %f.ptr, align 8
  ret i64 %prev_ends
}

define i64 @Lexer.__field_set_prev_ends(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lexer.new(i64 %0, i64 %1) !dbg !2 {
entry:
  %source = alloca i64, align 8
  store i64 %0, ptr %source, align 8
  %filename = alloca i64, align 8
  store i64 %1, ptr %filename, align 8
  %l = alloca i64, align 8, !dbg !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !8
  %source1 = load i64, ptr %source, align 8, !dbg !8, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !8
  store i64 %source1, ptr %field, align 8, !dbg !8
  %filename2 = load i64, ptr %filename, align 8, !dbg !8, !tbaa !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !8
  store i64 %filename2, ptr %field3, align 8, !dbg !8
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !8
  store i64 0, ptr %field4, align 8, !dbg !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !8
  store i64 0, ptr %field5, align 8, !dbg !8
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !8
  store i64 -1, ptr %field6, align 8, !dbg !8
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !8
  store i64 1, ptr %field7, align 8, !dbg !8
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !8
  store i64 0, ptr %field8, align 8, !dbg !8
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !8
  store i64 0, ptr %field9, align 8, !dbg !8
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !8
  store i64 %struct.i64, ptr %l, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %l, !6, !DIExpression(), !13)
  %l10 = load i64, ptr %l, align 8, !dbg !8, !tbaa !9
  %call = call i64 @Lexer.advance(i64 %l10), !dbg !8
  %l11 = load i64, ptr %l, align 8, !dbg !14, !tbaa !9
  ret i64 %l11, !dbg !14
}

declare noalias ptr @malloc(i32)

define i64 @Lexer.advance(i64 %0) !dbg !15 {
entry:
  %self = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %self, align 8, !dbg !14
  %self1 = load i64, ptr %self, align 8, !dbg !14, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !14
  %read_pos = load i64, ptr %field, align 8, !dbg !14
  %self2 = load i64, ptr %self, align 8, !dbg !14, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !14
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !14
  %source = load i64, ptr %field4, align 8, !dbg !14
  %call = call i64 @strlen(i64 %source), !dbg !14
  %ge = icmp sge i64 %read_pos, %call, !dbg !14
  %ge.i64 = zext i1 %ge to i64, !dbg !14
  %cond = trunc i64 %ge.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !16, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !16
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !16
  store i64 -1, ptr %field7, align 8, !dbg !16
  %self8 = load i64, ptr %self, align 8, !dbg !17, !tbaa !9
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !17
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !17
  %source11 = load i64, ptr %field10, align 8, !dbg !17
  %call12 = call i64 @strlen(i64 %source11), !dbg !17
  %self13 = load i64, ptr %self, align 8, !dbg !17, !tbaa !9
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !17
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !17
  store i64 %call12, ptr %field15, align 8, !dbg !17
  %self16 = load i64, ptr %self, align 8, !dbg !18, !tbaa !9
  %s.ptr17 = inttoptr i64 %self16 to ptr, !dbg !18
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 6, !dbg !18
  %fcur = load i64, ptr %field18, align 8, !dbg !18
  %addaug = add i64 %fcur, 1, !dbg !18
  store i64 %addaug, ptr %field18, align 8, !dbg !18
  ret i64 0, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %self19 = load i64, ptr %self, align 8, !dbg !20, !tbaa !9
  %s.ptr20 = inttoptr i64 %self19 to ptr, !dbg !20
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !20
  %source22 = load i64, ptr %field21, align 8, !dbg !20
  %self23 = load i64, ptr %self, align 8, !dbg !20, !tbaa !9
  %s.ptr24 = inttoptr i64 %self23 to ptr, !dbg !20
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !20
  %read_pos26 = load i64, ptr %field25, align 8, !dbg !20
  %call27 = call i64 @byte_at(i64 %source22, i64 %read_pos26), !dbg !20
  %self28 = load i64, ptr %self, align 8, !dbg !20, !tbaa !9
  %s.ptr29 = inttoptr i64 %self28 to ptr, !dbg !20
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !20
  store i64 %call27, ptr %field30, align 8, !dbg !20
  %self31 = load i64, ptr %self, align 8, !dbg !21, !tbaa !9
  %s.ptr32 = inttoptr i64 %self31 to ptr, !dbg !21
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !21
  %read_pos34 = load i64, ptr %field33, align 8, !dbg !21
  %self35 = load i64, ptr %self, align 8, !dbg !21, !tbaa !9
  %s.ptr36 = inttoptr i64 %self35 to ptr, !dbg !21
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !21
  store i64 %read_pos34, ptr %field37, align 8, !dbg !21
  %self38 = load i64, ptr %self, align 8, !dbg !22, !tbaa !9
  %s.ptr39 = inttoptr i64 %self38 to ptr, !dbg !22
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 3, !dbg !22
  %fcur41 = load i64, ptr %field40, align 8, !dbg !22
  %addaug42 = add i64 %fcur41, 1, !dbg !22
  store i64 %addaug42, ptr %field40, align 8, !dbg !22
  %self43 = load i64, ptr %self, align 8, !dbg !23, !tbaa !9
  %s.ptr44 = inttoptr i64 %self43 to ptr, !dbg !23
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 6, !dbg !23
  %fcur46 = load i64, ptr %field45, align 8, !dbg !23
  %addaug47 = add i64 %fcur46, 1, !dbg !23
  store i64 %addaug47, ptr %field45, align 8, !dbg !23
  ret i64 1, !dbg !23
}

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define i64 @Lexer.peek(i64 %0) !dbg !24 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %self1 = load i64, ptr %self, align 8, !dbg !23, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !23
  %read_pos = load i64, ptr %field, align 8, !dbg !23
  %self2 = load i64, ptr %self, align 8, !dbg !23, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !23
  %source = load i64, ptr %field4, align 8, !dbg !23
  %call = call i64 @strlen(i64 %source), !dbg !23
  %ge = icmp sge i64 %read_pos, %call, !dbg !23
  %ge.i64 = zext i1 %ge to i64, !dbg !23
  %cond = trunc i64 %ge.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret i64 -1, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !26, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !26
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !26
  %source8 = load i64, ptr %field7, align 8, !dbg !26
  %self9 = load i64, ptr %self, align 8, !dbg !26, !tbaa !9
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !26
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !26
  %read_pos12 = load i64, ptr %field11, align 8, !dbg !26
  %call13 = call i64 @byte_at(i64 %source8, i64 %read_pos12), !dbg !26
  ret i64 %call13, !dbg !26
}

define i64 @Lexer.peek2(i64 %0) !dbg !27 {
entry:
  %self = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %self, align 8, !dbg !26
  %self1 = load i64, ptr %self, align 8, !dbg !30, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  %read_pos = load i64, ptr %field, align 8, !dbg !30
  %add = add i64 %read_pos, 1, !dbg !30
  %p = alloca i64, align 8, !dbg !30
  store i64 %add, ptr %p, align 8, !dbg !30
    #dbg_declare(ptr %p, !29, !DIExpression(), !31)
  %self2 = load i64, ptr %self, align 8, !dbg !30, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !30
  %source = load i64, ptr %field4, align 8, !dbg !30
  %call = call i64 @strlen(i64 %source), !dbg !30
  %ge = icmp sge i64 %add, %call, !dbg !30
  %ge.i64 = zext i1 %ge to i64, !dbg !30
  %cond = trunc i64 %ge.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret i64 -1, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !33, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !33
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !33
  %source8 = load i64, ptr %field7, align 8, !dbg !33
  %call9 = call i64 @byte_at(i64 %source8, i64 %add), !dbg !33
  ret i64 %call9, !dbg !33
}

define i64 @Lexer.cur_pos(i64 %0) !dbg !34 {
entry:
  %self = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %self, align 8, !dbg !33
  %self1 = load i64, ptr %self, align 8, !dbg !35, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !35
  %filename = load i64, ptr %field, align 8, !dbg !35
  %self2 = load i64, ptr %self, align 8, !dbg !35, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !35
  %line = load i64, ptr %field4, align 8, !dbg !35
  %self5 = load i64, ptr %self, align 8, !dbg !35, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !35
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 6, !dbg !35
  %col = load i64, ptr %field7, align 8, !dbg !35
  %self8 = load i64, ptr %self, align 8, !dbg !35, !tbaa !9
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !35
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !35
  %pos = load i64, ptr %field10, align 8, !dbg !35
  %call = call i64 @Pos.new(i64 %filename, i64 %line, i64 %col, i64 %pos), !dbg !35
  ret i64 %call, !dbg !35
}

declare i64 @Pos.new(i64, i64, i64, i64)

define i64 @Lexer.make_token(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !36 {
entry:
  %self = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %self, align 8, !dbg !35
  %kind = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %kind, align 8, !dbg !35
  %lexeme = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %lexeme, align 8, !dbg !35
  %pos = alloca i64, align 8, !dbg !35
  store i64 %3, ptr %pos, align 8, !dbg !35
  %kind1 = load i64, ptr %kind, align 8, !dbg !37, !tbaa !9
  %lexeme2 = load i64, ptr %lexeme, align 8, !dbg !37, !tbaa !9
  %pos3 = load i64, ptr %pos, align 8, !dbg !37, !tbaa !9
  %call = call i64 @Token.new(i64 %kind1, i64 %lexeme2, i64 %pos3), !dbg !37
  ret i64 %call, !dbg !37
}

declare i64 @Token.new(i64, i64, i64)

define i64 @Lexer.tokenize(i64 %0) !dbg !38 {
entry:
  %self = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %self, align 8, !dbg !37
  %tokens = alloca i64, align 8, !dbg !42
  %call = call i64 @List.new(), !dbg !42
  store i64 %call, ptr %tokens, align 8, !dbg !42, !tbaa !9
    #dbg_declare(ptr %tokens, !40, !DIExpression(), !43)
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %merge, %entry
  br i1 true, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %self1 = load i64, ptr %self, align 8, !dbg !45, !tbaa !9
  %call2 = call i64 @Lexer.next_token(i64 %self1), !dbg !45
  %t = alloca i64, align 8, !dbg !45
  store i64 %call2, ptr %t, align 8, !dbg !45
    #dbg_declare(ptr %t, !41, !DIExpression(), !46)
  %tokens3 = load i64, ptr %tokens, align 8, !dbg !45, !tbaa !9
  %call4 = call i64 @List.push(i64 %tokens3, i64 %call2), !dbg !45
  %call5 = call i64 @Token.__field_get_kind(i64 %call2), !dbg !45
  %eq = icmp eq i64 %call5, 1, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

while.end:                                        ; preds = %then, %while.cond
  %tokens6 = load i64, ptr %tokens, align 8, !dbg !47, !tbaa !9
  ret i64 %tokens6, !dbg !47

then:                                             ; preds = %while.body
  br label %while.end, !dbg !48

else:                                             ; preds = %while.body
  br label %merge, !dbg !48

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !48
  br label %while.cond, !dbg !48

post.break:                                       ; No predecessors!
  br label %merge, !dbg !48
}

declare i64 @List.new()

define i64 @Lexer.next_token(i64 %0) !dbg !49 {
entry:
  %self = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %self, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !47, !tbaa !9
  %call = call i64 @Lexer.skip_whitespace_and_comments(i64 %self1), !dbg !47
  %self2 = load i64, ptr %self, align 8, !dbg !54, !tbaa !9
  %call3 = call i64 @Lexer.cur_pos(i64 %self2), !dbg !54
  %pos = alloca i64, align 8, !dbg !54
  store i64 %call3, ptr %pos, align 8, !dbg !54
    #dbg_declare(ptr %pos, !51, !DIExpression(), !55)
  %self4 = load i64, ptr %self, align 8, !dbg !54, !tbaa !9
  %s.ptr = inttoptr i64 %self4 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !54
  %ch = load i64, ptr %field, align 8, !dbg !54
  %eq = icmp eq i64 %ch, 10, !dbg !54
  %eq.i64 = zext i1 %eq to i64, !dbg !54
  %cond = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !54, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !54
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 7, !dbg !54
  %prev_ends = load i64, ptr %field7, align 8, !dbg !54
  %cond8 = trunc i64 %prev_ends to i1, !dbg !54
  br i1 %cond8, label %then9, label %else10, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %self23 = load i64, ptr %self, align 8, !dbg !56, !tbaa !9
  %s.ptr24 = inttoptr i64 %self23 to ptr, !dbg !56
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !56
  %ch26 = load i64, ptr %field25, align 8, !dbg !56
  %eq27 = icmp eq i64 %ch26, -1, !dbg !56
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !56
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !56
  br i1 %cond29, label %then30, label %else31, !dbg !56

then9:                                            ; preds = %then
  %self12 = load i64, ptr %self, align 8, !dbg !57, !tbaa !9
  %s.ptr13 = inttoptr i64 %self12 to ptr, !dbg !57
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 7, !dbg !57
  store i64 0, ptr %field14, align 8, !dbg !57
  %self15 = load i64, ptr %self, align 8, !dbg !57, !tbaa !9
  %call16 = call i64 @Lexer.consume_newline(i64 %self15), !dbg !57
  %self17 = load i64, ptr %self, align 8, !dbg !58, !tbaa !9
  %call18 = call i64 @Lexer.make_token(i64 %self17, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call3), !dbg !58
  ret i64 %call18, !dbg !58

else10:                                           ; preds = %then
  br label %merge11, !dbg !58

merge11:                                          ; preds = %else10
  %self19 = load i64, ptr %self, align 8, !dbg !58, !tbaa !9
  %call20 = call i64 @Lexer.consume_newline(i64 %self19), !dbg !58
  %self21 = load i64, ptr %self, align 8, !dbg !56, !tbaa !9
  %call22 = call i64 @Lexer.next_token(i64 %self21), !dbg !56
  ret i64 %call22, !dbg !56

then30:                                           ; preds = %merge
  %self33 = load i64, ptr %self, align 8, !dbg !56, !tbaa !9
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !56
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 7, !dbg !56
  %prev_ends36 = load i64, ptr %field35, align 8, !dbg !56
  %cond37 = trunc i64 %prev_ends36 to i1, !dbg !56
  br i1 %cond37, label %then38, label %else39, !dbg !56

else31:                                           ; preds = %merge
  br label %merge32, !dbg !59

merge32:                                          ; preds = %else31
  %tok = alloca i64, align 8, !dbg !60
  %self48 = load i64, ptr %self, align 8, !dbg !60, !tbaa !9
  %call49 = call i64 @Lexer.make_token(i64 %self48, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call3), !dbg !60
  store i64 %call49, ptr %tok, align 8, !dbg !60, !tbaa !9
    #dbg_declare(ptr %tok, !52, !DIExpression(), !61)
  %self50 = load i64, ptr %self, align 8, !dbg !60, !tbaa !9
  %s.ptr51 = inttoptr i64 %self50 to ptr, !dbg !60
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 4, !dbg !60
  %ch53 = load i64, ptr %field52, align 8, !dbg !60
  %eq54 = icmp eq i64 %ch53, 40, !dbg !60
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !60
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !60
  br i1 %cond56, label %then57, label %else58, !dbg !60

then38:                                           ; preds = %then30
  %self41 = load i64, ptr %self, align 8, !dbg !62, !tbaa !9
  %s.ptr42 = inttoptr i64 %self41 to ptr, !dbg !62
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 7, !dbg !62
  store i64 0, ptr %field43, align 8, !dbg !62
  %self44 = load i64, ptr %self, align 8, !dbg !63, !tbaa !9
  %call45 = call i64 @Lexer.make_token(i64 %self44, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call3), !dbg !63
  ret i64 %call45, !dbg !63

else39:                                           ; preds = %then30
  br label %merge40, !dbg !63

merge40:                                          ; preds = %else39
  %self46 = load i64, ptr %self, align 8, !dbg !59, !tbaa !9
  %call47 = call i64 @Lexer.make_token(i64 %self46, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call3), !dbg !59
  ret i64 %call47, !dbg !59

then57:                                           ; preds = %merge32
  %self60 = load i64, ptr %self, align 8, !dbg !64, !tbaa !9
  %call61 = call i64 @Lexer.make_token(i64 %self60, i64 53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call3), !dbg !64
  store i64 %call61, ptr %tok, align 8, !dbg !64, !tbaa !9
  %self62 = load i64, ptr %self, align 8, !dbg !64, !tbaa !9
  %call63 = call i64 @Lexer.advance(i64 %self62), !dbg !64
  br label %merge59, !dbg !64

else58:                                           ; preds = %merge32
  %self64 = load i64, ptr %self, align 8, !dbg !64, !tbaa !9
  %s.ptr65 = inttoptr i64 %self64 to ptr, !dbg !64
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 4, !dbg !64
  %ch67 = load i64, ptr %field66, align 8, !dbg !64
  %eq68 = icmp eq i64 %ch67, 41, !dbg !64
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !64
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !64
  br i1 %cond70, label %then71, label %else72, !dbg !64

merge59:                                          ; preds = %merge73, %then57
  %ifval951 = phi i64 [ %call63, %then57 ], [ %ifval950, %merge73 ], !dbg !65
  %tok952 = load i64, ptr %tok, align 8, !dbg !66, !tbaa !9
  %call953 = call i64 @Token.__field_get_kind(i64 %tok952), !dbg !66
  %call954 = call i64 @ends_stmt(i64 %call953), !dbg !66
  %self955 = load i64, ptr %self, align 8, !dbg !66, !tbaa !9
  %s.ptr956 = inttoptr i64 %self955 to ptr, !dbg !66
  %field957 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr956, i32 0, i32 7, !dbg !66
  store i64 %call954, ptr %field957, align 8, !dbg !66
  %tok958 = load i64, ptr %tok, align 8, !dbg !67, !tbaa !9
  ret i64 %tok958, !dbg !67

then71:                                           ; preds = %else58
  %self74 = load i64, ptr %self, align 8, !dbg !68, !tbaa !9
  %call75 = call i64 @Lexer.make_token(i64 %self74, i64 54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call3), !dbg !68
  store i64 %call75, ptr %tok, align 8, !dbg !68, !tbaa !9
  %self76 = load i64, ptr %self, align 8, !dbg !68, !tbaa !9
  %call77 = call i64 @Lexer.advance(i64 %self76), !dbg !68
  br label %merge73, !dbg !68

else72:                                           ; preds = %else58
  %self78 = load i64, ptr %self, align 8, !dbg !68, !tbaa !9
  %s.ptr79 = inttoptr i64 %self78 to ptr, !dbg !68
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 4, !dbg !68
  %ch81 = load i64, ptr %field80, align 8, !dbg !68
  %eq82 = icmp eq i64 %ch81, 123, !dbg !68
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !68
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !68
  br i1 %cond84, label %then85, label %else86, !dbg !68

merge73:                                          ; preds = %merge87, %then71
  %ifval950 = phi i64 [ %call77, %then71 ], [ %ifval949, %merge87 ], !dbg !65
  br label %merge59, !dbg !65

then85:                                           ; preds = %else72
  %self88 = load i64, ptr %self, align 8, !dbg !69, !tbaa !9
  %call89 = call i64 @Lexer.make_token(i64 %self88, i64 55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call3), !dbg !69
  store i64 %call89, ptr %tok, align 8, !dbg !69, !tbaa !9
  %self90 = load i64, ptr %self, align 8, !dbg !69, !tbaa !9
  %call91 = call i64 @Lexer.advance(i64 %self90), !dbg !69
  br label %merge87, !dbg !69

else86:                                           ; preds = %else72
  %self92 = load i64, ptr %self, align 8, !dbg !69, !tbaa !9
  %s.ptr93 = inttoptr i64 %self92 to ptr, !dbg !69
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 4, !dbg !69
  %ch95 = load i64, ptr %field94, align 8, !dbg !69
  %eq96 = icmp eq i64 %ch95, 125, !dbg !69
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !69
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !69
  br i1 %cond98, label %then99, label %else100, !dbg !69

merge87:                                          ; preds = %merge101, %then85
  %ifval949 = phi i64 [ %call91, %then85 ], [ %ifval948, %merge101 ], !dbg !65
  br label %merge73, !dbg !65

then99:                                           ; preds = %else86
  %self102 = load i64, ptr %self, align 8, !dbg !70, !tbaa !9
  %call103 = call i64 @Lexer.make_token(i64 %self102, i64 56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call3), !dbg !70
  store i64 %call103, ptr %tok, align 8, !dbg !70, !tbaa !9
  %self104 = load i64, ptr %self, align 8, !dbg !70, !tbaa !9
  %call105 = call i64 @Lexer.advance(i64 %self104), !dbg !70
  br label %merge101, !dbg !70

else100:                                          ; preds = %else86
  %self106 = load i64, ptr %self, align 8, !dbg !70, !tbaa !9
  %s.ptr107 = inttoptr i64 %self106 to ptr, !dbg !70
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 4, !dbg !70
  %ch109 = load i64, ptr %field108, align 8, !dbg !70
  %eq110 = icmp eq i64 %ch109, 91, !dbg !70
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !70
  %cond112 = trunc i64 %eq.i64111 to i1, !dbg !70
  br i1 %cond112, label %then113, label %else114, !dbg !70

merge101:                                         ; preds = %merge115, %then99
  %ifval948 = phi i64 [ %call105, %then99 ], [ %ifval947, %merge115 ], !dbg !65
  br label %merge87, !dbg !65

then113:                                          ; preds = %else100
  %self116 = load i64, ptr %self, align 8, !dbg !71, !tbaa !9
  %call117 = call i64 @Lexer.make_token(i64 %self116, i64 57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call3), !dbg !71
  store i64 %call117, ptr %tok, align 8, !dbg !71, !tbaa !9
  %self118 = load i64, ptr %self, align 8, !dbg !71, !tbaa !9
  %call119 = call i64 @Lexer.advance(i64 %self118), !dbg !71
  br label %merge115, !dbg !71

else114:                                          ; preds = %else100
  %self120 = load i64, ptr %self, align 8, !dbg !71, !tbaa !9
  %s.ptr121 = inttoptr i64 %self120 to ptr, !dbg !71
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 4, !dbg !71
  %ch123 = load i64, ptr %field122, align 8, !dbg !71
  %eq124 = icmp eq i64 %ch123, 93, !dbg !71
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !71
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !71
  br i1 %cond126, label %then127, label %else128, !dbg !71

merge115:                                         ; preds = %merge129, %then113
  %ifval947 = phi i64 [ %call119, %then113 ], [ %ifval946, %merge129 ], !dbg !65
  br label %merge101, !dbg !65

then127:                                          ; preds = %else114
  %self130 = load i64, ptr %self, align 8, !dbg !72, !tbaa !9
  %call131 = call i64 @Lexer.make_token(i64 %self130, i64 58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call3), !dbg !72
  store i64 %call131, ptr %tok, align 8, !dbg !72, !tbaa !9
  %self132 = load i64, ptr %self, align 8, !dbg !72, !tbaa !9
  %call133 = call i64 @Lexer.advance(i64 %self132), !dbg !72
  br label %merge129, !dbg !72

else128:                                          ; preds = %else114
  %self134 = load i64, ptr %self, align 8, !dbg !72, !tbaa !9
  %s.ptr135 = inttoptr i64 %self134 to ptr, !dbg !72
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 4, !dbg !72
  %ch137 = load i64, ptr %field136, align 8, !dbg !72
  %eq138 = icmp eq i64 %ch137, 44, !dbg !72
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !72
  %cond140 = trunc i64 %eq.i64139 to i1, !dbg !72
  br i1 %cond140, label %then141, label %else142, !dbg !72

merge129:                                         ; preds = %merge143, %then127
  %ifval946 = phi i64 [ %call133, %then127 ], [ %ifval945, %merge143 ], !dbg !65
  br label %merge115, !dbg !65

then141:                                          ; preds = %else128
  %self144 = load i64, ptr %self, align 8, !dbg !73, !tbaa !9
  %call145 = call i64 @Lexer.make_token(i64 %self144, i64 59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call3), !dbg !73
  store i64 %call145, ptr %tok, align 8, !dbg !73, !tbaa !9
  %self146 = load i64, ptr %self, align 8, !dbg !73, !tbaa !9
  %call147 = call i64 @Lexer.advance(i64 %self146), !dbg !73
  br label %merge143, !dbg !73

else142:                                          ; preds = %else128
  %self148 = load i64, ptr %self, align 8, !dbg !73, !tbaa !9
  %s.ptr149 = inttoptr i64 %self148 to ptr, !dbg !73
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 4, !dbg !73
  %ch151 = load i64, ptr %field150, align 8, !dbg !73
  %eq152 = icmp eq i64 %ch151, 58, !dbg !73
  %eq.i64153 = zext i1 %eq152 to i64, !dbg !73
  %cond154 = trunc i64 %eq.i64153 to i1, !dbg !73
  br i1 %cond154, label %then155, label %else156, !dbg !73

merge143:                                         ; preds = %merge157, %then141
  %ifval945 = phi i64 [ %call147, %then141 ], [ %ifval944, %merge157 ], !dbg !65
  br label %merge129, !dbg !65

then155:                                          ; preds = %else142
  %self158 = load i64, ptr %self, align 8, !dbg !74, !tbaa !9
  %call159 = call i64 @Lexer.make_token(i64 %self158, i64 61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call3), !dbg !74
  store i64 %call159, ptr %tok, align 8, !dbg !74, !tbaa !9
  %self160 = load i64, ptr %self, align 8, !dbg !74, !tbaa !9
  %call161 = call i64 @Lexer.advance(i64 %self160), !dbg !74
  br label %merge157, !dbg !74

else156:                                          ; preds = %else142
  %self162 = load i64, ptr %self, align 8, !dbg !74, !tbaa !9
  %s.ptr163 = inttoptr i64 %self162 to ptr, !dbg !74
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 4, !dbg !74
  %ch165 = load i64, ptr %field164, align 8, !dbg !74
  %eq166 = icmp eq i64 %ch165, 59, !dbg !74
  %eq.i64167 = zext i1 %eq166 to i64, !dbg !74
  %cond168 = trunc i64 %eq.i64167 to i1, !dbg !74
  br i1 %cond168, label %then169, label %else170, !dbg !74

merge157:                                         ; preds = %merge171, %then155
  %ifval944 = phi i64 [ %call161, %then155 ], [ %ifval943, %merge171 ], !dbg !65
  br label %merge143, !dbg !65

then169:                                          ; preds = %else156
  %self172 = load i64, ptr %self, align 8, !dbg !75, !tbaa !9
  %call173 = call i64 @Lexer.make_token(i64 %self172, i64 62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call3), !dbg !75
  store i64 %call173, ptr %tok, align 8, !dbg !75, !tbaa !9
  %self174 = load i64, ptr %self, align 8, !dbg !75, !tbaa !9
  %call175 = call i64 @Lexer.advance(i64 %self174), !dbg !75
  br label %merge171, !dbg !75

else170:                                          ; preds = %else156
  %self176 = load i64, ptr %self, align 8, !dbg !75, !tbaa !9
  %s.ptr177 = inttoptr i64 %self176 to ptr, !dbg !75
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 4, !dbg !75
  %ch179 = load i64, ptr %field178, align 8, !dbg !75
  %eq180 = icmp eq i64 %ch179, 126, !dbg !75
  %eq.i64181 = zext i1 %eq180 to i64, !dbg !75
  %cond182 = trunc i64 %eq.i64181 to i1, !dbg !75
  br i1 %cond182, label %then183, label %else184, !dbg !75

merge171:                                         ; preds = %merge185, %then169
  %ifval943 = phi i64 [ %call175, %then169 ], [ %ifval942, %merge185 ], !dbg !65
  br label %merge157, !dbg !65

then183:                                          ; preds = %else170
  %self186 = load i64, ptr %self, align 8, !dbg !76, !tbaa !9
  %call187 = call i64 @Lexer.make_token(i64 %self186, i64 81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call3), !dbg !76
  store i64 %call187, ptr %tok, align 8, !dbg !76, !tbaa !9
  %self188 = load i64, ptr %self, align 8, !dbg !76, !tbaa !9
  %call189 = call i64 @Lexer.advance(i64 %self188), !dbg !76
  br label %merge185, !dbg !76

else184:                                          ; preds = %else170
  %self190 = load i64, ptr %self, align 8, !dbg !76, !tbaa !9
  %s.ptr191 = inttoptr i64 %self190 to ptr, !dbg !76
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 4, !dbg !76
  %ch193 = load i64, ptr %field192, align 8, !dbg !76
  %eq194 = icmp eq i64 %ch193, 46, !dbg !76
  %eq.i64195 = zext i1 %eq194 to i64, !dbg !76
  %cond196 = trunc i64 %eq.i64195 to i1, !dbg !76
  br i1 %cond196, label %then197, label %else198, !dbg !76

merge185:                                         ; preds = %merge199, %then183
  %ifval942 = phi i64 [ %call189, %then183 ], [ %ifval941, %merge199 ], !dbg !65
  br label %merge171, !dbg !65

then197:                                          ; preds = %else184
  %self200 = load i64, ptr %self, align 8, !dbg !76, !tbaa !9
  %call201 = call i64 @Lexer.peek(i64 %self200), !dbg !76
  %eq202 = icmp eq i64 %call201, 46, !dbg !76
  %eq.i64203 = zext i1 %eq202 to i64, !dbg !76
  %cond204 = trunc i64 %eq.i64203 to i1, !dbg !76
  br i1 %cond204, label %then205, label %else206, !dbg !76

else198:                                          ; preds = %else184
  %self248 = load i64, ptr %self, align 8, !dbg !77, !tbaa !9
  %s.ptr249 = inttoptr i64 %self248 to ptr, !dbg !77
  %field250 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr249, i32 0, i32 4, !dbg !77
  %ch251 = load i64, ptr %field250, align 8, !dbg !77
  %eq252 = icmp eq i64 %ch251, 61, !dbg !77
  %eq.i64253 = zext i1 %eq252 to i64, !dbg !77
  %cond254 = trunc i64 %eq.i64253 to i1, !dbg !77
  br i1 %cond254, label %then255, label %else256, !dbg !77

merge199:                                         ; preds = %merge257, %merge207
  %ifval941 = phi i64 [ %ifval247, %merge207 ], [ %ifval940, %merge257 ], !dbg !65
  br label %merge185, !dbg !65

then205:                                          ; preds = %then197
  %self208 = load i64, ptr %self, align 8, !dbg !76, !tbaa !9
  %call209 = call i64 @Lexer.advance(i64 %self208), !dbg !76
  %self210 = load i64, ptr %self, align 8, !dbg !76, !tbaa !9
  %call211 = call i64 @Lexer.peek(i64 %self210), !dbg !76
  %eq212 = icmp eq i64 %call211, 61, !dbg !76
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !76
  %cond214 = trunc i64 %eq.i64213 to i1, !dbg !76
  br i1 %cond214, label %then215, label %else216, !dbg !76

else206:                                          ; preds = %then197
  %self243 = load i64, ptr %self, align 8, !dbg !77, !tbaa !9
  %call244 = call i64 @Lexer.make_token(i64 %self243, i64 60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call3), !dbg !77
  store i64 %call244, ptr %tok, align 8, !dbg !77, !tbaa !9
  %self245 = load i64, ptr %self, align 8, !dbg !77, !tbaa !9
  %call246 = call i64 @Lexer.advance(i64 %self245), !dbg !77
  br label %merge207, !dbg !77

merge207:                                         ; preds = %else206, %merge217
  %ifval247 = phi i64 [ %ifval242, %merge217 ], [ %call246, %else206 ], !dbg !77
  br label %merge199, !dbg !77

then215:                                          ; preds = %then205
  %self218 = load i64, ptr %self, align 8, !dbg !76, !tbaa !9
  %call219 = call i64 @Lexer.advance(i64 %self218), !dbg !76
  %self220 = load i64, ptr %self, align 8, !dbg !78, !tbaa !9
  %call221 = call i64 @Lexer.make_token(i64 %self220, i64 96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call3), !dbg !78
  store i64 %call221, ptr %tok, align 8, !dbg !78, !tbaa !9
  %self222 = load i64, ptr %self, align 8, !dbg !78, !tbaa !9
  %call223 = call i64 @Lexer.advance(i64 %self222), !dbg !78
  br label %merge217, !dbg !78

else216:                                          ; preds = %then205
  %self224 = load i64, ptr %self, align 8, !dbg !78, !tbaa !9
  %call225 = call i64 @Lexer.peek(i64 %self224), !dbg !78
  %eq226 = icmp eq i64 %call225, 46, !dbg !78
  %eq.i64227 = zext i1 %eq226 to i64, !dbg !78
  %cond228 = trunc i64 %eq.i64227 to i1, !dbg !78
  br i1 %cond228, label %then229, label %else230, !dbg !78

merge217:                                         ; preds = %merge231, %then215
  %ifval242 = phi i64 [ %call223, %then215 ], [ %ifval, %merge231 ], !dbg !79
  br label %merge207, !dbg !79

then229:                                          ; preds = %else216
  %self232 = load i64, ptr %self, align 8, !dbg !78, !tbaa !9
  %call233 = call i64 @Lexer.advance(i64 %self232), !dbg !78
  %self234 = load i64, ptr %self, align 8, !dbg !80, !tbaa !9
  %call235 = call i64 @Lexer.make_token(i64 %self234, i64 65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call3), !dbg !80
  store i64 %call235, ptr %tok, align 8, !dbg !80, !tbaa !9
  %self236 = load i64, ptr %self, align 8, !dbg !80, !tbaa !9
  %call237 = call i64 @Lexer.advance(i64 %self236), !dbg !80
  br label %merge231, !dbg !80

else230:                                          ; preds = %else216
  %self238 = load i64, ptr %self, align 8, !dbg !79, !tbaa !9
  %call239 = call i64 @Lexer.make_token(i64 %self238, i64 95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call3), !dbg !79
  store i64 %call239, ptr %tok, align 8, !dbg !79, !tbaa !9
  %self240 = load i64, ptr %self, align 8, !dbg !79, !tbaa !9
  %call241 = call i64 @Lexer.advance(i64 %self240), !dbg !79
  br label %merge231, !dbg !79

merge231:                                         ; preds = %else230, %then229
  %ifval = phi i64 [ %call237, %then229 ], [ %call241, %else230 ], !dbg !79
  br label %merge217, !dbg !79

then255:                                          ; preds = %else198
  %self258 = load i64, ptr %self, align 8, !dbg !77, !tbaa !9
  %call259 = call i64 @Lexer.peek(i64 %self258), !dbg !77
  %eq260 = icmp eq i64 %call259, 61, !dbg !77
  %eq.i64261 = zext i1 %eq260 to i64, !dbg !77
  %cond262 = trunc i64 %eq.i64261 to i1, !dbg !77
  br i1 %cond262, label %then263, label %else264, !dbg !77

else256:                                          ; preds = %else198
  %self292 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %s.ptr293 = inttoptr i64 %self292 to ptr, !dbg !81
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr293, i32 0, i32 4, !dbg !81
  %ch295 = load i64, ptr %field294, align 8, !dbg !81
  %eq296 = icmp eq i64 %ch295, 33, !dbg !81
  %eq.i64297 = zext i1 %eq296 to i64, !dbg !81
  %cond298 = trunc i64 %eq.i64297 to i1, !dbg !81
  br i1 %cond298, label %then299, label %else300, !dbg !81

merge257:                                         ; preds = %merge301, %merge265
  %ifval940 = phi i64 [ %ifval291, %merge265 ], [ %ifval939, %merge301 ], !dbg !65
  br label %merge199, !dbg !65

then263:                                          ; preds = %then255
  %self266 = load i64, ptr %self, align 8, !dbg !77, !tbaa !9
  %call267 = call i64 @Lexer.advance(i64 %self266), !dbg !77
  %self268 = load i64, ptr %self, align 8, !dbg !82, !tbaa !9
  %call269 = call i64 @Lexer.make_token(i64 %self268, i64 67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call3), !dbg !82
  store i64 %call269, ptr %tok, align 8, !dbg !82, !tbaa !9
  %self270 = load i64, ptr %self, align 8, !dbg !82, !tbaa !9
  %call271 = call i64 @Lexer.advance(i64 %self270), !dbg !82
  br label %merge265, !dbg !82

else264:                                          ; preds = %then255
  %self272 = load i64, ptr %self, align 8, !dbg !82, !tbaa !9
  %call273 = call i64 @Lexer.peek(i64 %self272), !dbg !82
  %eq274 = icmp eq i64 %call273, 62, !dbg !82
  %eq.i64275 = zext i1 %eq274 to i64, !dbg !82
  %cond276 = trunc i64 %eq.i64275 to i1, !dbg !82
  br i1 %cond276, label %then277, label %else278, !dbg !82

merge265:                                         ; preds = %merge279, %then263
  %ifval291 = phi i64 [ %call271, %then263 ], [ %ifval290, %merge279 ], !dbg !81
  br label %merge257, !dbg !81

then277:                                          ; preds = %else264
  %self280 = load i64, ptr %self, align 8, !dbg !82, !tbaa !9
  %call281 = call i64 @Lexer.advance(i64 %self280), !dbg !82
  %self282 = load i64, ptr %self, align 8, !dbg !83, !tbaa !9
  %call283 = call i64 @Lexer.make_token(i64 %self282, i64 64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call3), !dbg !83
  store i64 %call283, ptr %tok, align 8, !dbg !83, !tbaa !9
  %self284 = load i64, ptr %self, align 8, !dbg !83, !tbaa !9
  %call285 = call i64 @Lexer.advance(i64 %self284), !dbg !83
  br label %merge279, !dbg !83

else278:                                          ; preds = %else264
  %self286 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %call287 = call i64 @Lexer.make_token(i64 %self286, i64 66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %call3), !dbg !81
  store i64 %call287, ptr %tok, align 8, !dbg !81, !tbaa !9
  %self288 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %call289 = call i64 @Lexer.advance(i64 %self288), !dbg !81
  br label %merge279, !dbg !81

merge279:                                         ; preds = %else278, %then277
  %ifval290 = phi i64 [ %call285, %then277 ], [ %call289, %else278 ], !dbg !81
  br label %merge265, !dbg !81

then299:                                          ; preds = %else256
  %self302 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %call303 = call i64 @Lexer.peek(i64 %self302), !dbg !81
  %eq304 = icmp eq i64 %call303, 61, !dbg !81
  %eq.i64305 = zext i1 %eq304 to i64, !dbg !81
  %cond306 = trunc i64 %eq.i64305 to i1, !dbg !81
  br i1 %cond306, label %then307, label %else308, !dbg !81

else300:                                          ; preds = %else256
  %self321 = load i64, ptr %self, align 8, !dbg !84, !tbaa !9
  %s.ptr322 = inttoptr i64 %self321 to ptr, !dbg !84
  %field323 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr322, i32 0, i32 4, !dbg !84
  %ch324 = load i64, ptr %field323, align 8, !dbg !84
  %eq325 = icmp eq i64 %ch324, 60, !dbg !84
  %eq.i64326 = zext i1 %eq325 to i64, !dbg !84
  %cond327 = trunc i64 %eq.i64326 to i1, !dbg !84
  br i1 %cond327, label %then328, label %else329, !dbg !84

merge301:                                         ; preds = %merge330, %merge309
  %ifval939 = phi i64 [ %ifval320, %merge309 ], [ %ifval938, %merge330 ], !dbg !65
  br label %merge257, !dbg !65

then307:                                          ; preds = %then299
  %self310 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %call311 = call i64 @Lexer.advance(i64 %self310), !dbg !81
  %self312 = load i64, ptr %self, align 8, !dbg !85, !tbaa !9
  %call313 = call i64 @Lexer.make_token(i64 %self312, i64 68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call3), !dbg !85
  store i64 %call313, ptr %tok, align 8, !dbg !85, !tbaa !9
  %self314 = load i64, ptr %self, align 8, !dbg !85, !tbaa !9
  %call315 = call i64 @Lexer.advance(i64 %self314), !dbg !85
  br label %merge309, !dbg !85

else308:                                          ; preds = %then299
  %self316 = load i64, ptr %self, align 8, !dbg !84, !tbaa !9
  %call317 = call i64 @Lexer.make_token(i64 %self316, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call3), !dbg !84
  store i64 %call317, ptr %tok, align 8, !dbg !84, !tbaa !9
  %self318 = load i64, ptr %self, align 8, !dbg !84, !tbaa !9
  %call319 = call i64 @Lexer.advance(i64 %self318), !dbg !84
  br label %merge309, !dbg !84

merge309:                                         ; preds = %else308, %then307
  %ifval320 = phi i64 [ %call315, %then307 ], [ %call319, %else308 ], !dbg !84
  br label %merge301, !dbg !84

then328:                                          ; preds = %else300
  %self331 = load i64, ptr %self, align 8, !dbg !84, !tbaa !9
  %call332 = call i64 @Lexer.peek(i64 %self331), !dbg !84
  %eq333 = icmp eq i64 %call332, 61, !dbg !84
  %eq.i64334 = zext i1 %eq333 to i64, !dbg !84
  %cond335 = trunc i64 %eq.i64334 to i1, !dbg !84
  br i1 %cond335, label %then336, label %else337, !dbg !84

else329:                                          ; preds = %else300
  %self380 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %s.ptr381 = inttoptr i64 %self380 to ptr, !dbg !86
  %field382 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr381, i32 0, i32 4, !dbg !86
  %ch383 = load i64, ptr %field382, align 8, !dbg !86
  %eq384 = icmp eq i64 %ch383, 62, !dbg !86
  %eq.i64385 = zext i1 %eq384 to i64, !dbg !86
  %cond386 = trunc i64 %eq.i64385 to i1, !dbg !86
  br i1 %cond386, label %then387, label %else388, !dbg !86

merge330:                                         ; preds = %merge389, %merge338
  %ifval938 = phi i64 [ %ifval379, %merge338 ], [ %ifval937, %merge389 ], !dbg !65
  br label %merge301, !dbg !65

then336:                                          ; preds = %then328
  %self339 = load i64, ptr %self, align 8, !dbg !84, !tbaa !9
  %call340 = call i64 @Lexer.advance(i64 %self339), !dbg !84
  %self341 = load i64, ptr %self, align 8, !dbg !87, !tbaa !9
  %call342 = call i64 @Lexer.make_token(i64 %self341, i64 71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %call3), !dbg !87
  store i64 %call342, ptr %tok, align 8, !dbg !87, !tbaa !9
  %self343 = load i64, ptr %self, align 8, !dbg !87, !tbaa !9
  %call344 = call i64 @Lexer.advance(i64 %self343), !dbg !87
  br label %merge338, !dbg !87

else337:                                          ; preds = %then328
  %self345 = load i64, ptr %self, align 8, !dbg !87, !tbaa !9
  %call346 = call i64 @Lexer.peek(i64 %self345), !dbg !87
  %eq347 = icmp eq i64 %call346, 60, !dbg !87
  %eq.i64348 = zext i1 %eq347 to i64, !dbg !87
  %cond349 = trunc i64 %eq.i64348 to i1, !dbg !87
  br i1 %cond349, label %then350, label %else351, !dbg !87

merge338:                                         ; preds = %merge352, %then336
  %ifval379 = phi i64 [ %call344, %then336 ], [ %ifval378, %merge352 ], !dbg !86
  br label %merge330, !dbg !86

then350:                                          ; preds = %else337
  %self353 = load i64, ptr %self, align 8, !dbg !87, !tbaa !9
  %call354 = call i64 @Lexer.advance(i64 %self353), !dbg !87
  %self355 = load i64, ptr %self, align 8, !dbg !87, !tbaa !9
  %call356 = call i64 @Lexer.peek(i64 %self355), !dbg !87
  %eq357 = icmp eq i64 %call356, 61, !dbg !87
  %eq.i64358 = zext i1 %eq357 to i64, !dbg !87
  %cond359 = trunc i64 %eq.i64358 to i1, !dbg !87
  br i1 %cond359, label %then360, label %else361, !dbg !87

else351:                                          ; preds = %else337
  %self374 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %call375 = call i64 @Lexer.make_token(i64 %self374, i64 69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call3), !dbg !86
  store i64 %call375, ptr %tok, align 8, !dbg !86, !tbaa !9
  %self376 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %call377 = call i64 @Lexer.advance(i64 %self376), !dbg !86
  br label %merge352, !dbg !86

merge352:                                         ; preds = %else351, %merge362
  %ifval378 = phi i64 [ %ifval373, %merge362 ], [ %call377, %else351 ], !dbg !86
  br label %merge338, !dbg !86

then360:                                          ; preds = %then350
  %self363 = load i64, ptr %self, align 8, !dbg !87, !tbaa !9
  %call364 = call i64 @Lexer.advance(i64 %self363), !dbg !87
  %self365 = load i64, ptr %self, align 8, !dbg !88, !tbaa !9
  %call366 = call i64 @Lexer.make_token(i64 %self365, i64 92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call3), !dbg !88
  store i64 %call366, ptr %tok, align 8, !dbg !88, !tbaa !9
  %self367 = load i64, ptr %self, align 8, !dbg !88, !tbaa !9
  %call368 = call i64 @Lexer.advance(i64 %self367), !dbg !88
  br label %merge362, !dbg !88

else361:                                          ; preds = %then350
  %self369 = load i64, ptr %self, align 8, !dbg !89, !tbaa !9
  %call370 = call i64 @Lexer.make_token(i64 %self369, i64 82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call3), !dbg !89
  store i64 %call370, ptr %tok, align 8, !dbg !89, !tbaa !9
  %self371 = load i64, ptr %self, align 8, !dbg !89, !tbaa !9
  %call372 = call i64 @Lexer.advance(i64 %self371), !dbg !89
  br label %merge362, !dbg !89

merge362:                                         ; preds = %else361, %then360
  %ifval373 = phi i64 [ %call368, %then360 ], [ %call372, %else361 ], !dbg !89
  br label %merge352, !dbg !89

then387:                                          ; preds = %else329
  %self390 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %call391 = call i64 @Lexer.peek(i64 %self390), !dbg !86
  %eq392 = icmp eq i64 %call391, 61, !dbg !86
  %eq.i64393 = zext i1 %eq392 to i64, !dbg !86
  %cond394 = trunc i64 %eq.i64393 to i1, !dbg !86
  br i1 %cond394, label %then395, label %else396, !dbg !86

else388:                                          ; preds = %else329
  %self439 = load i64, ptr %self, align 8, !dbg !90, !tbaa !9
  %s.ptr440 = inttoptr i64 %self439 to ptr, !dbg !90
  %field441 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr440, i32 0, i32 4, !dbg !90
  %ch442 = load i64, ptr %field441, align 8, !dbg !90
  %eq443 = icmp eq i64 %ch442, 43, !dbg !90
  %eq.i64444 = zext i1 %eq443 to i64, !dbg !90
  %cond445 = trunc i64 %eq.i64444 to i1, !dbg !90
  br i1 %cond445, label %then446, label %else447, !dbg !90

merge389:                                         ; preds = %merge448, %merge397
  %ifval937 = phi i64 [ %ifval438, %merge397 ], [ %ifval936, %merge448 ], !dbg !65
  br label %merge330, !dbg !65

then395:                                          ; preds = %then387
  %self398 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %call399 = call i64 @Lexer.advance(i64 %self398), !dbg !86
  %self400 = load i64, ptr %self, align 8, !dbg !91, !tbaa !9
  %call401 = call i64 @Lexer.make_token(i64 %self400, i64 72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %call3), !dbg !91
  store i64 %call401, ptr %tok, align 8, !dbg !91, !tbaa !9
  %self402 = load i64, ptr %self, align 8, !dbg !91, !tbaa !9
  %call403 = call i64 @Lexer.advance(i64 %self402), !dbg !91
  br label %merge397, !dbg !91

else396:                                          ; preds = %then387
  %self404 = load i64, ptr %self, align 8, !dbg !91, !tbaa !9
  %call405 = call i64 @Lexer.peek(i64 %self404), !dbg !91
  %eq406 = icmp eq i64 %call405, 62, !dbg !91
  %eq.i64407 = zext i1 %eq406 to i64, !dbg !91
  %cond408 = trunc i64 %eq.i64407 to i1, !dbg !91
  br i1 %cond408, label %then409, label %else410, !dbg !91

merge397:                                         ; preds = %merge411, %then395
  %ifval438 = phi i64 [ %call403, %then395 ], [ %ifval437, %merge411 ], !dbg !90
  br label %merge389, !dbg !90

then409:                                          ; preds = %else396
  %self412 = load i64, ptr %self, align 8, !dbg !91, !tbaa !9
  %call413 = call i64 @Lexer.advance(i64 %self412), !dbg !91
  %self414 = load i64, ptr %self, align 8, !dbg !91, !tbaa !9
  %call415 = call i64 @Lexer.peek(i64 %self414), !dbg !91
  %eq416 = icmp eq i64 %call415, 61, !dbg !91
  %eq.i64417 = zext i1 %eq416 to i64, !dbg !91
  %cond418 = trunc i64 %eq.i64417 to i1, !dbg !91
  br i1 %cond418, label %then419, label %else420, !dbg !91

else410:                                          ; preds = %else396
  %self433 = load i64, ptr %self, align 8, !dbg !90, !tbaa !9
  %call434 = call i64 @Lexer.make_token(i64 %self433, i64 70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call3), !dbg !90
  store i64 %call434, ptr %tok, align 8, !dbg !90, !tbaa !9
  %self435 = load i64, ptr %self, align 8, !dbg !90, !tbaa !9
  %call436 = call i64 @Lexer.advance(i64 %self435), !dbg !90
  br label %merge411, !dbg !90

merge411:                                         ; preds = %else410, %merge421
  %ifval437 = phi i64 [ %ifval432, %merge421 ], [ %call436, %else410 ], !dbg !90
  br label %merge397, !dbg !90

then419:                                          ; preds = %then409
  %self422 = load i64, ptr %self, align 8, !dbg !91, !tbaa !9
  %call423 = call i64 @Lexer.advance(i64 %self422), !dbg !91
  %self424 = load i64, ptr %self, align 8, !dbg !92, !tbaa !9
  %call425 = call i64 @Lexer.make_token(i64 %self424, i64 93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call3), !dbg !92
  store i64 %call425, ptr %tok, align 8, !dbg !92, !tbaa !9
  %self426 = load i64, ptr %self, align 8, !dbg !92, !tbaa !9
  %call427 = call i64 @Lexer.advance(i64 %self426), !dbg !92
  br label %merge421, !dbg !92

else420:                                          ; preds = %then409
  %self428 = load i64, ptr %self, align 8, !dbg !93, !tbaa !9
  %call429 = call i64 @Lexer.make_token(i64 %self428, i64 83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call3), !dbg !93
  store i64 %call429, ptr %tok, align 8, !dbg !93, !tbaa !9
  %self430 = load i64, ptr %self, align 8, !dbg !93, !tbaa !9
  %call431 = call i64 @Lexer.advance(i64 %self430), !dbg !93
  br label %merge421, !dbg !93

merge421:                                         ; preds = %else420, %then419
  %ifval432 = phi i64 [ %call427, %then419 ], [ %call431, %else420 ], !dbg !93
  br label %merge411, !dbg !93

then446:                                          ; preds = %else388
  %self449 = load i64, ptr %self, align 8, !dbg !90, !tbaa !9
  %call450 = call i64 @Lexer.peek(i64 %self449), !dbg !90
  %eq451 = icmp eq i64 %call450, 61, !dbg !90
  %eq.i64452 = zext i1 %eq451 to i64, !dbg !90
  %cond453 = trunc i64 %eq.i64452 to i1, !dbg !90
  br i1 %cond453, label %then454, label %else455, !dbg !90

else447:                                          ; preds = %else388
  %self498 = load i64, ptr %self, align 8, !dbg !94, !tbaa !9
  %s.ptr499 = inttoptr i64 %self498 to ptr, !dbg !94
  %field500 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr499, i32 0, i32 4, !dbg !94
  %ch501 = load i64, ptr %field500, align 8, !dbg !94
  %eq502 = icmp eq i64 %ch501, 45, !dbg !94
  %eq.i64503 = zext i1 %eq502 to i64, !dbg !94
  %cond504 = trunc i64 %eq.i64503 to i1, !dbg !94
  br i1 %cond504, label %then505, label %else506, !dbg !94

merge448:                                         ; preds = %merge507, %merge456
  %ifval936 = phi i64 [ %ifval497, %merge456 ], [ %ifval935, %merge507 ], !dbg !65
  br label %merge389, !dbg !65

then454:                                          ; preds = %then446
  %self457 = load i64, ptr %self, align 8, !dbg !90, !tbaa !9
  %call458 = call i64 @Lexer.advance(i64 %self457), !dbg !90
  %self459 = load i64, ptr %self, align 8, !dbg !95, !tbaa !9
  %call460 = call i64 @Lexer.make_token(i64 %self459, i64 84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call3), !dbg !95
  store i64 %call460, ptr %tok, align 8, !dbg !95, !tbaa !9
  %self461 = load i64, ptr %self, align 8, !dbg !95, !tbaa !9
  %call462 = call i64 @Lexer.advance(i64 %self461), !dbg !95
  br label %merge456, !dbg !95

else455:                                          ; preds = %then446
  %self463 = load i64, ptr %self, align 8, !dbg !95, !tbaa !9
  %call464 = call i64 @Lexer.peek(i64 %self463), !dbg !95
  %eq465 = icmp eq i64 %call464, 37, !dbg !95
  %eq.i64466 = zext i1 %eq465 to i64, !dbg !95
  %cond467 = trunc i64 %eq.i64466 to i1, !dbg !95
  br i1 %cond467, label %then468, label %else469, !dbg !95

merge456:                                         ; preds = %merge470, %then454
  %ifval497 = phi i64 [ %call462, %then454 ], [ %ifval496, %merge470 ], !dbg !94
  br label %merge448, !dbg !94

then468:                                          ; preds = %else455
  %self471 = load i64, ptr %self, align 8, !dbg !95, !tbaa !9
  %call472 = call i64 @Lexer.advance(i64 %self471), !dbg !95
  %self473 = load i64, ptr %self, align 8, !dbg !96, !tbaa !9
  %call474 = call i64 @Lexer.make_token(i64 %self473, i64 98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %call3), !dbg !96
  store i64 %call474, ptr %tok, align 8, !dbg !96, !tbaa !9
  %self475 = load i64, ptr %self, align 8, !dbg !96, !tbaa !9
  %call476 = call i64 @Lexer.advance(i64 %self475), !dbg !96
  br label %merge470, !dbg !96

else469:                                          ; preds = %else455
  %self477 = load i64, ptr %self, align 8, !dbg !96, !tbaa !9
  %call478 = call i64 @Lexer.peek(i64 %self477), !dbg !96
  %eq479 = icmp eq i64 %call478, 124, !dbg !96
  %eq.i64480 = zext i1 %eq479 to i64, !dbg !96
  %cond481 = trunc i64 %eq.i64480 to i1, !dbg !96
  br i1 %cond481, label %then482, label %else483, !dbg !96

merge470:                                         ; preds = %merge484, %then468
  %ifval496 = phi i64 [ %call476, %then468 ], [ %ifval495, %merge484 ], !dbg !94
  br label %merge456, !dbg !94

then482:                                          ; preds = %else469
  %self485 = load i64, ptr %self, align 8, !dbg !96, !tbaa !9
  %call486 = call i64 @Lexer.advance(i64 %self485), !dbg !96
  %self487 = load i64, ptr %self, align 8, !dbg !97, !tbaa !9
  %call488 = call i64 @Lexer.make_token(i64 %self487, i64 101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call3), !dbg !97
  store i64 %call488, ptr %tok, align 8, !dbg !97, !tbaa !9
  %self489 = load i64, ptr %self, align 8, !dbg !97, !tbaa !9
  %call490 = call i64 @Lexer.advance(i64 %self489), !dbg !97
  br label %merge484, !dbg !97

else483:                                          ; preds = %else469
  %self491 = load i64, ptr %self, align 8, !dbg !94, !tbaa !9
  %call492 = call i64 @Lexer.make_token(i64 %self491, i64 73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %call3), !dbg !94
  store i64 %call492, ptr %tok, align 8, !dbg !94, !tbaa !9
  %self493 = load i64, ptr %self, align 8, !dbg !94, !tbaa !9
  %call494 = call i64 @Lexer.advance(i64 %self493), !dbg !94
  br label %merge484, !dbg !94

merge484:                                         ; preds = %else483, %then482
  %ifval495 = phi i64 [ %call490, %then482 ], [ %call494, %else483 ], !dbg !94
  br label %merge470, !dbg !94

then505:                                          ; preds = %else447
  %self508 = load i64, ptr %self, align 8, !dbg !94, !tbaa !9
  %call509 = call i64 @Lexer.peek(i64 %self508), !dbg !94
  %eq510 = icmp eq i64 %call509, 62, !dbg !94
  %eq.i64511 = zext i1 %eq510 to i64, !dbg !94
  %cond512 = trunc i64 %eq.i64511 to i1, !dbg !94
  br i1 %cond512, label %then513, label %else514, !dbg !94

else506:                                          ; preds = %else447
  %self572 = load i64, ptr %self, align 8, !dbg !98, !tbaa !9
  %s.ptr573 = inttoptr i64 %self572 to ptr, !dbg !98
  %field574 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr573, i32 0, i32 4, !dbg !98
  %ch575 = load i64, ptr %field574, align 8, !dbg !98
  %eq576 = icmp eq i64 %ch575, 42, !dbg !98
  %eq.i64577 = zext i1 %eq576 to i64, !dbg !98
  %cond578 = trunc i64 %eq.i64577 to i1, !dbg !98
  br i1 %cond578, label %then579, label %else580, !dbg !98

merge507:                                         ; preds = %merge581, %merge515
  %ifval935 = phi i64 [ %ifval571, %merge515 ], [ %ifval934, %merge581 ], !dbg !65
  br label %merge448, !dbg !65

then513:                                          ; preds = %then505
  %self516 = load i64, ptr %self, align 8, !dbg !94, !tbaa !9
  %call517 = call i64 @Lexer.advance(i64 %self516), !dbg !94
  %self518 = load i64, ptr %self, align 8, !dbg !99, !tbaa !9
  %call519 = call i64 @Lexer.make_token(i64 %self518, i64 63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %call3), !dbg !99
  store i64 %call519, ptr %tok, align 8, !dbg !99, !tbaa !9
  %self520 = load i64, ptr %self, align 8, !dbg !99, !tbaa !9
  %call521 = call i64 @Lexer.advance(i64 %self520), !dbg !99
  br label %merge515, !dbg !99

else514:                                          ; preds = %then505
  %self522 = load i64, ptr %self, align 8, !dbg !99, !tbaa !9
  %call523 = call i64 @Lexer.peek(i64 %self522), !dbg !99
  %eq524 = icmp eq i64 %call523, 61, !dbg !99
  %eq.i64525 = zext i1 %eq524 to i64, !dbg !99
  %cond526 = trunc i64 %eq.i64525 to i1, !dbg !99
  br i1 %cond526, label %then527, label %else528, !dbg !99

merge515:                                         ; preds = %merge529, %then513
  %ifval571 = phi i64 [ %call521, %then513 ], [ %ifval570, %merge529 ], !dbg !98
  br label %merge507, !dbg !98

then527:                                          ; preds = %else514
  %self530 = load i64, ptr %self, align 8, !dbg !99, !tbaa !9
  %call531 = call i64 @Lexer.advance(i64 %self530), !dbg !99
  %self532 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %call533 = call i64 @Lexer.make_token(i64 %self532, i64 85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %call3), !dbg !100
  store i64 %call533, ptr %tok, align 8, !dbg !100, !tbaa !9
  %self534 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %call535 = call i64 @Lexer.advance(i64 %self534), !dbg !100
  br label %merge529, !dbg !100

else528:                                          ; preds = %else514
  %self536 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %call537 = call i64 @Lexer.peek(i64 %self536), !dbg !100
  %eq538 = icmp eq i64 %call537, 37, !dbg !100
  %eq.i64539 = zext i1 %eq538 to i64, !dbg !100
  %cond540 = trunc i64 %eq.i64539 to i1, !dbg !100
  br i1 %cond540, label %then541, label %else542, !dbg !100

merge529:                                         ; preds = %merge543, %then527
  %ifval570 = phi i64 [ %call535, %then527 ], [ %ifval569, %merge543 ], !dbg !98
  br label %merge515, !dbg !98

then541:                                          ; preds = %else528
  %self544 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %call545 = call i64 @Lexer.advance(i64 %self544), !dbg !100
  %self546 = load i64, ptr %self, align 8, !dbg !101, !tbaa !9
  %call547 = call i64 @Lexer.make_token(i64 %self546, i64 99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call3), !dbg !101
  store i64 %call547, ptr %tok, align 8, !dbg !101, !tbaa !9
  %self548 = load i64, ptr %self, align 8, !dbg !101, !tbaa !9
  %call549 = call i64 @Lexer.advance(i64 %self548), !dbg !101
  br label %merge543, !dbg !101

else542:                                          ; preds = %else528
  %self550 = load i64, ptr %self, align 8, !dbg !101, !tbaa !9
  %call551 = call i64 @Lexer.peek(i64 %self550), !dbg !101
  %eq552 = icmp eq i64 %call551, 124, !dbg !101
  %eq.i64553 = zext i1 %eq552 to i64, !dbg !101
  %cond554 = trunc i64 %eq.i64553 to i1, !dbg !101
  br i1 %cond554, label %then555, label %else556, !dbg !101

merge543:                                         ; preds = %merge557, %then541
  %ifval569 = phi i64 [ %call549, %then541 ], [ %ifval568, %merge557 ], !dbg !98
  br label %merge529, !dbg !98

then555:                                          ; preds = %else542
  %self558 = load i64, ptr %self, align 8, !dbg !101, !tbaa !9
  %call559 = call i64 @Lexer.advance(i64 %self558), !dbg !101
  %self560 = load i64, ptr %self, align 8, !dbg !102, !tbaa !9
  %call561 = call i64 @Lexer.make_token(i64 %self560, i64 102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %call3), !dbg !102
  store i64 %call561, ptr %tok, align 8, !dbg !102, !tbaa !9
  %self562 = load i64, ptr %self, align 8, !dbg !102, !tbaa !9
  %call563 = call i64 @Lexer.advance(i64 %self562), !dbg !102
  br label %merge557, !dbg !102

else556:                                          ; preds = %else542
  %self564 = load i64, ptr %self, align 8, !dbg !98, !tbaa !9
  %call565 = call i64 @Lexer.make_token(i64 %self564, i64 74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %call3), !dbg !98
  store i64 %call565, ptr %tok, align 8, !dbg !98, !tbaa !9
  %self566 = load i64, ptr %self, align 8, !dbg !98, !tbaa !9
  %call567 = call i64 @Lexer.advance(i64 %self566), !dbg !98
  br label %merge557, !dbg !98

merge557:                                         ; preds = %else556, %then555
  %ifval568 = phi i64 [ %call563, %then555 ], [ %call567, %else556 ], !dbg !98
  br label %merge543, !dbg !98

then579:                                          ; preds = %else506
  %self582 = load i64, ptr %self, align 8, !dbg !98, !tbaa !9
  %call583 = call i64 @Lexer.peek(i64 %self582), !dbg !98
  %eq584 = icmp eq i64 %call583, 61, !dbg !98
  %eq.i64585 = zext i1 %eq584 to i64, !dbg !98
  %cond586 = trunc i64 %eq.i64585 to i1, !dbg !98
  br i1 %cond586, label %then587, label %else588, !dbg !98

else580:                                          ; preds = %else506
  %self631 = load i64, ptr %self, align 8, !dbg !103, !tbaa !9
  %s.ptr632 = inttoptr i64 %self631 to ptr, !dbg !103
  %field633 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr632, i32 0, i32 4, !dbg !103
  %ch634 = load i64, ptr %field633, align 8, !dbg !103
  %eq635 = icmp eq i64 %ch634, 47, !dbg !103
  %eq.i64636 = zext i1 %eq635 to i64, !dbg !103
  %cond637 = trunc i64 %eq.i64636 to i1, !dbg !103
  br i1 %cond637, label %then638, label %else639, !dbg !103

merge581:                                         ; preds = %merge640, %merge589
  %ifval934 = phi i64 [ %ifval630, %merge589 ], [ %ifval933, %merge640 ], !dbg !65
  br label %merge507, !dbg !65

then587:                                          ; preds = %then579
  %self590 = load i64, ptr %self, align 8, !dbg !98, !tbaa !9
  %call591 = call i64 @Lexer.advance(i64 %self590), !dbg !98
  %self592 = load i64, ptr %self, align 8, !dbg !104, !tbaa !9
  %call593 = call i64 @Lexer.make_token(i64 %self592, i64 86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %call3), !dbg !104
  store i64 %call593, ptr %tok, align 8, !dbg !104, !tbaa !9
  %self594 = load i64, ptr %self, align 8, !dbg !104, !tbaa !9
  %call595 = call i64 @Lexer.advance(i64 %self594), !dbg !104
  br label %merge589, !dbg !104

else588:                                          ; preds = %then579
  %self596 = load i64, ptr %self, align 8, !dbg !104, !tbaa !9
  %call597 = call i64 @Lexer.peek(i64 %self596), !dbg !104
  %eq598 = icmp eq i64 %call597, 37, !dbg !104
  %eq.i64599 = zext i1 %eq598 to i64, !dbg !104
  %cond600 = trunc i64 %eq.i64599 to i1, !dbg !104
  br i1 %cond600, label %then601, label %else602, !dbg !104

merge589:                                         ; preds = %merge603, %then587
  %ifval630 = phi i64 [ %call595, %then587 ], [ %ifval629, %merge603 ], !dbg !103
  br label %merge581, !dbg !103

then601:                                          ; preds = %else588
  %self604 = load i64, ptr %self, align 8, !dbg !104, !tbaa !9
  %call605 = call i64 @Lexer.advance(i64 %self604), !dbg !104
  %self606 = load i64, ptr %self, align 8, !dbg !105, !tbaa !9
  %call607 = call i64 @Lexer.make_token(i64 %self606, i64 100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %call3), !dbg !105
  store i64 %call607, ptr %tok, align 8, !dbg !105, !tbaa !9
  %self608 = load i64, ptr %self, align 8, !dbg !105, !tbaa !9
  %call609 = call i64 @Lexer.advance(i64 %self608), !dbg !105
  br label %merge603, !dbg !105

else602:                                          ; preds = %else588
  %self610 = load i64, ptr %self, align 8, !dbg !105, !tbaa !9
  %call611 = call i64 @Lexer.peek(i64 %self610), !dbg !105
  %eq612 = icmp eq i64 %call611, 124, !dbg !105
  %eq.i64613 = zext i1 %eq612 to i64, !dbg !105
  %cond614 = trunc i64 %eq.i64613 to i1, !dbg !105
  br i1 %cond614, label %then615, label %else616, !dbg !105

merge603:                                         ; preds = %merge617, %then601
  %ifval629 = phi i64 [ %call609, %then601 ], [ %ifval628, %merge617 ], !dbg !103
  br label %merge589, !dbg !103

then615:                                          ; preds = %else602
  %self618 = load i64, ptr %self, align 8, !dbg !105, !tbaa !9
  %call619 = call i64 @Lexer.advance(i64 %self618), !dbg !105
  %self620 = load i64, ptr %self, align 8, !dbg !106, !tbaa !9
  %call621 = call i64 @Lexer.make_token(i64 %self620, i64 103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %call3), !dbg !106
  store i64 %call621, ptr %tok, align 8, !dbg !106, !tbaa !9
  %self622 = load i64, ptr %self, align 8, !dbg !106, !tbaa !9
  %call623 = call i64 @Lexer.advance(i64 %self622), !dbg !106
  br label %merge617, !dbg !106

else616:                                          ; preds = %else602
  %self624 = load i64, ptr %self, align 8, !dbg !103, !tbaa !9
  %call625 = call i64 @Lexer.make_token(i64 %self624, i64 75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call3), !dbg !103
  store i64 %call625, ptr %tok, align 8, !dbg !103, !tbaa !9
  %self626 = load i64, ptr %self, align 8, !dbg !103, !tbaa !9
  %call627 = call i64 @Lexer.advance(i64 %self626), !dbg !103
  br label %merge617, !dbg !103

merge617:                                         ; preds = %else616, %then615
  %ifval628 = phi i64 [ %call623, %then615 ], [ %call627, %else616 ], !dbg !103
  br label %merge603, !dbg !103

then638:                                          ; preds = %else580
  %self641 = load i64, ptr %self, align 8, !dbg !103, !tbaa !9
  %call642 = call i64 @Lexer.peek(i64 %self641), !dbg !103
  %eq643 = icmp eq i64 %call642, 61, !dbg !103
  %eq.i64644 = zext i1 %eq643 to i64, !dbg !103
  %cond645 = trunc i64 %eq.i64644 to i1, !dbg !103
  br i1 %cond645, label %then646, label %else647, !dbg !103

else639:                                          ; preds = %else580
  %self660 = load i64, ptr %self, align 8, !dbg !107, !tbaa !9
  %s.ptr661 = inttoptr i64 %self660 to ptr, !dbg !107
  %field662 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr661, i32 0, i32 4, !dbg !107
  %ch663 = load i64, ptr %field662, align 8, !dbg !107
  %eq664 = icmp eq i64 %ch663, 37, !dbg !107
  %eq.i64665 = zext i1 %eq664 to i64, !dbg !107
  %cond666 = trunc i64 %eq.i64665 to i1, !dbg !107
  br i1 %cond666, label %then667, label %else668, !dbg !107

merge640:                                         ; preds = %merge669, %merge648
  %ifval933 = phi i64 [ %ifval659, %merge648 ], [ %ifval932, %merge669 ], !dbg !65
  br label %merge581, !dbg !65

then646:                                          ; preds = %then638
  %self649 = load i64, ptr %self, align 8, !dbg !103, !tbaa !9
  %call650 = call i64 @Lexer.advance(i64 %self649), !dbg !103
  %self651 = load i64, ptr %self, align 8, !dbg !108, !tbaa !9
  %call652 = call i64 @Lexer.make_token(i64 %self651, i64 87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %call3), !dbg !108
  store i64 %call652, ptr %tok, align 8, !dbg !108, !tbaa !9
  %self653 = load i64, ptr %self, align 8, !dbg !108, !tbaa !9
  %call654 = call i64 @Lexer.advance(i64 %self653), !dbg !108
  br label %merge648, !dbg !108

else647:                                          ; preds = %then638
  %self655 = load i64, ptr %self, align 8, !dbg !107, !tbaa !9
  %call656 = call i64 @Lexer.make_token(i64 %self655, i64 76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %call3), !dbg !107
  store i64 %call656, ptr %tok, align 8, !dbg !107, !tbaa !9
  %self657 = load i64, ptr %self, align 8, !dbg !107, !tbaa !9
  %call658 = call i64 @Lexer.advance(i64 %self657), !dbg !107
  br label %merge648, !dbg !107

merge648:                                         ; preds = %else647, %then646
  %ifval659 = phi i64 [ %call654, %then646 ], [ %call658, %else647 ], !dbg !107
  br label %merge640, !dbg !107

then667:                                          ; preds = %else639
  %self670 = load i64, ptr %self, align 8, !dbg !107, !tbaa !9
  %call671 = call i64 @Lexer.peek(i64 %self670), !dbg !107
  %eq672 = icmp eq i64 %call671, 61, !dbg !107
  %eq.i64673 = zext i1 %eq672 to i64, !dbg !107
  %cond674 = trunc i64 %eq.i64673 to i1, !dbg !107
  br i1 %cond674, label %then675, label %else676, !dbg !107

else668:                                          ; preds = %else639
  %self689 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %s.ptr690 = inttoptr i64 %self689 to ptr, !dbg !109
  %field691 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr690, i32 0, i32 4, !dbg !109
  %ch692 = load i64, ptr %field691, align 8, !dbg !109
  %eq693 = icmp eq i64 %ch692, 38, !dbg !109
  %eq.i64694 = zext i1 %eq693 to i64, !dbg !109
  %cond695 = trunc i64 %eq.i64694 to i1, !dbg !109
  br i1 %cond695, label %then696, label %else697, !dbg !109

merge669:                                         ; preds = %merge698, %merge677
  %ifval932 = phi i64 [ %ifval688, %merge677 ], [ %ifval931, %merge698 ], !dbg !65
  br label %merge640, !dbg !65

then675:                                          ; preds = %then667
  %self678 = load i64, ptr %self, align 8, !dbg !107, !tbaa !9
  %call679 = call i64 @Lexer.advance(i64 %self678), !dbg !107
  %self680 = load i64, ptr %self, align 8, !dbg !110, !tbaa !9
  %call681 = call i64 @Lexer.make_token(i64 %self680, i64 88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %call3), !dbg !110
  store i64 %call681, ptr %tok, align 8, !dbg !110, !tbaa !9
  %self682 = load i64, ptr %self, align 8, !dbg !110, !tbaa !9
  %call683 = call i64 @Lexer.advance(i64 %self682), !dbg !110
  br label %merge677, !dbg !110

else676:                                          ; preds = %then667
  %self684 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %call685 = call i64 @Lexer.make_token(i64 %self684, i64 77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call3), !dbg !109
  store i64 %call685, ptr %tok, align 8, !dbg !109, !tbaa !9
  %self686 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %call687 = call i64 @Lexer.advance(i64 %self686), !dbg !109
  br label %merge677, !dbg !109

merge677:                                         ; preds = %else676, %then675
  %ifval688 = phi i64 [ %call683, %then675 ], [ %call687, %else676 ], !dbg !109
  br label %merge669, !dbg !109

then696:                                          ; preds = %else668
  %self699 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %call700 = call i64 @Lexer.peek(i64 %self699), !dbg !109
  %eq701 = icmp eq i64 %call700, 38, !dbg !109
  %eq.i64702 = zext i1 %eq701 to i64, !dbg !109
  %cond703 = trunc i64 %eq.i64702 to i1, !dbg !109
  br i1 %cond703, label %then704, label %else705, !dbg !109

else697:                                          ; preds = %else668
  %self734 = load i64, ptr %self, align 8, !dbg !111, !tbaa !9
  %s.ptr735 = inttoptr i64 %self734 to ptr, !dbg !111
  %field736 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr735, i32 0, i32 4, !dbg !111
  %ch737 = load i64, ptr %field736, align 8, !dbg !111
  %eq738 = icmp eq i64 %ch737, 124, !dbg !111
  %eq.i64739 = zext i1 %eq738 to i64, !dbg !111
  %cond740 = trunc i64 %eq.i64739 to i1, !dbg !111
  br i1 %cond740, label %then741, label %else742, !dbg !111

merge698:                                         ; preds = %merge743, %merge706
  %ifval931 = phi i64 [ %ifval733, %merge706 ], [ %ifval930, %merge743 ], !dbg !65
  br label %merge669, !dbg !65

then704:                                          ; preds = %then696
  %call707 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !109
  %self708 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %call709 = call i64 @Lexer.advance(i64 %self708), !dbg !109
  %self710 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %call711 = call i64 @Lexer.advance(i64 %self710), !dbg !109
  %self712 = load i64, ptr %self, align 8, !dbg !112, !tbaa !9
  %call713 = call i64 @Lexer.make_token(i64 %self712, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %call3), !dbg !112
  store i64 %call713, ptr %tok, align 8, !dbg !112, !tbaa !9
  br label %merge706, !dbg !112

else705:                                          ; preds = %then696
  %self714 = load i64, ptr %self, align 8, !dbg !112, !tbaa !9
  %call715 = call i64 @Lexer.peek(i64 %self714), !dbg !112
  %eq716 = icmp eq i64 %call715, 61, !dbg !112
  %eq.i64717 = zext i1 %eq716 to i64, !dbg !112
  %cond718 = trunc i64 %eq.i64717 to i1, !dbg !112
  br i1 %cond718, label %then719, label %else720, !dbg !112

merge706:                                         ; preds = %merge721, %then704
  %ifval733 = phi i64 [ %call713, %then704 ], [ %ifval732, %merge721 ], !dbg !111
  br label %merge698, !dbg !111

then719:                                          ; preds = %else705
  %self722 = load i64, ptr %self, align 8, !dbg !112, !tbaa !9
  %call723 = call i64 @Lexer.advance(i64 %self722), !dbg !112
  %self724 = load i64, ptr %self, align 8, !dbg !113, !tbaa !9
  %call725 = call i64 @Lexer.make_token(i64 %self724, i64 89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %call3), !dbg !113
  store i64 %call725, ptr %tok, align 8, !dbg !113, !tbaa !9
  %self726 = load i64, ptr %self, align 8, !dbg !113, !tbaa !9
  %call727 = call i64 @Lexer.advance(i64 %self726), !dbg !113
  br label %merge721, !dbg !113

else720:                                          ; preds = %else705
  %self728 = load i64, ptr %self, align 8, !dbg !111, !tbaa !9
  %call729 = call i64 @Lexer.make_token(i64 %self728, i64 78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %call3), !dbg !111
  store i64 %call729, ptr %tok, align 8, !dbg !111, !tbaa !9
  %self730 = load i64, ptr %self, align 8, !dbg !111, !tbaa !9
  %call731 = call i64 @Lexer.advance(i64 %self730), !dbg !111
  br label %merge721, !dbg !111

merge721:                                         ; preds = %else720, %then719
  %ifval732 = phi i64 [ %call727, %then719 ], [ %call731, %else720 ], !dbg !111
  br label %merge706, !dbg !111

then741:                                          ; preds = %else697
  %self744 = load i64, ptr %self, align 8, !dbg !111, !tbaa !9
  %call745 = call i64 @Lexer.peek(i64 %self744), !dbg !111
  %eq746 = icmp eq i64 %call745, 61, !dbg !111
  %eq.i64747 = zext i1 %eq746 to i64, !dbg !111
  %cond748 = trunc i64 %eq.i64747 to i1, !dbg !111
  br i1 %cond748, label %then749, label %else750, !dbg !111

else742:                                          ; preds = %else697
  %self763 = load i64, ptr %self, align 8, !dbg !114, !tbaa !9
  %s.ptr764 = inttoptr i64 %self763 to ptr, !dbg !114
  %field765 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr764, i32 0, i32 4, !dbg !114
  %ch766 = load i64, ptr %field765, align 8, !dbg !114
  %eq767 = icmp eq i64 %ch766, 94, !dbg !114
  %eq.i64768 = zext i1 %eq767 to i64, !dbg !114
  %cond769 = trunc i64 %eq.i64768 to i1, !dbg !114
  br i1 %cond769, label %then770, label %else771, !dbg !114

merge743:                                         ; preds = %merge772, %merge751
  %ifval930 = phi i64 [ %ifval762, %merge751 ], [ %ifval929, %merge772 ], !dbg !65
  br label %merge698, !dbg !65

then749:                                          ; preds = %then741
  %self752 = load i64, ptr %self, align 8, !dbg !111, !tbaa !9
  %call753 = call i64 @Lexer.advance(i64 %self752), !dbg !111
  %self754 = load i64, ptr %self, align 8, !dbg !115, !tbaa !9
  %call755 = call i64 @Lexer.make_token(i64 %self754, i64 90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %call3), !dbg !115
  store i64 %call755, ptr %tok, align 8, !dbg !115, !tbaa !9
  %self756 = load i64, ptr %self, align 8, !dbg !115, !tbaa !9
  %call757 = call i64 @Lexer.advance(i64 %self756), !dbg !115
  br label %merge751, !dbg !115

else750:                                          ; preds = %then741
  %self758 = load i64, ptr %self, align 8, !dbg !114, !tbaa !9
  %call759 = call i64 @Lexer.make_token(i64 %self758, i64 79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %call3), !dbg !114
  store i64 %call759, ptr %tok, align 8, !dbg !114, !tbaa !9
  %self760 = load i64, ptr %self, align 8, !dbg !114, !tbaa !9
  %call761 = call i64 @Lexer.advance(i64 %self760), !dbg !114
  br label %merge751, !dbg !114

merge751:                                         ; preds = %else750, %then749
  %ifval762 = phi i64 [ %call757, %then749 ], [ %call761, %else750 ], !dbg !114
  br label %merge743, !dbg !114

then770:                                          ; preds = %else742
  %self773 = load i64, ptr %self, align 8, !dbg !114, !tbaa !9
  %call774 = call i64 @Lexer.peek(i64 %self773), !dbg !114
  %eq775 = icmp eq i64 %call774, 61, !dbg !114
  %eq.i64776 = zext i1 %eq775 to i64, !dbg !114
  %cond777 = trunc i64 %eq.i64776 to i1, !dbg !114
  br i1 %cond777, label %then778, label %else779, !dbg !114

else771:                                          ; preds = %else742
  %self792 = load i64, ptr %self, align 8, !dbg !116, !tbaa !9
  %s.ptr793 = inttoptr i64 %self792 to ptr, !dbg !116
  %field794 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr793, i32 0, i32 4, !dbg !116
  %ch795 = load i64, ptr %field794, align 8, !dbg !116
  %eq796 = icmp eq i64 %ch795, 63, !dbg !116
  %eq.i64797 = zext i1 %eq796 to i64, !dbg !116
  %cond798 = trunc i64 %eq.i64797 to i1, !dbg !116
  br i1 %cond798, label %then799, label %else800, !dbg !116

merge772:                                         ; preds = %merge801, %merge780
  %ifval929 = phi i64 [ %ifval791, %merge780 ], [ %ifval928, %merge801 ], !dbg !65
  br label %merge743, !dbg !65

then778:                                          ; preds = %then770
  %self781 = load i64, ptr %self, align 8, !dbg !114, !tbaa !9
  %call782 = call i64 @Lexer.advance(i64 %self781), !dbg !114
  %self783 = load i64, ptr %self, align 8, !dbg !117, !tbaa !9
  %call784 = call i64 @Lexer.make_token(i64 %self783, i64 91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %call3), !dbg !117
  store i64 %call784, ptr %tok, align 8, !dbg !117, !tbaa !9
  %self785 = load i64, ptr %self, align 8, !dbg !117, !tbaa !9
  %call786 = call i64 @Lexer.advance(i64 %self785), !dbg !117
  br label %merge780, !dbg !117

else779:                                          ; preds = %then770
  %self787 = load i64, ptr %self, align 8, !dbg !116, !tbaa !9
  %call788 = call i64 @Lexer.make_token(i64 %self787, i64 80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %call3), !dbg !116
  store i64 %call788, ptr %tok, align 8, !dbg !116, !tbaa !9
  %self789 = load i64, ptr %self, align 8, !dbg !116, !tbaa !9
  %call790 = call i64 @Lexer.advance(i64 %self789), !dbg !116
  br label %merge780, !dbg !116

merge780:                                         ; preds = %else779, %then778
  %ifval791 = phi i64 [ %call786, %then778 ], [ %call790, %else779 ], !dbg !116
  br label %merge772, !dbg !116

then799:                                          ; preds = %else771
  %self802 = load i64, ptr %self, align 8, !dbg !116, !tbaa !9
  %call803 = call i64 @Lexer.peek(i64 %self802), !dbg !116
  %eq804 = icmp eq i64 %call803, 63, !dbg !116
  %eq.i64805 = zext i1 %eq804 to i64, !dbg !116
  %cond806 = trunc i64 %eq.i64805 to i1, !dbg !116
  br i1 %cond806, label %then807, label %else808, !dbg !116

else800:                                          ; preds = %else771
  %self821 = load i64, ptr %self, align 8, !dbg !118, !tbaa !9
  %s.ptr822 = inttoptr i64 %self821 to ptr, !dbg !118
  %field823 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr822, i32 0, i32 4, !dbg !118
  %ch824 = load i64, ptr %field823, align 8, !dbg !118
  %eq825 = icmp eq i64 %ch824, 64, !dbg !118
  %eq.i64826 = zext i1 %eq825 to i64, !dbg !118
  %cond827 = trunc i64 %eq.i64826 to i1, !dbg !118
  br i1 %cond827, label %then828, label %else829, !dbg !118

merge801:                                         ; preds = %merge830, %merge809
  %ifval928 = phi i64 [ %ifval820, %merge809 ], [ %ifval927, %merge830 ], !dbg !65
  br label %merge772, !dbg !65

then807:                                          ; preds = %then799
  %self810 = load i64, ptr %self, align 8, !dbg !116, !tbaa !9
  %call811 = call i64 @Lexer.advance(i64 %self810), !dbg !116
  %self812 = load i64, ptr %self, align 8, !dbg !119, !tbaa !9
  %call813 = call i64 @Lexer.make_token(i64 %self812, i64 94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 %call3), !dbg !119
  store i64 %call813, ptr %tok, align 8, !dbg !119, !tbaa !9
  %self814 = load i64, ptr %self, align 8, !dbg !119, !tbaa !9
  %call815 = call i64 @Lexer.advance(i64 %self814), !dbg !119
  br label %merge809, !dbg !119

else808:                                          ; preds = %then799
  %self816 = load i64, ptr %self, align 8, !dbg !118, !tbaa !9
  %call817 = call i64 @Lexer.make_token(i64 %self816, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %call3), !dbg !118
  store i64 %call817, ptr %tok, align 8, !dbg !118, !tbaa !9
  %self818 = load i64, ptr %self, align 8, !dbg !118, !tbaa !9
  %call819 = call i64 @Lexer.advance(i64 %self818), !dbg !118
  br label %merge809, !dbg !118

merge809:                                         ; preds = %else808, %then807
  %ifval820 = phi i64 [ %call815, %then807 ], [ %call819, %else808 ], !dbg !118
  br label %merge801, !dbg !118

then828:                                          ; preds = %else800
  %self831 = load i64, ptr %self, align 8, !dbg !120, !tbaa !9
  %call832 = call i64 @Lexer.make_token(i64 %self831, i64 97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %call3), !dbg !120
  store i64 %call832, ptr %tok, align 8, !dbg !120, !tbaa !9
  %self833 = load i64, ptr %self, align 8, !dbg !120, !tbaa !9
  %call834 = call i64 @Lexer.advance(i64 %self833), !dbg !120
  br label %merge830, !dbg !120

else829:                                          ; preds = %else800
  %self835 = load i64, ptr %self, align 8, !dbg !120, !tbaa !9
  %s.ptr836 = inttoptr i64 %self835 to ptr, !dbg !120
  %field837 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr836, i32 0, i32 4, !dbg !120
  %ch838 = load i64, ptr %field837, align 8, !dbg !120
  %eq839 = icmp eq i64 %ch838, 39, !dbg !120
  %eq.i64840 = zext i1 %eq839 to i64, !dbg !120
  %cond841 = trunc i64 %eq.i64840 to i1, !dbg !120
  br i1 %cond841, label %then842, label %else843, !dbg !120

merge830:                                         ; preds = %merge844, %then828
  %ifval927 = phi i64 [ %call834, %then828 ], [ %ifval926, %merge844 ], !dbg !65
  br label %merge801, !dbg !65

then842:                                          ; preds = %else829
  %self845 = load i64, ptr %self, align 8, !dbg !121, !tbaa !9
  %call846 = call i64 @Lexer.scan_char_literal(i64 %self845, i64 %call3), !dbg !121
  store i64 %call846, ptr %tok, align 8, !dbg !121, !tbaa !9
  br label %merge844, !dbg !121

else843:                                          ; preds = %else829
  %self847 = load i64, ptr %self, align 8, !dbg !121, !tbaa !9
  %s.ptr848 = inttoptr i64 %self847 to ptr, !dbg !121
  %field849 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr848, i32 0, i32 4, !dbg !121
  %ch850 = load i64, ptr %field849, align 8, !dbg !121
  %eq851 = icmp eq i64 %ch850, 34, !dbg !121
  %eq.i64852 = zext i1 %eq851 to i64, !dbg !121
  %cond853 = trunc i64 %eq.i64852 to i1, !dbg !121
  br i1 %cond853, label %then854, label %else855, !dbg !121

merge844:                                         ; preds = %merge856, %then842
  %ifval926 = phi i64 [ %call846, %then842 ], [ %ifval925, %merge856 ], !dbg !65
  br label %merge830, !dbg !65

then854:                                          ; preds = %else843
  %self857 = load i64, ptr %self, align 8, !dbg !122, !tbaa !9
  %call858 = call i64 @Lexer.scan_string(i64 %self857, i64 %call3), !dbg !122
  store i64 %call858, ptr %tok, align 8, !dbg !122, !tbaa !9
  br label %merge856, !dbg !122

else855:                                          ; preds = %else843
  %self859 = load i64, ptr %self, align 8, !dbg !122, !tbaa !9
  %s.ptr860 = inttoptr i64 %self859 to ptr, !dbg !122
  %field861 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr860, i32 0, i32 4, !dbg !122
  %ch862 = load i64, ptr %field861, align 8, !dbg !122
  %call863 = call i64 @is_digit(i64 %ch862), !dbg !122
  %cond864 = trunc i64 %call863 to i1, !dbg !122
  br i1 %cond864, label %then865, label %else866, !dbg !122

merge856:                                         ; preds = %merge867, %then854
  %ifval925 = phi i64 [ %call858, %then854 ], [ %ifval924, %merge867 ], !dbg !65
  br label %merge844, !dbg !65

then865:                                          ; preds = %else855
  %self868 = load i64, ptr %self, align 8, !dbg !123, !tbaa !9
  %call869 = call i64 @Lexer.scan_number(i64 %self868, i64 %call3), !dbg !123
  store i64 %call869, ptr %tok, align 8, !dbg !123, !tbaa !9
  br label %merge867, !dbg !123

else866:                                          ; preds = %else855
  %self870 = load i64, ptr %self, align 8, !dbg !123, !tbaa !9
  %s.ptr871 = inttoptr i64 %self870 to ptr, !dbg !123
  %field872 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr871, i32 0, i32 4, !dbg !123
  %ch873 = load i64, ptr %field872, align 8, !dbg !123
  %call874 = call i64 @is_ident_start(i64 %ch873), !dbg !123
  %cond875 = trunc i64 %call874 to i1, !dbg !123
  br i1 %cond875, label %then876, label %else877, !dbg !123

merge867:                                         ; preds = %merge878, %then865
  %ifval924 = phi i64 [ %call869, %then865 ], [ %ifval923, %merge878 ], !dbg !65
  br label %merge856, !dbg !65

then876:                                          ; preds = %else866
  %self879 = load i64, ptr %self, align 8, !dbg !124, !tbaa !9
  %call880 = call i64 @Lexer.scan_ident(i64 %self879, i64 %call3), !dbg !124
  store i64 %call880, ptr %tok, align 8, !dbg !124, !tbaa !9
  %tok881 = load i64, ptr %tok, align 8, !dbg !125, !tbaa !9
  %call882 = call i64 @Token.__field_get_lexeme(i64 %tok881), !dbg !125
  %lex = alloca i64, align 8, !dbg !125
  store i64 %call882, ptr %lex, align 8, !dbg !125
    #dbg_declare(ptr %lex, !53, !DIExpression(), !126)
  %call883 = call i64 @strlen(i64 %call882), !dbg !125
  %eq884 = icmp eq i64 %call883, 1, !dbg !125
  %eq.i64885 = zext i1 %eq884 to i64, !dbg !125
  %and.l = trunc i64 %eq.i64885 to i1, !dbg !125
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !125

else877:                                          ; preds = %else866
  %self907 = load i64, ptr %self, align 8, !dbg !65, !tbaa !9
  %self908 = load i64, ptr %self, align 8, !dbg !65, !tbaa !9
  %s.ptr909 = inttoptr i64 %self908 to ptr, !dbg !65
  %field910 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr909, i32 0, i32 0, !dbg !65
  %source = load i64, ptr %field910, align 8, !dbg !65
  %self911 = load i64, ptr %self, align 8, !dbg !65, !tbaa !9
  %s.ptr912 = inttoptr i64 %self911 to ptr, !dbg !65
  %field913 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr912, i32 0, i32 2, !dbg !65
  %pos914 = load i64, ptr %field913, align 8, !dbg !65
  %self915 = load i64, ptr %self, align 8, !dbg !65, !tbaa !9
  %s.ptr916 = inttoptr i64 %self915 to ptr, !dbg !65
  %field917 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr916, i32 0, i32 2, !dbg !65
  %pos918 = load i64, ptr %field917, align 8, !dbg !65
  %add = add i64 %pos918, 1, !dbg !65
  %call919 = call i64 @slice(i64 %source, i64 %pos914, i64 %add), !dbg !65
  %call920 = call i64 @Lexer.make_token(i64 %self907, i64 0, i64 %call919, i64 %call3), !dbg !65
  store i64 %call920, ptr %tok, align 8, !dbg !65, !tbaa !9
  %self921 = load i64, ptr %self, align 8, !dbg !65, !tbaa !9
  %call922 = call i64 @Lexer.advance(i64 %self921), !dbg !65
  br label %merge878, !dbg !65

merge878:                                         ; preds = %else877, %merge903
  %ifval923 = phi i64 [ %ifval906, %merge903 ], [ %call922, %else877 ], !dbg !65
  br label %merge867, !dbg !65

and.rhs:                                          ; preds = %then876
  %call886 = call i64 @byte_at(i64 %call882, i64 0), !dbg !125
  %eq887 = icmp eq i64 %call886, 114, !dbg !125
  %eq.i64888 = zext i1 %eq887 to i64, !dbg !125
  %and.r = trunc i64 %eq.i64888 to i1, !dbg !125
  br label %and.merge, !dbg !125

and.merge:                                        ; preds = %and.rhs, %then876
  %and = phi i64 [ 0, %then876 ], [ %eq.i64888, %and.rhs ], !dbg !125
  %and.l889 = trunc i64 %and to i1, !dbg !125
  br i1 %and.l889, label %and.rhs890, label %and.merge891, !dbg !125

and.rhs890:                                       ; preds = %and.merge
  %self892 = load i64, ptr %self, align 8, !dbg !125, !tbaa !9
  %s.ptr893 = inttoptr i64 %self892 to ptr, !dbg !125
  %field894 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr893, i32 0, i32 4, !dbg !125
  %ch895 = load i64, ptr %field894, align 8, !dbg !125
  %eq896 = icmp eq i64 %ch895, 34, !dbg !125
  %eq.i64897 = zext i1 %eq896 to i64, !dbg !125
  %and.r898 = trunc i64 %eq.i64897 to i1, !dbg !125
  br label %and.merge891, !dbg !125

and.merge891:                                     ; preds = %and.rhs890, %and.merge
  %and899 = phi i64 [ 0, %and.merge ], [ %eq.i64897, %and.rhs890 ], !dbg !125
  %cond900 = trunc i64 %and899 to i1, !dbg !125
  br i1 %cond900, label %then901, label %else902, !dbg !125

then901:                                          ; preds = %and.merge891
  %self904 = load i64, ptr %self, align 8, !dbg !127, !tbaa !9
  %call905 = call i64 @Lexer.scan_raw_string(i64 %self904, i64 %call3), !dbg !127
  store i64 %call905, ptr %tok, align 8, !dbg !127, !tbaa !9
  br label %merge903, !dbg !127

else902:                                          ; preds = %and.merge891
  br label %merge903, !dbg !127

merge903:                                         ; preds = %else902, %then901
  %ifval906 = phi i64 [ %call905, %then901 ], [ 0, %else902 ], !dbg !127
  br label %merge878, !dbg !127
}

declare i64 @List.push(i64, i64)

declare i64 @Token.__field_get_kind(i64)

define i64 @Lexer.skip_whitespace_and_comments(i64 %0) !dbg !128 {
entry:
  %self = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %self, align 8, !dbg !131
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %post.break, %while.end79, %while.end35, %entry
  br i1 true, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  br label %while.cond1, !dbg !134

while.end:                                        ; preds = %merge72, %while.cond
  ret i64 0, !dbg !135

while.cond1:                                      ; preds = %while.body2, %while.body
  %self4 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %s.ptr = inttoptr i64 %self4 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !134
  %ch = load i64, ptr %field, align 8, !dbg !134
  %eq = icmp eq i64 %ch, 32, !dbg !134
  %eq.i64 = zext i1 %eq to i64, !dbg !134
  %or.l = trunc i64 %eq.i64 to i1, !dbg !134
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !134

while.body2:                                      ; preds = %or.merge13
  %self21 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %call = call i64 @Lexer.advance(i64 %self21), !dbg !134
  br label %while.cond1, !dbg !134

while.end3:                                       ; preds = %or.merge13
  %self22 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %s.ptr23 = inttoptr i64 %self22 to ptr, !dbg !134
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 4, !dbg !134
  %ch25 = load i64, ptr %field24, align 8, !dbg !134
  %eq26 = icmp eq i64 %ch25, 47, !dbg !134
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !134
  %and.l = trunc i64 %eq.i6427 to i1, !dbg !134
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !134

or.rhs:                                           ; preds = %while.cond1
  %self5 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !134
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !134
  %ch8 = load i64, ptr %field7, align 8, !dbg !134
  %eq9 = icmp eq i64 %ch8, 9, !dbg !134
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !134
  br label %or.merge, !dbg !134

or.merge:                                         ; preds = %or.rhs, %while.cond1
  %or = phi i64 [ 1, %while.cond1 ], [ %eq.i6410, %or.rhs ], !dbg !134
  %or.l11 = trunc i64 %or to i1, !dbg !134
  br i1 %or.l11, label %or.merge13, label %or.rhs12, !dbg !134

or.rhs12:                                         ; preds = %or.merge
  %self14 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %s.ptr15 = inttoptr i64 %self14 to ptr, !dbg !134
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 4, !dbg !134
  %ch17 = load i64, ptr %field16, align 8, !dbg !134
  %eq18 = icmp eq i64 %ch17, 13, !dbg !134
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !134
  br label %or.merge13, !dbg !134

or.merge13:                                       ; preds = %or.rhs12, %or.merge
  %or20 = phi i64 [ 1, %or.merge ], [ %eq.i6419, %or.rhs12 ], !dbg !134
  %cond = trunc i64 %or20 to i1, !dbg !134
  br i1 %cond, label %while.body2, label %while.end3, !dbg !134

and.rhs:                                          ; preds = %while.end3
  %self28 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %call29 = call i64 @Lexer.peek(i64 %self28), !dbg !134
  %eq30 = icmp eq i64 %call29, 47, !dbg !134
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !134
  %and.r = trunc i64 %eq.i6431 to i1, !dbg !134
  br label %and.merge, !dbg !134

and.merge:                                        ; preds = %and.rhs, %while.end3
  %and = phi i64 [ 0, %while.end3 ], [ %eq.i6431, %and.rhs ], !dbg !134
  %cond32 = trunc i64 %and to i1, !dbg !134
  br i1 %cond32, label %then, label %else, !dbg !134

then:                                             ; preds = %and.merge
  br label %while.cond33, !dbg !136

else:                                             ; preds = %and.merge
  br label %merge, !dbg !137

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !137
  %self54 = load i64, ptr %self, align 8, !dbg !137, !tbaa !9
  %s.ptr55 = inttoptr i64 %self54 to ptr, !dbg !137
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 4, !dbg !137
  %ch57 = load i64, ptr %field56, align 8, !dbg !137
  %eq58 = icmp eq i64 %ch57, 47, !dbg !137
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !137
  %and.l60 = trunc i64 %eq.i6459 to i1, !dbg !137
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !137

while.cond33:                                     ; preds = %while.body34, %then
  %self36 = load i64, ptr %self, align 8, !dbg !136, !tbaa !9
  %s.ptr37 = inttoptr i64 %self36 to ptr, !dbg !136
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !136
  %ch39 = load i64, ptr %field38, align 8, !dbg !136
  %ne = icmp ne i64 %ch39, 10, !dbg !136
  %ne.i64 = zext i1 %ne to i64, !dbg !136
  %and.l40 = trunc i64 %ne.i64 to i1, !dbg !136
  br i1 %and.l40, label %and.rhs41, label %and.merge42, !dbg !136

while.body34:                                     ; preds = %and.merge42
  %self52 = load i64, ptr %self, align 8, !dbg !136, !tbaa !9
  %call53 = call i64 @Lexer.advance(i64 %self52), !dbg !136
  br label %while.cond33, !dbg !136

while.end35:                                      ; preds = %and.merge42
  br label %while.cond, !dbg !137

and.rhs41:                                        ; preds = %while.cond33
  %self43 = load i64, ptr %self, align 8, !dbg !136, !tbaa !9
  %s.ptr44 = inttoptr i64 %self43 to ptr, !dbg !136
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !136
  %ch46 = load i64, ptr %field45, align 8, !dbg !136
  %ne47 = icmp ne i64 %ch46, -1, !dbg !136
  %ne.i6448 = zext i1 %ne47 to i64, !dbg !136
  %and.r49 = trunc i64 %ne.i6448 to i1, !dbg !136
  br label %and.merge42, !dbg !136

and.merge42:                                      ; preds = %and.rhs41, %while.cond33
  %and50 = phi i64 [ 0, %while.cond33 ], [ %ne.i6448, %and.rhs41 ], !dbg !136
  %cond51 = trunc i64 %and50 to i1, !dbg !136
  br i1 %cond51, label %while.body34, label %while.end35, !dbg !136

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !137

and.rhs61:                                        ; preds = %merge
  %self63 = load i64, ptr %self, align 8, !dbg !137, !tbaa !9
  %call64 = call i64 @Lexer.peek(i64 %self63), !dbg !137
  %eq65 = icmp eq i64 %call64, 42, !dbg !137
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !137
  %and.r67 = trunc i64 %eq.i6466 to i1, !dbg !137
  br label %and.merge62, !dbg !137

and.merge62:                                      ; preds = %and.rhs61, %merge
  %and68 = phi i64 [ 0, %merge ], [ %eq.i6466, %and.rhs61 ], !dbg !137
  %cond69 = trunc i64 %and68 to i1, !dbg !137
  br i1 %cond69, label %then70, label %else71, !dbg !137

then70:                                           ; preds = %and.merge62
  %self73 = load i64, ptr %self, align 8, !dbg !137, !tbaa !9
  %call74 = call i64 @Lexer.advance(i64 %self73), !dbg !137
  %self75 = load i64, ptr %self, align 8, !dbg !137, !tbaa !9
  %call76 = call i64 @Lexer.advance(i64 %self75), !dbg !137
  %depth = alloca i64, align 8, !dbg !138
  store i64 1, ptr %depth, align 8, !dbg !138, !tbaa !9
    #dbg_declare(ptr %depth, !130, !DIExpression(), !139)
  br label %while.cond77, !dbg !140

else71:                                           ; preds = %and.merge62
  br label %merge72, !dbg !141

merge72:                                          ; preds = %else71, %post.cont157
  %ifval158 = phi i64 [ 0, %post.cont157 ], [ 0, %else71 ], !dbg !141
  br label %while.end, !dbg !135

while.cond77:                                     ; preds = %merge111, %then70
  %depth80 = load i64, ptr %depth, align 8, !dbg !140, !tbaa !9
  %gt = icmp sgt i64 %depth80, 0, !dbg !140
  %gt.i64 = zext i1 %gt to i64, !dbg !140
  %and.l81 = trunc i64 %gt.i64 to i1, !dbg !140
  br i1 %and.l81, label %and.rhs82, label %and.merge83, !dbg !140

while.body78:                                     ; preds = %and.merge83
  %self93 = load i64, ptr %self, align 8, !dbg !140, !tbaa !9
  %s.ptr94 = inttoptr i64 %self93 to ptr, !dbg !140
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 4, !dbg !140
  %ch96 = load i64, ptr %field95, align 8, !dbg !140
  %eq97 = icmp eq i64 %ch96, 47, !dbg !140
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !140
  %and.l99 = trunc i64 %eq.i6498 to i1, !dbg !140
  br i1 %and.l99, label %and.rhs100, label %and.merge101, !dbg !140

while.end79:                                      ; preds = %and.merge83
  br label %while.cond, !dbg !141

and.rhs82:                                        ; preds = %while.cond77
  %self84 = load i64, ptr %self, align 8, !dbg !140, !tbaa !9
  %s.ptr85 = inttoptr i64 %self84 to ptr, !dbg !140
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 4, !dbg !140
  %ch87 = load i64, ptr %field86, align 8, !dbg !140
  %ne88 = icmp ne i64 %ch87, -1, !dbg !140
  %ne.i6489 = zext i1 %ne88 to i64, !dbg !140
  %and.r90 = trunc i64 %ne.i6489 to i1, !dbg !140
  br label %and.merge83, !dbg !140

and.merge83:                                      ; preds = %and.rhs82, %while.cond77
  %and91 = phi i64 [ 0, %while.cond77 ], [ %ne.i6489, %and.rhs82 ], !dbg !140
  %cond92 = trunc i64 %and91 to i1, !dbg !140
  br i1 %cond92, label %while.body78, label %while.end79, !dbg !140

and.rhs100:                                       ; preds = %while.body78
  %self102 = load i64, ptr %self, align 8, !dbg !140, !tbaa !9
  %call103 = call i64 @Lexer.peek(i64 %self102), !dbg !140
  %eq104 = icmp eq i64 %call103, 42, !dbg !140
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !140
  %and.r106 = trunc i64 %eq.i64105 to i1, !dbg !140
  br label %and.merge101, !dbg !140

and.merge101:                                     ; preds = %and.rhs100, %while.body78
  %and107 = phi i64 [ 0, %while.body78 ], [ %eq.i64105, %and.rhs100 ], !dbg !140
  %cond108 = trunc i64 %and107 to i1, !dbg !140
  br i1 %cond108, label %then109, label %else110, !dbg !140

then109:                                          ; preds = %and.merge101
  %self112 = load i64, ptr %self, align 8, !dbg !140, !tbaa !9
  %call113 = call i64 @Lexer.advance(i64 %self112), !dbg !140
  %self114 = load i64, ptr %self, align 8, !dbg !140, !tbaa !9
  %call115 = call i64 @Lexer.advance(i64 %self114), !dbg !140
  %cur = load i64, ptr %depth, align 8, !dbg !142
  %addaug = add i64 %cur, 1, !dbg !142
  store i64 %addaug, ptr %depth, align 8, !dbg !142, !tbaa !9
  br label %merge111, !dbg !142

else110:                                          ; preds = %and.merge101
  %self116 = load i64, ptr %self, align 8, !dbg !142, !tbaa !9
  %s.ptr117 = inttoptr i64 %self116 to ptr, !dbg !142
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 4, !dbg !142
  %ch119 = load i64, ptr %field118, align 8, !dbg !142
  %eq120 = icmp eq i64 %ch119, 42, !dbg !142
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !142
  %and.l122 = trunc i64 %eq.i64121 to i1, !dbg !142
  br i1 %and.l122, label %and.rhs123, label %and.merge124, !dbg !142

merge111:                                         ; preds = %merge134, %then109
  %ifval156 = phi i64 [ 1, %then109 ], [ %ifval155, %merge134 ], !dbg !143
  br label %while.cond77, !dbg !143

and.rhs123:                                       ; preds = %else110
  %self125 = load i64, ptr %self, align 8, !dbg !142, !tbaa !9
  %call126 = call i64 @Lexer.peek(i64 %self125), !dbg !142
  %eq127 = icmp eq i64 %call126, 47, !dbg !142
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !142
  %and.r129 = trunc i64 %eq.i64128 to i1, !dbg !142
  br label %and.merge124, !dbg !142

and.merge124:                                     ; preds = %and.rhs123, %else110
  %and130 = phi i64 [ 0, %else110 ], [ %eq.i64128, %and.rhs123 ], !dbg !142
  %cond131 = trunc i64 %and130 to i1, !dbg !142
  br i1 %cond131, label %then132, label %else133, !dbg !142

then132:                                          ; preds = %and.merge124
  %self135 = load i64, ptr %self, align 8, !dbg !142, !tbaa !9
  %call136 = call i64 @Lexer.advance(i64 %self135), !dbg !142
  %self137 = load i64, ptr %self, align 8, !dbg !142, !tbaa !9
  %call138 = call i64 @Lexer.advance(i64 %self137), !dbg !142
  %cur139 = load i64, ptr %depth, align 8, !dbg !143
  %subaug = sub i64 %cur139, 1, !dbg !143
  store i64 %subaug, ptr %depth, align 8, !dbg !143, !tbaa !9
  br label %merge134, !dbg !143

else133:                                          ; preds = %and.merge124
  %self140 = load i64, ptr %self, align 8, !dbg !143, !tbaa !9
  %s.ptr141 = inttoptr i64 %self140 to ptr, !dbg !143
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 4, !dbg !143
  %ch143 = load i64, ptr %field142, align 8, !dbg !143
  %eq144 = icmp eq i64 %ch143, 10, !dbg !143
  %eq.i64145 = zext i1 %eq144 to i64, !dbg !143
  %cond146 = trunc i64 %eq.i64145 to i1, !dbg !143
  br i1 %cond146, label %then147, label %else148, !dbg !143

merge134:                                         ; preds = %merge149, %then132
  %ifval155 = phi i64 [ 1, %then132 ], [ %ifval154, %merge149 ], !dbg !143
  br label %merge111, !dbg !143

then147:                                          ; preds = %else133
  %self150 = load i64, ptr %self, align 8, !dbg !143, !tbaa !9
  %call151 = call i64 @Lexer.consume_newline(i64 %self150), !dbg !143
  br label %merge149, !dbg !143

else148:                                          ; preds = %else133
  %self152 = load i64, ptr %self, align 8, !dbg !143, !tbaa !9
  %call153 = call i64 @Lexer.advance(i64 %self152), !dbg !143
  br label %merge149, !dbg !143

merge149:                                         ; preds = %else148, %then147
  %ifval154 = phi i64 [ %call151, %then147 ], [ %call153, %else148 ], !dbg !143
  br label %merge134, !dbg !143

post.cont157:                                     ; No predecessors!
  br label %merge72, !dbg !141

post.break:                                       ; No predecessors!
  br label %while.cond, !dbg !135
}

define i64 @Lexer.consume_newline(i64 %0) !dbg !132 {
entry:
  %self = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %self, align 8, !dbg !67
  %self1 = load i64, ptr %self, align 8, !dbg !67, !tbaa !9
  %call = call i64 @Lexer.advance(i64 %self1), !dbg !67
  %self2 = load i64, ptr %self, align 8, !dbg !144, !tbaa !9
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !144
  %fcur = load i64, ptr %field, align 8, !dbg !144
  %addaug = add i64 %fcur, 1, !dbg !144
  store i64 %addaug, ptr %field, align 8, !dbg !144
  %self3 = load i64, ptr %self, align 8, !dbg !131, !tbaa !9
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !131
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !131
  store i64 1, ptr %field5, align 8, !dbg !131
  ret i64 1, !dbg !131
}

define i64 @Lexer.scan_char_literal(i64 %0, i64 %1) !dbg !145 {
entry:
  %self = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %self, align 8, !dbg !149
  %start_pos = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %start_pos, align 8, !dbg !149
  %self1 = load i64, ptr %self, align 8, !dbg !149, !tbaa !9
  %call = call i64 @Lexer.advance(i64 %self1), !dbg !149
  %val = alloca i64, align 8, !dbg !155
  store i64 0, ptr %val, align 8, !dbg !155, !tbaa !9
    #dbg_declare(ptr %val, !147, !DIExpression(), !156)
  %self2 = load i64, ptr %self, align 8, !dbg !155, !tbaa !9
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !155
  %ch = load i64, ptr %field, align 8, !dbg !155
  %eq = icmp eq i64 %ch, 92, !dbg !155
  %eq.i64 = zext i1 %eq to i64, !dbg !155
  %cond = trunc i64 %eq.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !155, !tbaa !9
  %call4 = call i64 @Lexer.advance(i64 %self3), !dbg !155
  %self5 = load i64, ptr %self, align 8, !dbg !155, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !155
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !155
  %ch8 = load i64, ptr %field7, align 8, !dbg !155
  %eq9 = icmp eq i64 %ch8, -1, !dbg !155
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !155
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !155
  br i1 %cond11, label %then12, label %else13, !dbg !155

else:                                             ; preds = %entry
  %self96 = load i64, ptr %self, align 8, !dbg !157, !tbaa !9
  %s.ptr97 = inttoptr i64 %self96 to ptr, !dbg !157
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 4, !dbg !157
  %ch99 = load i64, ptr %field98, align 8, !dbg !157
  %ne100 = icmp ne i64 %ch99, -1, !dbg !157
  %ne.i64101 = zext i1 %ne100 to i64, !dbg !157
  %and.l = trunc i64 %ne.i64101 to i1, !dbg !157
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !157

merge:                                            ; preds = %merge111, %merge92
  %ifval119 = phi i64 [ %ifval95, %merge92 ], [ %ifval118, %merge111 ], !dbg !158
  %self120 = load i64, ptr %self, align 8, !dbg !158, !tbaa !9
  %s.ptr121 = inttoptr i64 %self120 to ptr, !dbg !158
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 4, !dbg !158
  %ch123 = load i64, ptr %field122, align 8, !dbg !158
  %eq124 = icmp eq i64 %ch123, 39, !dbg !158
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !158
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !158
  br i1 %cond126, label %then127, label %else128, !dbg !158

then12:                                           ; preds = %then
  store i64 0, ptr %val, align 8, !dbg !159, !tbaa !9
  br label %merge14, !dbg !159

else13:                                           ; preds = %then
  %self15 = load i64, ptr %self, align 8, !dbg !159, !tbaa !9
  %s.ptr16 = inttoptr i64 %self15 to ptr, !dbg !159
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !159
  %ch18 = load i64, ptr %field17, align 8, !dbg !159
  %eq19 = icmp eq i64 %ch18, 110, !dbg !159
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !159
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !159
  br i1 %cond21, label %then22, label %else23, !dbg !159

merge14:                                          ; preds = %merge24, %then12
  %ifval84 = phi i64 [ 0, %then12 ], [ %ifval83, %merge24 ], !dbg !157
  %self85 = load i64, ptr %self, align 8, !dbg !157, !tbaa !9
  %s.ptr86 = inttoptr i64 %self85 to ptr, !dbg !157
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 4, !dbg !157
  %ch88 = load i64, ptr %field87, align 8, !dbg !157
  %ne = icmp ne i64 %ch88, -1, !dbg !157
  %ne.i64 = zext i1 %ne to i64, !dbg !157
  %cond89 = trunc i64 %ne.i64 to i1, !dbg !157
  br i1 %cond89, label %then90, label %else91, !dbg !157

then22:                                           ; preds = %else13
  store i64 10, ptr %val, align 8, !dbg !160, !tbaa !9
  br label %merge24, !dbg !160

else23:                                           ; preds = %else13
  %self25 = load i64, ptr %self, align 8, !dbg !160, !tbaa !9
  %s.ptr26 = inttoptr i64 %self25 to ptr, !dbg !160
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 4, !dbg !160
  %ch28 = load i64, ptr %field27, align 8, !dbg !160
  %eq29 = icmp eq i64 %ch28, 116, !dbg !160
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !160
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !160
  br i1 %cond31, label %then32, label %else33, !dbg !160

merge24:                                          ; preds = %merge34, %then22
  %ifval83 = phi i64 [ 10, %then22 ], [ %ifval82, %merge34 ], !dbg !157
  br label %merge14, !dbg !157

then32:                                           ; preds = %else23
  store i64 9, ptr %val, align 8, !dbg !161, !tbaa !9
  br label %merge34, !dbg !161

else33:                                           ; preds = %else23
  %self35 = load i64, ptr %self, align 8, !dbg !161, !tbaa !9
  %s.ptr36 = inttoptr i64 %self35 to ptr, !dbg !161
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 4, !dbg !161
  %ch38 = load i64, ptr %field37, align 8, !dbg !161
  %eq39 = icmp eq i64 %ch38, 114, !dbg !161
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !161
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !161
  br i1 %cond41, label %then42, label %else43, !dbg !161

merge34:                                          ; preds = %merge44, %then32
  %ifval82 = phi i64 [ 9, %then32 ], [ %ifval81, %merge44 ], !dbg !157
  br label %merge24, !dbg !157

then42:                                           ; preds = %else33
  store i64 13, ptr %val, align 8, !dbg !162, !tbaa !9
  br label %merge44, !dbg !162

else43:                                           ; preds = %else33
  %self45 = load i64, ptr %self, align 8, !dbg !162, !tbaa !9
  %s.ptr46 = inttoptr i64 %self45 to ptr, !dbg !162
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 4, !dbg !162
  %ch48 = load i64, ptr %field47, align 8, !dbg !162
  %eq49 = icmp eq i64 %ch48, 48, !dbg !162
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !162
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !162
  br i1 %cond51, label %then52, label %else53, !dbg !162

merge44:                                          ; preds = %merge54, %then42
  %ifval81 = phi i64 [ 13, %then42 ], [ %ifval80, %merge54 ], !dbg !157
  br label %merge34, !dbg !157

then52:                                           ; preds = %else43
  store i64 0, ptr %val, align 8, !dbg !163, !tbaa !9
  br label %merge54, !dbg !163

else53:                                           ; preds = %else43
  %self55 = load i64, ptr %self, align 8, !dbg !163, !tbaa !9
  %s.ptr56 = inttoptr i64 %self55 to ptr, !dbg !163
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 4, !dbg !163
  %ch58 = load i64, ptr %field57, align 8, !dbg !163
  %eq59 = icmp eq i64 %ch58, 92, !dbg !163
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !163
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !163
  br i1 %cond61, label %then62, label %else63, !dbg !163

merge54:                                          ; preds = %merge64, %then52
  %ifval80 = phi i64 [ 0, %then52 ], [ %ifval79, %merge64 ], !dbg !157
  br label %merge44, !dbg !157

then62:                                           ; preds = %else53
  store i64 92, ptr %val, align 8, !dbg !164, !tbaa !9
  br label %merge64, !dbg !164

else63:                                           ; preds = %else53
  %self65 = load i64, ptr %self, align 8, !dbg !164, !tbaa !9
  %s.ptr66 = inttoptr i64 %self65 to ptr, !dbg !164
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 4, !dbg !164
  %ch68 = load i64, ptr %field67, align 8, !dbg !164
  %eq69 = icmp eq i64 %ch68, 39, !dbg !164
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !164
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !164
  br i1 %cond71, label %then72, label %else73, !dbg !164

merge64:                                          ; preds = %merge74, %then62
  %ifval79 = phi i64 [ 92, %then62 ], [ %ifval, %merge74 ], !dbg !157
  br label %merge54, !dbg !157

then72:                                           ; preds = %else63
  store i64 39, ptr %val, align 8, !dbg !165, !tbaa !9
  br label %merge74, !dbg !165

else73:                                           ; preds = %else63
  %self75 = load i64, ptr %self, align 8, !dbg !157, !tbaa !9
  %s.ptr76 = inttoptr i64 %self75 to ptr, !dbg !157
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 4, !dbg !157
  %ch78 = load i64, ptr %field77, align 8, !dbg !157
  store i64 %ch78, ptr %val, align 8, !dbg !157, !tbaa !9
  br label %merge74, !dbg !157

merge74:                                          ; preds = %else73, %then72
  %ifval = phi i64 [ 39, %then72 ], [ %ch78, %else73 ], !dbg !157
  br label %merge64, !dbg !157

then90:                                           ; preds = %merge14
  %self93 = load i64, ptr %self, align 8, !dbg !157, !tbaa !9
  %call94 = call i64 @Lexer.advance(i64 %self93), !dbg !157
  br label %merge92, !dbg !157

else91:                                           ; preds = %merge14
  br label %merge92, !dbg !157

merge92:                                          ; preds = %else91, %then90
  %ifval95 = phi i64 [ %call94, %then90 ], [ 0, %else91 ], !dbg !157
  br label %merge, !dbg !157

and.rhs:                                          ; preds = %else
  %self102 = load i64, ptr %self, align 8, !dbg !157, !tbaa !9
  %s.ptr103 = inttoptr i64 %self102 to ptr, !dbg !157
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 4, !dbg !157
  %ch105 = load i64, ptr %field104, align 8, !dbg !157
  %ne106 = icmp ne i64 %ch105, 39, !dbg !157
  %ne.i64107 = zext i1 %ne106 to i64, !dbg !157
  %and.r = trunc i64 %ne.i64107 to i1, !dbg !157
  br label %and.merge, !dbg !157

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %ne.i64107, %and.rhs ], !dbg !157
  %cond108 = trunc i64 %and to i1, !dbg !157
  br i1 %cond108, label %then109, label %else110, !dbg !157

then109:                                          ; preds = %and.merge
  %self112 = load i64, ptr %self, align 8, !dbg !158, !tbaa !9
  %s.ptr113 = inttoptr i64 %self112 to ptr, !dbg !158
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 4, !dbg !158
  %ch115 = load i64, ptr %field114, align 8, !dbg !158
  store i64 %ch115, ptr %val, align 8, !dbg !158, !tbaa !9
  %self116 = load i64, ptr %self, align 8, !dbg !158, !tbaa !9
  %call117 = call i64 @Lexer.advance(i64 %self116), !dbg !158
  br label %merge111, !dbg !158

else110:                                          ; preds = %and.merge
  br label %merge111, !dbg !158

merge111:                                         ; preds = %else110, %then109
  %ifval118 = phi i64 [ %call117, %then109 ], [ 0, %else110 ], !dbg !158
  br label %merge, !dbg !158

then127:                                          ; preds = %merge
  %self130 = load i64, ptr %self, align 8, !dbg !158, !tbaa !9
  %call131 = call i64 @Lexer.advance(i64 %self130), !dbg !158
  br label %merge129, !dbg !158

else128:                                          ; preds = %merge
  br label %merge129, !dbg !158

merge129:                                         ; preds = %else128, %then127
  %ifval132 = phi i64 [ %call131, %then127 ], [ 0, %else128 ], !dbg !158
  %val133 = load i64, ptr %val, align 8, !dbg !166, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %val133), !dbg !166
  %val_str = alloca i64, align 8, !dbg !166
  store i64 %istr, ptr %val_str, align 8, !dbg !166
    #dbg_declare(ptr %val_str, !148, !DIExpression(), !167)
  %self134 = load i64, ptr %self, align 8, !dbg !168, !tbaa !9
  %start_pos135 = load i64, ptr %start_pos, align 8, !dbg !168, !tbaa !9
  %call136 = call i64 @Lexer.make_token(i64 %self134, i64 4, i64 %istr, i64 %start_pos135), !dbg !168
  ret i64 %call136, !dbg !168
}

define i64 @Lexer.scan_string(i64 %0, i64 %1) !dbg !169 {
entry:
  %self = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %self, align 8, !dbg !173
  %start_pos = alloca i64, align 8, !dbg !173
  store i64 %1, ptr %start_pos, align 8, !dbg !173
  %self1 = load i64, ptr %self, align 8, !dbg !173, !tbaa !9
  %call = call i64 @Lexer.advance(i64 %self1), !dbg !173
  %self2 = load i64, ptr %self, align 8, !dbg !179, !tbaa !9
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !179
  %pos = load i64, ptr %field, align 8, !dbg !179
  %start = alloca i64, align 8, !dbg !179
  store i64 %pos, ptr %start, align 8, !dbg !179
    #dbg_declare(ptr %start, !171, !DIExpression(), !180)
  br label %while.cond, !dbg !181

while.cond:                                       ; preds = %merge, %entry
  %self3 = load i64, ptr %self, align 8, !dbg !181, !tbaa !9
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !181
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !181
  %ch = load i64, ptr %field5, align 8, !dbg !181
  %ne = icmp ne i64 %ch, 34, !dbg !181
  %ne.i64 = zext i1 %ne to i64, !dbg !181
  %and.l = trunc i64 %ne.i64 to i1, !dbg !181
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !181

while.body:                                       ; preds = %and.merge14
  %self23 = load i64, ptr %self, align 8, !dbg !181, !tbaa !9
  %s.ptr24 = inttoptr i64 %self23 to ptr, !dbg !181
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !181
  %ch26 = load i64, ptr %field25, align 8, !dbg !181
  %eq = icmp eq i64 %ch26, 92, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond27, label %then, label %else, !dbg !181

while.end:                                        ; preds = %and.merge14
  %self32 = load i64, ptr %self, align 8, !dbg !182, !tbaa !9
  %s.ptr33 = inttoptr i64 %self32 to ptr, !dbg !182
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !182
  %source = load i64, ptr %field34, align 8, !dbg !182
  %self35 = load i64, ptr %self, align 8, !dbg !182, !tbaa !9
  %s.ptr36 = inttoptr i64 %self35 to ptr, !dbg !182
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !182
  %pos38 = load i64, ptr %field37, align 8, !dbg !182
  %call39 = call i64 @slice(i64 %source, i64 %pos, i64 %pos38), !dbg !182
  %lit = alloca i64, align 8, !dbg !182
  store i64 %call39, ptr %lit, align 8, !dbg !182
    #dbg_declare(ptr %lit, !172, !DIExpression(), !183)
  %self40 = load i64, ptr %self, align 8, !dbg !182, !tbaa !9
  %s.ptr41 = inttoptr i64 %self40 to ptr, !dbg !182
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 4, !dbg !182
  %ch43 = load i64, ptr %field42, align 8, !dbg !182
  %eq44 = icmp eq i64 %ch43, 34, !dbg !182
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !182
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !182
  br i1 %cond46, label %then47, label %else48, !dbg !182

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !181, !tbaa !9
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !181
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !181
  %ch9 = load i64, ptr %field8, align 8, !dbg !181
  %ne10 = icmp ne i64 %ch9, -1, !dbg !181
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !181
  %and.r = trunc i64 %ne.i6411 to i1, !dbg !181
  br label %and.merge, !dbg !181

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %ne.i6411, %and.rhs ], !dbg !181
  %and.l12 = trunc i64 %and to i1, !dbg !181
  br i1 %and.l12, label %and.rhs13, label %and.merge14, !dbg !181

and.rhs13:                                        ; preds = %and.merge
  %self15 = load i64, ptr %self, align 8, !dbg !181, !tbaa !9
  %s.ptr16 = inttoptr i64 %self15 to ptr, !dbg !181
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !181
  %ch18 = load i64, ptr %field17, align 8, !dbg !181
  %ne19 = icmp ne i64 %ch18, 10, !dbg !181
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !181
  %and.r21 = trunc i64 %ne.i6420 to i1, !dbg !181
  br label %and.merge14, !dbg !181

and.merge14:                                      ; preds = %and.rhs13, %and.merge
  %and22 = phi i64 [ 0, %and.merge ], [ %ne.i6420, %and.rhs13 ], !dbg !181
  %cond = trunc i64 %and22 to i1, !dbg !181
  br i1 %cond, label %while.body, label %while.end, !dbg !181

then:                                             ; preds = %while.body
  %self28 = load i64, ptr %self, align 8, !dbg !181, !tbaa !9
  %call29 = call i64 @Lexer.advance(i64 %self28), !dbg !181
  br label %merge, !dbg !181

else:                                             ; preds = %while.body
  br label %merge, !dbg !181

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call29, %then ], [ 0, %else ], !dbg !181
  %self30 = load i64, ptr %self, align 8, !dbg !181, !tbaa !9
  %call31 = call i64 @Lexer.advance(i64 %self30), !dbg !181
  br label %while.cond, !dbg !181

then47:                                           ; preds = %while.end
  %self50 = load i64, ptr %self, align 8, !dbg !182, !tbaa !9
  %call51 = call i64 @Lexer.advance(i64 %self50), !dbg !182
  br label %merge49, !dbg !182

else48:                                           ; preds = %while.end
  br label %merge49, !dbg !182

merge49:                                          ; preds = %else48, %then47
  %ifval52 = phi i64 [ %call51, %then47 ], [ 0, %else48 ], !dbg !182
  %self53 = load i64, ptr %self, align 8, !dbg !184, !tbaa !9
  %start_pos54 = load i64, ptr %start_pos, align 8, !dbg !184, !tbaa !9
  %call55 = call i64 @Lexer.make_token(i64 %self53, i64 6, i64 %call39, i64 %start_pos54), !dbg !184
  ret i64 %call55, !dbg !184
}

define internal i64 @is_digit(i64 %0) !dbg !185 {
entry:
  %ch = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %ch, align 8, !dbg !168
  %ch1 = load i64, ptr %ch, align 8, !dbg !186, !tbaa !9
  %ge = icmp sge i64 %ch1, 48, !dbg !186
  %ge.i64 = zext i1 %ge to i64, !dbg !186
  %and.l = trunc i64 %ge.i64 to i1, !dbg !186
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !186

and.rhs:                                          ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !186, !tbaa !9
  %le = icmp sle i64 %ch2, 57, !dbg !186
  %le.i64 = zext i1 %le to i64, !dbg !186
  %and.r = trunc i64 %le.i64 to i1, !dbg !186
  br label %and.merge, !dbg !186

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !186
  ret i64 %and, !dbg !186
}

define i64 @Lexer.scan_number(i64 %0, i64 %1) !dbg !150 {
entry:
  %self = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %self, align 8, !dbg !187
  %start_pos = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %start_pos, align 8, !dbg !187
  %self1 = load i64, ptr %self, align 8, !dbg !195, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !195
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !195
  %pos = load i64, ptr %field, align 8, !dbg !195
  %start = alloca i64, align 8, !dbg !195
  store i64 %pos, ptr %start, align 8, !dbg !195
    #dbg_declare(ptr %start, !152, !DIExpression(), !196)
  %is_float = alloca i64, align 8, !dbg !197
  store i64 0, ptr %is_float, align 8, !dbg !197, !tbaa !9
    #dbg_declare(ptr %is_float, !153, !DIExpression(), !198)
  %self2 = load i64, ptr %self, align 8, !dbg !197, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !197
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !197
  %ch = load i64, ptr %field4, align 8, !dbg !197
  %eq = icmp eq i64 %ch, 48, !dbg !197
  %eq.i64 = zext i1 %eq to i64, !dbg !197
  %and.l = trunc i64 %eq.i64 to i1, !dbg !197
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !197

and.rhs:                                          ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !197, !tbaa !9
  %call = call i64 @Lexer.peek(i64 %self5), !dbg !197
  %eq6 = icmp eq i64 %call, 120, !dbg !197
  %eq.i647 = zext i1 %eq6 to i64, !dbg !197
  %or.l = trunc i64 %eq.i647 to i1, !dbg !197
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !197

and.merge:                                        ; preds = %or.merge, %entry
  %and = phi i64 [ 0, %entry ], [ %or, %or.merge ], !dbg !197
  %cond = trunc i64 %and to i1, !dbg !197
  br i1 %cond, label %then, label %else, !dbg !197

or.rhs:                                           ; preds = %and.rhs
  %self8 = load i64, ptr %self, align 8, !dbg !197, !tbaa !9
  %call9 = call i64 @Lexer.peek(i64 %self8), !dbg !197
  %eq10 = icmp eq i64 %call9, 88, !dbg !197
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !197
  br label %or.merge, !dbg !197

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %eq.i6411, %or.rhs ], !dbg !197
  %and.r = trunc i64 %or to i1, !dbg !197
  br label %and.merge, !dbg !197

then:                                             ; preds = %and.merge
  %self12 = load i64, ptr %self, align 8, !dbg !197, !tbaa !9
  %call13 = call i64 @Lexer.advance(i64 %self12), !dbg !197
  %self14 = load i64, ptr %self, align 8, !dbg !197, !tbaa !9
  %call15 = call i64 @Lexer.advance(i64 %self14), !dbg !197
  br label %while.cond, !dbg !199

else:                                             ; preds = %and.merge
  br label %merge, !dbg !200

merge:                                            ; preds = %else
  %self45 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %s.ptr46 = inttoptr i64 %self45 to ptr, !dbg !200
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 4, !dbg !200
  %ch48 = load i64, ptr %field47, align 8, !dbg !200
  %eq49 = icmp eq i64 %ch48, 48, !dbg !200
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !200
  %and.l51 = trunc i64 %eq.i6450 to i1, !dbg !200
  br i1 %and.l51, label %and.rhs52, label %and.merge53, !dbg !200

while.cond:                                       ; preds = %while.body, %then
  %self16 = load i64, ptr %self, align 8, !dbg !199, !tbaa !9
  %s.ptr17 = inttoptr i64 %self16 to ptr, !dbg !199
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !199
  %ch19 = load i64, ptr %field18, align 8, !dbg !199
  %call20 = call i64 @is_hex_digit(i64 %ch19), !dbg !199
  %or.l21 = trunc i64 %call20 to i1, !dbg !199
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !199

while.body:                                       ; preds = %or.merge23
  %self32 = load i64, ptr %self, align 8, !dbg !199, !tbaa !9
  %call33 = call i64 @Lexer.advance(i64 %self32), !dbg !199
  br label %while.cond, !dbg !199

while.end:                                        ; preds = %or.merge23
  %self34 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %self35 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %s.ptr36 = inttoptr i64 %self35 to ptr, !dbg !200
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !200
  %source = load i64, ptr %field37, align 8, !dbg !200
  %self38 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %s.ptr39 = inttoptr i64 %self38 to ptr, !dbg !200
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !200
  %pos41 = load i64, ptr %field40, align 8, !dbg !200
  %call42 = call i64 @slice(i64 %source, i64 %pos, i64 %pos41), !dbg !200
  %start_pos43 = load i64, ptr %start_pos, align 8, !dbg !200, !tbaa !9
  %call44 = call i64 @Lexer.make_token(i64 %self34, i64 4, i64 %call42, i64 %start_pos43), !dbg !200
  ret i64 %call44, !dbg !200

or.rhs22:                                         ; preds = %while.cond
  %self24 = load i64, ptr %self, align 8, !dbg !199, !tbaa !9
  %s.ptr25 = inttoptr i64 %self24 to ptr, !dbg !199
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !199
  %ch27 = load i64, ptr %field26, align 8, !dbg !199
  %eq28 = icmp eq i64 %ch27, 95, !dbg !199
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !199
  br label %or.merge23, !dbg !199

or.merge23:                                       ; preds = %or.rhs22, %while.cond
  %or30 = phi i64 [ 1, %while.cond ], [ %eq.i6429, %or.rhs22 ], !dbg !199
  %cond31 = trunc i64 %or30 to i1, !dbg !199
  br i1 %cond31, label %while.body, label %while.end, !dbg !199

and.rhs52:                                        ; preds = %merge
  %self54 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %call55 = call i64 @Lexer.peek(i64 %self54), !dbg !200
  %eq56 = icmp eq i64 %call55, 98, !dbg !200
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !200
  %or.l58 = trunc i64 %eq.i6457 to i1, !dbg !200
  br i1 %or.l58, label %or.merge60, label %or.rhs59, !dbg !200

and.merge53:                                      ; preds = %or.merge60, %merge
  %and67 = phi i64 [ 0, %merge ], [ %or65, %or.merge60 ], !dbg !200
  %cond68 = trunc i64 %and67 to i1, !dbg !200
  br i1 %cond68, label %then69, label %else70, !dbg !200

or.rhs59:                                         ; preds = %and.rhs52
  %self61 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %call62 = call i64 @Lexer.peek(i64 %self61), !dbg !200
  %eq63 = icmp eq i64 %call62, 66, !dbg !200
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !200
  br label %or.merge60, !dbg !200

or.merge60:                                       ; preds = %or.rhs59, %and.rhs52
  %or65 = phi i64 [ 1, %and.rhs52 ], [ %eq.i6464, %or.rhs59 ], !dbg !200
  %and.r66 = trunc i64 %or65 to i1, !dbg !200
  br label %and.merge53, !dbg !200

then69:                                           ; preds = %and.merge53
  %self72 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %call73 = call i64 @Lexer.advance(i64 %self72), !dbg !200
  %self74 = load i64, ptr %self, align 8, !dbg !200, !tbaa !9
  %call75 = call i64 @Lexer.advance(i64 %self74), !dbg !200
  br label %while.cond76, !dbg !201

else70:                                           ; preds = %and.merge53
  br label %merge71, !dbg !202

merge71:                                          ; preds = %else70
  br label %while.cond120, !dbg !203

while.cond76:                                     ; preds = %while.body77, %then69
  %self79 = load i64, ptr %self, align 8, !dbg !201, !tbaa !9
  %s.ptr80 = inttoptr i64 %self79 to ptr, !dbg !201
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 4, !dbg !201
  %ch82 = load i64, ptr %field81, align 8, !dbg !201
  %eq83 = icmp eq i64 %ch82, 48, !dbg !201
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !201
  %or.l85 = trunc i64 %eq.i6484 to i1, !dbg !201
  br i1 %or.l85, label %or.merge87, label %or.rhs86, !dbg !201

while.body77:                                     ; preds = %or.merge97
  %self106 = load i64, ptr %self, align 8, !dbg !201, !tbaa !9
  %call107 = call i64 @Lexer.advance(i64 %self106), !dbg !201
  br label %while.cond76, !dbg !201

while.end78:                                      ; preds = %or.merge97
  %self108 = load i64, ptr %self, align 8, !dbg !202, !tbaa !9
  %self109 = load i64, ptr %self, align 8, !dbg !202, !tbaa !9
  %s.ptr110 = inttoptr i64 %self109 to ptr, !dbg !202
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !202
  %source112 = load i64, ptr %field111, align 8, !dbg !202
  %self113 = load i64, ptr %self, align 8, !dbg !202, !tbaa !9
  %s.ptr114 = inttoptr i64 %self113 to ptr, !dbg !202
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 2, !dbg !202
  %pos116 = load i64, ptr %field115, align 8, !dbg !202
  %call117 = call i64 @slice(i64 %source112, i64 %pos, i64 %pos116), !dbg !202
  %start_pos118 = load i64, ptr %start_pos, align 8, !dbg !202, !tbaa !9
  %call119 = call i64 @Lexer.make_token(i64 %self108, i64 4, i64 %call117, i64 %start_pos118), !dbg !202
  ret i64 %call119, !dbg !202

or.rhs86:                                         ; preds = %while.cond76
  %self88 = load i64, ptr %self, align 8, !dbg !201, !tbaa !9
  %s.ptr89 = inttoptr i64 %self88 to ptr, !dbg !201
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 4, !dbg !201
  %ch91 = load i64, ptr %field90, align 8, !dbg !201
  %eq92 = icmp eq i64 %ch91, 49, !dbg !201
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !201
  br label %or.merge87, !dbg !201

or.merge87:                                       ; preds = %or.rhs86, %while.cond76
  %or94 = phi i64 [ 1, %while.cond76 ], [ %eq.i6493, %or.rhs86 ], !dbg !201
  %or.l95 = trunc i64 %or94 to i1, !dbg !201
  br i1 %or.l95, label %or.merge97, label %or.rhs96, !dbg !201

or.rhs96:                                         ; preds = %or.merge87
  %self98 = load i64, ptr %self, align 8, !dbg !201, !tbaa !9
  %s.ptr99 = inttoptr i64 %self98 to ptr, !dbg !201
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 4, !dbg !201
  %ch101 = load i64, ptr %field100, align 8, !dbg !201
  %eq102 = icmp eq i64 %ch101, 95, !dbg !201
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !201
  br label %or.merge97, !dbg !201

or.merge97:                                       ; preds = %or.rhs96, %or.merge87
  %or104 = phi i64 [ 1, %or.merge87 ], [ %eq.i64103, %or.rhs96 ], !dbg !201
  %cond105 = trunc i64 %or104 to i1, !dbg !201
  br i1 %cond105, label %while.body77, label %while.end78, !dbg !201

while.cond120:                                    ; preds = %while.body121, %merge71
  %self123 = load i64, ptr %self, align 8, !dbg !203, !tbaa !9
  %s.ptr124 = inttoptr i64 %self123 to ptr, !dbg !203
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 4, !dbg !203
  %ch126 = load i64, ptr %field125, align 8, !dbg !203
  %call127 = call i64 @is_digit(i64 %ch126), !dbg !203
  %or.l128 = trunc i64 %call127 to i1, !dbg !203
  br i1 %or.l128, label %or.merge130, label %or.rhs129, !dbg !203

while.body121:                                    ; preds = %or.merge130
  %self139 = load i64, ptr %self, align 8, !dbg !203, !tbaa !9
  %call140 = call i64 @Lexer.advance(i64 %self139), !dbg !203
  br label %while.cond120, !dbg !203

while.end122:                                     ; preds = %or.merge130
  %self141 = load i64, ptr %self, align 8, !dbg !203, !tbaa !9
  %s.ptr142 = inttoptr i64 %self141 to ptr, !dbg !203
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 4, !dbg !203
  %ch144 = load i64, ptr %field143, align 8, !dbg !203
  %eq145 = icmp eq i64 %ch144, 46, !dbg !203
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !203
  %and.l147 = trunc i64 %eq.i64146 to i1, !dbg !203
  br i1 %and.l147, label %and.rhs148, label %and.merge149, !dbg !203

or.rhs129:                                        ; preds = %while.cond120
  %self131 = load i64, ptr %self, align 8, !dbg !203, !tbaa !9
  %s.ptr132 = inttoptr i64 %self131 to ptr, !dbg !203
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 4, !dbg !203
  %ch134 = load i64, ptr %field133, align 8, !dbg !203
  %eq135 = icmp eq i64 %ch134, 95, !dbg !203
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !203
  br label %or.merge130, !dbg !203

or.merge130:                                      ; preds = %or.rhs129, %while.cond120
  %or137 = phi i64 [ 1, %while.cond120 ], [ %eq.i64136, %or.rhs129 ], !dbg !203
  %cond138 = trunc i64 %or137 to i1, !dbg !203
  br i1 %cond138, label %while.body121, label %while.end122, !dbg !203

and.rhs148:                                       ; preds = %while.end122
  %self150 = load i64, ptr %self, align 8, !dbg !203, !tbaa !9
  %call151 = call i64 @Lexer.peek(i64 %self150), !dbg !203
  %ne = icmp ne i64 %call151, 46, !dbg !203
  %ne.i64 = zext i1 %ne to i64, !dbg !203
  %and.r152 = trunc i64 %ne.i64 to i1, !dbg !203
  br label %and.merge149, !dbg !203

and.merge149:                                     ; preds = %and.rhs148, %while.end122
  %and153 = phi i64 [ 0, %while.end122 ], [ %ne.i64, %and.rhs148 ], !dbg !203
  %cond154 = trunc i64 %and153 to i1, !dbg !203
  br i1 %cond154, label %then155, label %else156, !dbg !203

then155:                                          ; preds = %and.merge149
  store i64 1, ptr %is_float, align 8, !dbg !204, !tbaa !9
  %self158 = load i64, ptr %self, align 8, !dbg !204, !tbaa !9
  %call159 = call i64 @Lexer.advance(i64 %self158), !dbg !204
  br label %while.cond160, !dbg !205

else156:                                          ; preds = %and.merge149
  br label %merge157, !dbg !205

merge157:                                         ; preds = %else156, %while.end162
  %ifval = phi i64 [ 0, %while.end162 ], [ 0, %else156 ], !dbg !205
  %self181 = load i64, ptr %self, align 8, !dbg !205, !tbaa !9
  %s.ptr182 = inttoptr i64 %self181 to ptr, !dbg !205
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 4, !dbg !205
  %ch184 = load i64, ptr %field183, align 8, !dbg !205
  %eq185 = icmp eq i64 %ch184, 101, !dbg !205
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !205
  %or.l187 = trunc i64 %eq.i64186 to i1, !dbg !205
  br i1 %or.l187, label %or.merge189, label %or.rhs188, !dbg !205

while.cond160:                                    ; preds = %while.body161, %then155
  %self163 = load i64, ptr %self, align 8, !dbg !205, !tbaa !9
  %s.ptr164 = inttoptr i64 %self163 to ptr, !dbg !205
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 4, !dbg !205
  %ch166 = load i64, ptr %field165, align 8, !dbg !205
  %call167 = call i64 @is_digit(i64 %ch166), !dbg !205
  %or.l168 = trunc i64 %call167 to i1, !dbg !205
  br i1 %or.l168, label %or.merge170, label %or.rhs169, !dbg !205

while.body161:                                    ; preds = %or.merge170
  %self179 = load i64, ptr %self, align 8, !dbg !205, !tbaa !9
  %call180 = call i64 @Lexer.advance(i64 %self179), !dbg !205
  br label %while.cond160, !dbg !205

while.end162:                                     ; preds = %or.merge170
  br label %merge157, !dbg !205

or.rhs169:                                        ; preds = %while.cond160
  %self171 = load i64, ptr %self, align 8, !dbg !205, !tbaa !9
  %s.ptr172 = inttoptr i64 %self171 to ptr, !dbg !205
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 4, !dbg !205
  %ch174 = load i64, ptr %field173, align 8, !dbg !205
  %eq175 = icmp eq i64 %ch174, 95, !dbg !205
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !205
  br label %or.merge170, !dbg !205

or.merge170:                                      ; preds = %or.rhs169, %while.cond160
  %or177 = phi i64 [ 1, %while.cond160 ], [ %eq.i64176, %or.rhs169 ], !dbg !205
  %cond178 = trunc i64 %or177 to i1, !dbg !205
  br i1 %cond178, label %while.body161, label %while.end162, !dbg !205

or.rhs188:                                        ; preds = %merge157
  %self190 = load i64, ptr %self, align 8, !dbg !205, !tbaa !9
  %s.ptr191 = inttoptr i64 %self190 to ptr, !dbg !205
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 4, !dbg !205
  %ch193 = load i64, ptr %field192, align 8, !dbg !205
  %eq194 = icmp eq i64 %ch193, 69, !dbg !205
  %eq.i64195 = zext i1 %eq194 to i64, !dbg !205
  br label %or.merge189, !dbg !205

or.merge189:                                      ; preds = %or.rhs188, %merge157
  %or196 = phi i64 [ 1, %merge157 ], [ %eq.i64195, %or.rhs188 ], !dbg !205
  %cond197 = trunc i64 %or196 to i1, !dbg !205
  br i1 %cond197, label %then198, label %else199, !dbg !205

then198:                                          ; preds = %or.merge189
  store i64 1, ptr %is_float, align 8, !dbg !206, !tbaa !9
  %self201 = load i64, ptr %self, align 8, !dbg !206, !tbaa !9
  %call202 = call i64 @Lexer.advance(i64 %self201), !dbg !206
  %self203 = load i64, ptr %self, align 8, !dbg !206, !tbaa !9
  %s.ptr204 = inttoptr i64 %self203 to ptr, !dbg !206
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 4, !dbg !206
  %ch206 = load i64, ptr %field205, align 8, !dbg !206
  %eq207 = icmp eq i64 %ch206, 43, !dbg !206
  %eq.i64208 = zext i1 %eq207 to i64, !dbg !206
  %or.l209 = trunc i64 %eq.i64208 to i1, !dbg !206
  br i1 %or.l209, label %or.merge211, label %or.rhs210, !dbg !206

else199:                                          ; preds = %or.merge189
  br label %merge200, !dbg !207

merge200:                                         ; preds = %else199, %while.end228
  %ifval247 = phi i64 [ 0, %while.end228 ], [ 0, %else199 ], !dbg !207
  %self248 = load i64, ptr %self, align 8, !dbg !208, !tbaa !9
  %s.ptr249 = inttoptr i64 %self248 to ptr, !dbg !208
  %field250 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr249, i32 0, i32 0, !dbg !208
  %source251 = load i64, ptr %field250, align 8, !dbg !208
  %self252 = load i64, ptr %self, align 8, !dbg !208, !tbaa !9
  %s.ptr253 = inttoptr i64 %self252 to ptr, !dbg !208
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 2, !dbg !208
  %pos255 = load i64, ptr %field254, align 8, !dbg !208
  %call256 = call i64 @slice(i64 %source251, i64 %pos, i64 %pos255), !dbg !208
  %lit = alloca i64, align 8, !dbg !208
  store i64 %call256, ptr %lit, align 8, !dbg !208
    #dbg_declare(ptr %lit, !154, !DIExpression(), !209)
  %is_float257 = load i64, ptr %is_float, align 8, !dbg !208, !tbaa !9
  %cond258 = trunc i64 %is_float257 to i1, !dbg !208
  br i1 %cond258, label %then259, label %else260, !dbg !208

or.rhs210:                                        ; preds = %then198
  %self212 = load i64, ptr %self, align 8, !dbg !206, !tbaa !9
  %s.ptr213 = inttoptr i64 %self212 to ptr, !dbg !206
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr213, i32 0, i32 4, !dbg !206
  %ch215 = load i64, ptr %field214, align 8, !dbg !206
  %eq216 = icmp eq i64 %ch215, 45, !dbg !206
  %eq.i64217 = zext i1 %eq216 to i64, !dbg !206
  br label %or.merge211, !dbg !206

or.merge211:                                      ; preds = %or.rhs210, %then198
  %or218 = phi i64 [ 1, %then198 ], [ %eq.i64217, %or.rhs210 ], !dbg !206
  %cond219 = trunc i64 %or218 to i1, !dbg !206
  br i1 %cond219, label %then220, label %else221, !dbg !206

then220:                                          ; preds = %or.merge211
  %self223 = load i64, ptr %self, align 8, !dbg !206, !tbaa !9
  %call224 = call i64 @Lexer.advance(i64 %self223), !dbg !206
  br label %merge222, !dbg !206

else221:                                          ; preds = %or.merge211
  br label %merge222, !dbg !206

merge222:                                         ; preds = %else221, %then220
  %ifval225 = phi i64 [ %call224, %then220 ], [ 0, %else221 ], !dbg !206
  br label %while.cond226, !dbg !207

while.cond226:                                    ; preds = %while.body227, %merge222
  %self229 = load i64, ptr %self, align 8, !dbg !207, !tbaa !9
  %s.ptr230 = inttoptr i64 %self229 to ptr, !dbg !207
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr230, i32 0, i32 4, !dbg !207
  %ch232 = load i64, ptr %field231, align 8, !dbg !207
  %call233 = call i64 @is_digit(i64 %ch232), !dbg !207
  %or.l234 = trunc i64 %call233 to i1, !dbg !207
  br i1 %or.l234, label %or.merge236, label %or.rhs235, !dbg !207

while.body227:                                    ; preds = %or.merge236
  %self245 = load i64, ptr %self, align 8, !dbg !207, !tbaa !9
  %call246 = call i64 @Lexer.advance(i64 %self245), !dbg !207
  br label %while.cond226, !dbg !207

while.end228:                                     ; preds = %or.merge236
  br label %merge200, !dbg !207

or.rhs235:                                        ; preds = %while.cond226
  %self237 = load i64, ptr %self, align 8, !dbg !207, !tbaa !9
  %s.ptr238 = inttoptr i64 %self237 to ptr, !dbg !207
  %field239 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr238, i32 0, i32 4, !dbg !207
  %ch240 = load i64, ptr %field239, align 8, !dbg !207
  %eq241 = icmp eq i64 %ch240, 95, !dbg !207
  %eq.i64242 = zext i1 %eq241 to i64, !dbg !207
  br label %or.merge236, !dbg !207

or.merge236:                                      ; preds = %or.rhs235, %while.cond226
  %or243 = phi i64 [ 1, %while.cond226 ], [ %eq.i64242, %or.rhs235 ], !dbg !207
  %cond244 = trunc i64 %or243 to i1, !dbg !207
  br i1 %cond244, label %while.body227, label %while.end228, !dbg !207

then259:                                          ; preds = %merge200
  %self262 = load i64, ptr %self, align 8, !dbg !210, !tbaa !9
  %start_pos263 = load i64, ptr %start_pos, align 8, !dbg !210, !tbaa !9
  %call264 = call i64 @Lexer.make_token(i64 %self262, i64 5, i64 %call256, i64 %start_pos263), !dbg !210
  ret i64 %call264, !dbg !210

else260:                                          ; preds = %merge200
  br label %merge261, !dbg !210

merge261:                                         ; preds = %else260
  %self265 = load i64, ptr %self, align 8, !dbg !149, !tbaa !9
  %start_pos266 = load i64, ptr %start_pos, align 8, !dbg !149, !tbaa !9
  %call267 = call i64 @Lexer.make_token(i64 %self265, i64 4, i64 %call256, i64 %start_pos266), !dbg !149
  ret i64 %call267, !dbg !149
}

define internal i64 @is_ident_start(i64 %0) !dbg !211 {
entry:
  %ch = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %ch, align 8, !dbg !212
  %ch1 = load i64, ptr %ch, align 8, !dbg !214, !tbaa !9
  %eq = icmp eq i64 %ch1, 95, !dbg !214
  %eq.i64 = zext i1 %eq to i64, !dbg !214
  %or.l = trunc i64 %eq.i64 to i1, !dbg !214
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !214

or.rhs:                                           ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !214, !tbaa !9
  %ge = icmp sge i64 %ch2, 65, !dbg !214
  %ge.i64 = zext i1 %ge to i64, !dbg !214
  %and.l = trunc i64 %ge.i64 to i1, !dbg !214
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !214

or.merge:                                         ; preds = %and.merge, %entry
  %or = phi i64 [ 1, %entry ], [ %and, %and.merge ], !dbg !214
  %or.l4 = trunc i64 %or to i1, !dbg !214
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !214

and.rhs:                                          ; preds = %or.rhs
  %ch3 = load i64, ptr %ch, align 8, !dbg !214, !tbaa !9
  %le = icmp sle i64 %ch3, 90, !dbg !214
  %le.i64 = zext i1 %le to i64, !dbg !214
  %and.r = trunc i64 %le.i64 to i1, !dbg !214
  br label %and.merge, !dbg !214

and.merge:                                        ; preds = %and.rhs, %or.rhs
  %and = phi i64 [ 0, %or.rhs ], [ %le.i64, %and.rhs ], !dbg !214
  br label %or.merge, !dbg !214

or.rhs5:                                          ; preds = %or.merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !214, !tbaa !9
  %ge8 = icmp sge i64 %ch7, 97, !dbg !214
  %ge.i649 = zext i1 %ge8 to i64, !dbg !214
  %and.l10 = trunc i64 %ge.i649 to i1, !dbg !214
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !214

or.merge6:                                        ; preds = %and.merge12, %or.merge
  %or18 = phi i64 [ 1, %or.merge ], [ %and17, %and.merge12 ], !dbg !214
  ret i64 %or18, !dbg !214

and.rhs11:                                        ; preds = %or.rhs5
  %ch13 = load i64, ptr %ch, align 8, !dbg !214, !tbaa !9
  %le14 = icmp sle i64 %ch13, 122, !dbg !214
  %le.i6415 = zext i1 %le14 to i64, !dbg !214
  %and.r16 = trunc i64 %le.i6415 to i1, !dbg !214
  br label %and.merge12, !dbg !214

and.merge12:                                      ; preds = %and.rhs11, %or.rhs5
  %and17 = phi i64 [ 0, %or.rhs5 ], [ %le.i6415, %and.rhs11 ], !dbg !214
  br label %or.merge6, !dbg !214
}

define i64 @Lexer.scan_ident(i64 %0, i64 %1) !dbg !174 {
entry:
  %self = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %self, align 8, !dbg !135
  %start_pos = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %start_pos, align 8, !dbg !135
  %self1 = load i64, ptr %self, align 8, !dbg !215, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !215
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !215
  %pos = load i64, ptr %field, align 8, !dbg !215
  %start = alloca i64, align 8, !dbg !215
  store i64 %pos, ptr %start, align 8, !dbg !215
    #dbg_declare(ptr %start, !176, !DIExpression(), !216)
  br label %while.cond, !dbg !217

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !217, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !217
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !217
  %ch = load i64, ptr %field4, align 8, !dbg !217
  %call = call i64 @is_ident_cont(i64 %ch), !dbg !217
  %cond = trunc i64 %call to i1, !dbg !217
  br i1 %cond, label %while.body, label %while.end, !dbg !217

while.body:                                       ; preds = %while.cond
  %self5 = load i64, ptr %self, align 8, !dbg !217, !tbaa !9
  %call6 = call i64 @Lexer.advance(i64 %self5), !dbg !217
  br label %while.cond, !dbg !217

while.end:                                        ; preds = %while.cond
  %self7 = load i64, ptr %self, align 8, !dbg !218, !tbaa !9
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !218
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !218
  %source = load i64, ptr %field9, align 8, !dbg !218
  %self10 = load i64, ptr %self, align 8, !dbg !218, !tbaa !9
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !218
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !218
  %pos13 = load i64, ptr %field12, align 8, !dbg !218
  %call14 = call i64 @slice(i64 %source, i64 %pos, i64 %pos13), !dbg !218
  %lit = alloca i64, align 8, !dbg !218
  store i64 %call14, ptr %lit, align 8, !dbg !218
    #dbg_declare(ptr %lit, !177, !DIExpression(), !219)
  %call15 = call i64 @keyword_lookup(i64 %call14), !dbg !220
  %kind = alloca i64, align 8, !dbg !220
  store i64 %call15, ptr %kind, align 8, !dbg !220
    #dbg_declare(ptr %kind, !178, !DIExpression(), !221)
  %self16 = load i64, ptr %self, align 8, !dbg !173, !tbaa !9
  %start_pos17 = load i64, ptr %start_pos, align 8, !dbg !173, !tbaa !9
  %call18 = call i64 @Lexer.make_token(i64 %self16, i64 %call15, i64 %call14, i64 %start_pos17), !dbg !173
  ret i64 %call18, !dbg !173
}

declare i64 @Token.__field_get_lexeme(i64)

define i64 @Lexer.scan_raw_string(i64 %0, i64 %1) !dbg !188 {
entry:
  %self = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %self, align 8, !dbg !184
  %start_pos = alloca i64, align 8, !dbg !184
  store i64 %1, ptr %start_pos, align 8, !dbg !184
  %self1 = load i64, ptr %self, align 8, !dbg !184, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !184
  %ch = load i64, ptr %field, align 8, !dbg !184
  %eq = icmp eq i64 %ch, 34, !dbg !184
  %eq.i64 = zext i1 %eq to i64, !dbg !184
  %and.l = trunc i64 %eq.i64 to i1, !dbg !184
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !184

and.rhs:                                          ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !184, !tbaa !9
  %call = call i64 @Lexer.peek(i64 %self2), !dbg !184
  %eq3 = icmp eq i64 %call, 34, !dbg !184
  %eq.i644 = zext i1 %eq3 to i64, !dbg !184
  %and.r = trunc i64 %eq.i644 to i1, !dbg !184
  br label %and.merge, !dbg !184

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i644, %and.rhs ], !dbg !184
  %and.l5 = trunc i64 %and to i1, !dbg !184
  br i1 %and.l5, label %and.rhs6, label %and.merge7, !dbg !184

and.rhs6:                                         ; preds = %and.merge
  %self8 = load i64, ptr %self, align 8, !dbg !184, !tbaa !9
  %call9 = call i64 @Lexer.peek2(i64 %self8), !dbg !184
  %eq10 = icmp eq i64 %call9, 34, !dbg !184
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !184
  %and.r12 = trunc i64 %eq.i6411 to i1, !dbg !184
  br label %and.merge7, !dbg !184

and.merge7:                                       ; preds = %and.rhs6, %and.merge
  %and13 = phi i64 [ 0, %and.merge ], [ %eq.i6411, %and.rhs6 ], !dbg !184
  %cond = trunc i64 %and13 to i1, !dbg !184
  br i1 %cond, label %then, label %else, !dbg !184

then:                                             ; preds = %and.merge7
  %self14 = load i64, ptr %self, align 8, !dbg !184, !tbaa !9
  %call15 = call i64 @Lexer.advance(i64 %self14), !dbg !184
  %self16 = load i64, ptr %self, align 8, !dbg !184, !tbaa !9
  %call17 = call i64 @Lexer.advance(i64 %self16), !dbg !184
  %self18 = load i64, ptr %self, align 8, !dbg !184, !tbaa !9
  %call19 = call i64 @Lexer.advance(i64 %self18), !dbg !184
  %self20 = load i64, ptr %self, align 8, !dbg !222, !tbaa !9
  %s.ptr21 = inttoptr i64 %self20 to ptr, !dbg !222
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !222
  %pos = load i64, ptr %field22, align 8, !dbg !222
  %start = alloca i64, align 8, !dbg !222
  store i64 %pos, ptr %start, align 8, !dbg !222
    #dbg_declare(ptr %start, !190, !DIExpression(), !223)
  br label %while.cond, !dbg !224

else:                                             ; preds = %and.merge7
  br label %merge, !dbg !225

merge:                                            ; preds = %else
  %self100 = load i64, ptr %self, align 8, !dbg !225, !tbaa !9
  %call101 = call i64 @Lexer.advance(i64 %self100), !dbg !225
  %self102 = load i64, ptr %self, align 8, !dbg !226, !tbaa !9
  %s.ptr103 = inttoptr i64 %self102 to ptr, !dbg !226
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 2, !dbg !226
  %pos105 = load i64, ptr %field104, align 8, !dbg !226
  %start106 = alloca i64, align 8, !dbg !226
  store i64 %pos105, ptr %start106, align 8, !dbg !226
    #dbg_declare(ptr %start106, !193, !DIExpression(), !227)
  br label %while.cond107, !dbg !228

while.cond:                                       ; preds = %merge82, %then
  %self23 = load i64, ptr %self, align 8, !dbg !224, !tbaa !9
  %s.ptr24 = inttoptr i64 %self23 to ptr, !dbg !224
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !224
  %ch26 = load i64, ptr %field25, align 8, !dbg !224
  %ne = icmp ne i64 %ch26, -1, !dbg !224
  %ne.i64 = zext i1 %ne to i64, !dbg !224
  %cond27 = trunc i64 %ne.i64 to i1, !dbg !224
  br i1 %cond27, label %while.body, label %while.end, !dbg !224

while.body:                                       ; preds = %while.cond
  %self28 = load i64, ptr %self, align 8, !dbg !224, !tbaa !9
  %s.ptr29 = inttoptr i64 %self28 to ptr, !dbg !224
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !224
  %ch31 = load i64, ptr %field30, align 8, !dbg !224
  %eq32 = icmp eq i64 %ch31, 34, !dbg !224
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !224
  %and.l34 = trunc i64 %eq.i6433 to i1, !dbg !224
  br i1 %and.l34, label %and.rhs35, label %and.merge36, !dbg !224

while.end:                                        ; preds = %while.cond
  %self87 = load i64, ptr %self, align 8, !dbg !229, !tbaa !9
  %s.ptr88 = inttoptr i64 %self87 to ptr, !dbg !229
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !229
  %source90 = load i64, ptr %field89, align 8, !dbg !229
  %self91 = load i64, ptr %self, align 8, !dbg !229, !tbaa !9
  %s.ptr92 = inttoptr i64 %self91 to ptr, !dbg !229
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 2, !dbg !229
  %pos94 = load i64, ptr %field93, align 8, !dbg !229
  %call95 = call i64 @slice(i64 %source90, i64 %pos, i64 %pos94), !dbg !229
  %lit96 = alloca i64, align 8, !dbg !229
  store i64 %call95, ptr %lit96, align 8, !dbg !229
    #dbg_declare(ptr %lit96, !192, !DIExpression(), !230)
  %self97 = load i64, ptr %self, align 8, !dbg !225, !tbaa !9
  %start_pos98 = load i64, ptr %start_pos, align 8, !dbg !225, !tbaa !9
  %call99 = call i64 @Lexer.make_token(i64 %self97, i64 9, i64 %call95, i64 %start_pos98), !dbg !225
  ret i64 %call99, !dbg !225

and.rhs35:                                        ; preds = %while.body
  %self37 = load i64, ptr %self, align 8, !dbg !224, !tbaa !9
  %call38 = call i64 @Lexer.peek(i64 %self37), !dbg !224
  %eq39 = icmp eq i64 %call38, 34, !dbg !224
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !224
  %and.r41 = trunc i64 %eq.i6440 to i1, !dbg !224
  br label %and.merge36, !dbg !224

and.merge36:                                      ; preds = %and.rhs35, %while.body
  %and42 = phi i64 [ 0, %while.body ], [ %eq.i6440, %and.rhs35 ], !dbg !224
  %and.l43 = trunc i64 %and42 to i1, !dbg !224
  br i1 %and.l43, label %and.rhs44, label %and.merge45, !dbg !224

and.rhs44:                                        ; preds = %and.merge36
  %self46 = load i64, ptr %self, align 8, !dbg !224, !tbaa !9
  %call47 = call i64 @Lexer.peek2(i64 %self46), !dbg !224
  %eq48 = icmp eq i64 %call47, 34, !dbg !224
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !224
  %and.r50 = trunc i64 %eq.i6449 to i1, !dbg !224
  br label %and.merge45, !dbg !224

and.merge45:                                      ; preds = %and.rhs44, %and.merge36
  %and51 = phi i64 [ 0, %and.merge36 ], [ %eq.i6449, %and.rhs44 ], !dbg !224
  %cond52 = trunc i64 %and51 to i1, !dbg !224
  br i1 %cond52, label %then53, label %else54, !dbg !224

then53:                                           ; preds = %and.merge45
  %self56 = load i64, ptr %self, align 8, !dbg !231, !tbaa !9
  %s.ptr57 = inttoptr i64 %self56 to ptr, !dbg !231
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !231
  %source = load i64, ptr %field58, align 8, !dbg !231
  %self59 = load i64, ptr %self, align 8, !dbg !231, !tbaa !9
  %s.ptr60 = inttoptr i64 %self59 to ptr, !dbg !231
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !231
  %pos62 = load i64, ptr %field61, align 8, !dbg !231
  %call63 = call i64 @slice(i64 %source, i64 %pos, i64 %pos62), !dbg !231
  %lit = alloca i64, align 8, !dbg !231
  store i64 %call63, ptr %lit, align 8, !dbg !231
    #dbg_declare(ptr %lit, !191, !DIExpression(), !232)
  %self64 = load i64, ptr %self, align 8, !dbg !231, !tbaa !9
  %call65 = call i64 @Lexer.advance(i64 %self64), !dbg !231
  %self66 = load i64, ptr %self, align 8, !dbg !231, !tbaa !9
  %call67 = call i64 @Lexer.advance(i64 %self66), !dbg !231
  %self68 = load i64, ptr %self, align 8, !dbg !231, !tbaa !9
  %call69 = call i64 @Lexer.advance(i64 %self68), !dbg !231
  %self70 = load i64, ptr %self, align 8, !dbg !233, !tbaa !9
  %start_pos71 = load i64, ptr %start_pos, align 8, !dbg !233, !tbaa !9
  %call72 = call i64 @Lexer.make_token(i64 %self70, i64 9, i64 %call63, i64 %start_pos71), !dbg !233
  ret i64 %call72, !dbg !233

else54:                                           ; preds = %and.merge45
  br label %merge55, !dbg !233

merge55:                                          ; preds = %else54
  %self73 = load i64, ptr %self, align 8, !dbg !233, !tbaa !9
  %s.ptr74 = inttoptr i64 %self73 to ptr, !dbg !233
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 4, !dbg !233
  %ch76 = load i64, ptr %field75, align 8, !dbg !233
  %eq77 = icmp eq i64 %ch76, 10, !dbg !233
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !233
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !233
  br i1 %cond79, label %then80, label %else81, !dbg !233

then80:                                           ; preds = %merge55
  %self83 = load i64, ptr %self, align 8, !dbg !233, !tbaa !9
  %call84 = call i64 @Lexer.consume_newline(i64 %self83), !dbg !233
  br label %merge82, !dbg !233

else81:                                           ; preds = %merge55
  %self85 = load i64, ptr %self, align 8, !dbg !233, !tbaa !9
  %call86 = call i64 @Lexer.advance(i64 %self85), !dbg !233
  br label %merge82, !dbg !233

merge82:                                          ; preds = %else81, %then80
  %ifval = phi i64 [ %call84, %then80 ], [ %call86, %else81 ], !dbg !233
  br label %while.cond, !dbg !233

while.cond107:                                    ; preds = %while.body108, %merge
  %self110 = load i64, ptr %self, align 8, !dbg !228, !tbaa !9
  %s.ptr111 = inttoptr i64 %self110 to ptr, !dbg !228
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 4, !dbg !228
  %ch113 = load i64, ptr %field112, align 8, !dbg !228
  %ne114 = icmp ne i64 %ch113, 34, !dbg !228
  %ne.i64115 = zext i1 %ne114 to i64, !dbg !228
  %and.l116 = trunc i64 %ne.i64115 to i1, !dbg !228
  br i1 %and.l116, label %and.rhs117, label %and.merge118, !dbg !228

while.body108:                                    ; preds = %and.merge129
  %self139 = load i64, ptr %self, align 8, !dbg !228, !tbaa !9
  %call140 = call i64 @Lexer.advance(i64 %self139), !dbg !228
  br label %while.cond107, !dbg !228

while.end109:                                     ; preds = %and.merge129
  %self141 = load i64, ptr %self, align 8, !dbg !234, !tbaa !9
  %s.ptr142 = inttoptr i64 %self141 to ptr, !dbg !234
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 0, !dbg !234
  %source144 = load i64, ptr %field143, align 8, !dbg !234
  %self145 = load i64, ptr %self, align 8, !dbg !234, !tbaa !9
  %s.ptr146 = inttoptr i64 %self145 to ptr, !dbg !234
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 2, !dbg !234
  %pos148 = load i64, ptr %field147, align 8, !dbg !234
  %call149 = call i64 @slice(i64 %source144, i64 %pos105, i64 %pos148), !dbg !234
  %lit150 = alloca i64, align 8, !dbg !234
  store i64 %call149, ptr %lit150, align 8, !dbg !234
    #dbg_declare(ptr %lit150, !194, !DIExpression(), !235)
  %self151 = load i64, ptr %self, align 8, !dbg !234, !tbaa !9
  %s.ptr152 = inttoptr i64 %self151 to ptr, !dbg !234
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 4, !dbg !234
  %ch154 = load i64, ptr %field153, align 8, !dbg !234
  %eq155 = icmp eq i64 %ch154, 34, !dbg !234
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !234
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !234
  br i1 %cond157, label %then158, label %else159, !dbg !234

and.rhs117:                                       ; preds = %while.cond107
  %self119 = load i64, ptr %self, align 8, !dbg !228, !tbaa !9
  %s.ptr120 = inttoptr i64 %self119 to ptr, !dbg !228
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 4, !dbg !228
  %ch122 = load i64, ptr %field121, align 8, !dbg !228
  %ne123 = icmp ne i64 %ch122, -1, !dbg !228
  %ne.i64124 = zext i1 %ne123 to i64, !dbg !228
  %and.r125 = trunc i64 %ne.i64124 to i1, !dbg !228
  br label %and.merge118, !dbg !228

and.merge118:                                     ; preds = %and.rhs117, %while.cond107
  %and126 = phi i64 [ 0, %while.cond107 ], [ %ne.i64124, %and.rhs117 ], !dbg !228
  %and.l127 = trunc i64 %and126 to i1, !dbg !228
  br i1 %and.l127, label %and.rhs128, label %and.merge129, !dbg !228

and.rhs128:                                       ; preds = %and.merge118
  %self130 = load i64, ptr %self, align 8, !dbg !228, !tbaa !9
  %s.ptr131 = inttoptr i64 %self130 to ptr, !dbg !228
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 4, !dbg !228
  %ch133 = load i64, ptr %field132, align 8, !dbg !228
  %ne134 = icmp ne i64 %ch133, 10, !dbg !228
  %ne.i64135 = zext i1 %ne134 to i64, !dbg !228
  %and.r136 = trunc i64 %ne.i64135 to i1, !dbg !228
  br label %and.merge129, !dbg !228

and.merge129:                                     ; preds = %and.rhs128, %and.merge118
  %and137 = phi i64 [ 0, %and.merge118 ], [ %ne.i64135, %and.rhs128 ], !dbg !228
  %cond138 = trunc i64 %and137 to i1, !dbg !228
  br i1 %cond138, label %while.body108, label %while.end109, !dbg !228

then158:                                          ; preds = %while.end109
  %self161 = load i64, ptr %self, align 8, !dbg !234, !tbaa !9
  %call162 = call i64 @Lexer.advance(i64 %self161), !dbg !234
  br label %merge160, !dbg !234

else159:                                          ; preds = %while.end109
  br label %merge160, !dbg !234

merge160:                                         ; preds = %else159, %then158
  %ifval163 = phi i64 [ %call162, %then158 ], [ 0, %else159 ], !dbg !234
  %self164 = load i64, ptr %self, align 8, !dbg !187, !tbaa !9
  %start_pos165 = load i64, ptr %start_pos, align 8, !dbg !187, !tbaa !9
  %call166 = call i64 @Lexer.make_token(i64 %self164, i64 7, i64 %call149, i64 %start_pos165), !dbg !187
  ret i64 %call166, !dbg !187
}

declare i64 @slice(i64, i64, i64)

declare i64 @ends_stmt(i64)

define internal i64 @is_ident_cont(i64 %0) !dbg !236 {
entry:
  %ch = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %ch, align 8, !dbg !214
  %ch1 = load i64, ptr %ch, align 8, !dbg !237, !tbaa !9
  %call = call i64 @is_ident_start(i64 %ch1), !dbg !237
  %or.l = trunc i64 %call to i1, !dbg !237
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !237

or.rhs:                                           ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !237, !tbaa !9
  %call3 = call i64 @is_digit(i64 %ch2), !dbg !237
  br label %or.merge, !dbg !237

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !237
  ret i64 %or, !dbg !237
}

declare i64 @keyword_lookup(i64)

define internal i64 @is_hex_digit(i64 %0) !dbg !213 {
entry:
  %ch = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %ch, align 8, !dbg !186
  %ch1 = load i64, ptr %ch, align 8, !dbg !212, !tbaa !9
  %call = call i64 @is_digit(i64 %ch1), !dbg !212
  %or.l = trunc i64 %call to i1, !dbg !212
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !212

or.rhs:                                           ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !212, !tbaa !9
  %ge = icmp sge i64 %ch2, 97, !dbg !212
  %ge.i64 = zext i1 %ge to i64, !dbg !212
  %and.l = trunc i64 %ge.i64 to i1, !dbg !212
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !212

or.merge:                                         ; preds = %and.merge, %entry
  %or = phi i64 [ 1, %entry ], [ %and, %and.merge ], !dbg !212
  %or.l4 = trunc i64 %or to i1, !dbg !212
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !212

and.rhs:                                          ; preds = %or.rhs
  %ch3 = load i64, ptr %ch, align 8, !dbg !212, !tbaa !9
  %le = icmp sle i64 %ch3, 102, !dbg !212
  %le.i64 = zext i1 %le to i64, !dbg !212
  %and.r = trunc i64 %le.i64 to i1, !dbg !212
  br label %and.merge, !dbg !212

and.merge:                                        ; preds = %and.rhs, %or.rhs
  %and = phi i64 [ 0, %or.rhs ], [ %le.i64, %and.rhs ], !dbg !212
  br label %or.merge, !dbg !212

or.rhs5:                                          ; preds = %or.merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !212, !tbaa !9
  %ge8 = icmp sge i64 %ch7, 65, !dbg !212
  %ge.i649 = zext i1 %ge8 to i64, !dbg !212
  %and.l10 = trunc i64 %ge.i649 to i1, !dbg !212
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !212

or.merge6:                                        ; preds = %and.merge12, %or.merge
  %or18 = phi i64 [ 1, %or.merge ], [ %and17, %and.merge12 ], !dbg !212
  ret i64 %or18, !dbg !212

and.rhs11:                                        ; preds = %or.rhs5
  %ch13 = load i64, ptr %ch, align 8, !dbg !212, !tbaa !9
  %le14 = icmp sle i64 %ch13, 70, !dbg !212
  %le.i6415 = zext i1 %le14 to i64, !dbg !212
  %and.r16 = trunc i64 %le.i6415 to i1, !dbg !212
  br label %and.merge12, !dbg !212

and.merge12:                                      ; preds = %and.rhs11, %or.rhs5
  %and17 = phi i64 [ 0, %or.rhs5 ], [ %le.i6415, %and.rhs11 ], !dbg !212
  br label %or.merge6, !dbg !212
}

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/lexer/lexer.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lexer.new", linkageName: "Lexer.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "l", scope: !2, file: !1, line: 21, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 21, column: 9, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 21, scope: !2)
!14 = !DILocation(line: 32, column: 9, scope: !2)
!15 = distinct !DISubprogram(name: "Lexer.advance", linkageName: "Lexer.advance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 37, column: 21, scope: !15)
!17 = !DILocation(line: 38, column: 22, scope: !15)
!18 = !DILocation(line: 39, column: 22, scope: !15)
!19 = !DILocation(line: 40, column: 13, scope: !15)
!20 = !DILocation(line: 42, column: 17, scope: !15)
!21 = !DILocation(line: 43, column: 18, scope: !15)
!22 = !DILocation(line: 44, column: 23, scope: !15)
!23 = !DILocation(line: 45, column: 18, scope: !15)
!24 = distinct !DISubprogram(name: "Lexer.peek", linkageName: "Lexer.peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 50, column: 13, scope: !24)
!26 = !DILocation(line: 52, column: 9, scope: !24)
!27 = distinct !DISubprogram(name: "Lexer.peek2", linkageName: "Lexer.peek2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "p", scope: !27, file: !1, line: 56, type: !7)
!30 = !DILocation(line: 56, column: 9, scope: !27)
!31 = !DILocation(line: 56, scope: !27)
!32 = !DILocation(line: 58, column: 13, scope: !27)
!33 = !DILocation(line: 60, column: 9, scope: !27)
!34 = distinct !DISubprogram(name: "Lexer.cur_pos", linkageName: "Lexer.cur_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 64, column: 9, scope: !34)
!36 = distinct !DISubprogram(name: "Lexer.make_token", linkageName: "Lexer.make_token", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 68, column: 9, scope: !36)
!38 = distinct !DISubprogram(name: "Lexer.tokenize", linkageName: "Lexer.tokenize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41}
!40 = !DILocalVariable(name: "tokens", scope: !38, file: !1, line: 72, type: !7)
!41 = !DILocalVariable(name: "t", scope: !38, file: !1, line: 74, type: !7)
!42 = !DILocation(line: 72, column: 9, scope: !38)
!43 = !DILocation(line: 72, scope: !38)
!44 = !DILocation(line: 73, column: 9, scope: !38)
!45 = !DILocation(line: 74, column: 13, scope: !38)
!46 = !DILocation(line: 74, scope: !38)
!47 = !DILocation(line: 80, column: 9, scope: !38)
!48 = !DILocation(line: 77, column: 17, scope: !38)
!49 = distinct !DISubprogram(name: "Lexer.next_token", linkageName: "Lexer.next_token", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53}
!51 = !DILocalVariable(name: "pos", scope: !49, file: !1, line: 85, type: !7)
!52 = !DILocalVariable(name: "tok", scope: !49, file: !1, line: 106, type: !7)
!53 = !DILocalVariable(name: "lex", scope: !49, file: !1, line: 345, type: !7)
!54 = !DILocation(line: 85, column: 9, scope: !49)
!55 = !DILocation(line: 85, scope: !49)
!56 = !DILocation(line: 95, column: 13, scope: !49)
!57 = !DILocation(line: 90, column: 32, scope: !49)
!58 = !DILocation(line: 92, column: 17, scope: !49)
!59 = !DILocation(line: 103, column: 13, scope: !49)
!60 = !DILocation(line: 106, column: 9, scope: !49)
!61 = !DILocation(line: 106, scope: !49)
!62 = !DILocation(line: 100, column: 32, scope: !49)
!63 = !DILocation(line: 101, column: 17, scope: !49)
!64 = !DILocation(line: 109, column: 17, scope: !49)
!65 = !DILocation(line: 350, column: 17, scope: !49)
!66 = !DILocation(line: 354, column: 24, scope: !49)
!67 = !DILocation(line: 355, column: 9, scope: !49)
!68 = !DILocation(line: 112, column: 17, scope: !49)
!69 = !DILocation(line: 115, column: 17, scope: !49)
!70 = !DILocation(line: 118, column: 17, scope: !49)
!71 = !DILocation(line: 121, column: 17, scope: !49)
!72 = !DILocation(line: 124, column: 17, scope: !49)
!73 = !DILocation(line: 127, column: 17, scope: !49)
!74 = !DILocation(line: 130, column: 17, scope: !49)
!75 = !DILocation(line: 133, column: 17, scope: !49)
!76 = !DILocation(line: 136, column: 17, scope: !49)
!77 = !DILocation(line: 154, column: 21, scope: !49)
!78 = !DILocation(line: 143, column: 25, scope: !49)
!79 = !DILocation(line: 150, column: 25, scope: !49)
!80 = !DILocation(line: 147, column: 25, scope: !49)
!81 = !DILocation(line: 167, column: 21, scope: !49)
!82 = !DILocation(line: 160, column: 21, scope: !49)
!83 = !DILocation(line: 164, column: 21, scope: !49)
!84 = !DILocation(line: 176, column: 21, scope: !49)
!85 = !DILocation(line: 173, column: 21, scope: !49)
!86 = !DILocation(line: 195, column: 21, scope: !49)
!87 = !DILocation(line: 182, column: 21, scope: !49)
!88 = !DILocation(line: 188, column: 25, scope: !49)
!89 = !DILocation(line: 191, column: 25, scope: !49)
!90 = !DILocation(line: 214, column: 21, scope: !49)
!91 = !DILocation(line: 201, column: 21, scope: !49)
!92 = !DILocation(line: 207, column: 25, scope: !49)
!93 = !DILocation(line: 210, column: 25, scope: !49)
!94 = !DILocation(line: 231, column: 21, scope: !49)
!95 = !DILocation(line: 220, column: 21, scope: !49)
!96 = !DILocation(line: 224, column: 21, scope: !49)
!97 = !DILocation(line: 228, column: 21, scope: !49)
!98 = !DILocation(line: 252, column: 21, scope: !49)
!99 = !DILocation(line: 237, column: 21, scope: !49)
!100 = !DILocation(line: 241, column: 21, scope: !49)
!101 = !DILocation(line: 245, column: 21, scope: !49)
!102 = !DILocation(line: 249, column: 21, scope: !49)
!103 = !DILocation(line: 269, column: 21, scope: !49)
!104 = !DILocation(line: 258, column: 21, scope: !49)
!105 = !DILocation(line: 262, column: 21, scope: !49)
!106 = !DILocation(line: 266, column: 21, scope: !49)
!107 = !DILocation(line: 278, column: 21, scope: !49)
!108 = !DILocation(line: 275, column: 21, scope: !49)
!109 = !DILocation(line: 287, column: 21, scope: !49)
!110 = !DILocation(line: 284, column: 21, scope: !49)
!111 = !DILocation(line: 304, column: 21, scope: !49)
!112 = !DILocation(line: 298, column: 21, scope: !49)
!113 = !DILocation(line: 301, column: 21, scope: !49)
!114 = !DILocation(line: 313, column: 21, scope: !49)
!115 = !DILocation(line: 310, column: 21, scope: !49)
!116 = !DILocation(line: 322, column: 21, scope: !49)
!117 = !DILocation(line: 319, column: 21, scope: !49)
!118 = !DILocation(line: 331, column: 21, scope: !49)
!119 = !DILocation(line: 328, column: 21, scope: !49)
!120 = !DILocation(line: 335, column: 17, scope: !49)
!121 = !DILocation(line: 338, column: 17, scope: !49)
!122 = !DILocation(line: 340, column: 17, scope: !49)
!123 = !DILocation(line: 342, column: 17, scope: !49)
!124 = !DILocation(line: 344, column: 17, scope: !49)
!125 = !DILocation(line: 345, column: 13, scope: !49)
!126 = !DILocation(line: 345, scope: !49)
!127 = !DILocation(line: 347, column: 21, scope: !49)
!128 = distinct !DISubprogram(name: "Lexer.skip_whitespace_and_comments", linkageName: "Lexer.skip_whitespace_and_comments", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130}
!130 = !DILocalVariable(name: "depth", scope: !128, file: !1, line: 378, type: !7)
!131 = !DILocation(line: 361, column: 18, scope: !132)
!132 = distinct !DISubprogram(name: "Lexer.consume_newline", linkageName: "Lexer.consume_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 365, column: 9, scope: !128)
!134 = !DILocation(line: 366, column: 13, scope: !128)
!135 = !DILocation(line: 396, column: 13, scope: !128)
!136 = !DILocation(line: 370, column: 17, scope: !128)
!137 = !DILocation(line: 373, column: 17, scope: !128)
!138 = !DILocation(line: 378, column: 17, scope: !128)
!139 = !DILocation(line: 378, scope: !128)
!140 = !DILocation(line: 379, column: 17, scope: !128)
!141 = !DILocation(line: 394, column: 17, scope: !128)
!142 = !DILocation(line: 383, column: 31, scope: !128)
!143 = !DILocation(line: 387, column: 31, scope: !128)
!144 = !DILocation(line: 360, column: 19, scope: !132)
!145 = distinct !DISubprogram(name: "Lexer.scan_char_literal", linkageName: "Lexer.scan_char_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148}
!147 = !DILocalVariable(name: "val", scope: !145, file: !1, line: 519, type: !7)
!148 = !DILocalVariable(name: "val_str", scope: !145, file: !1, line: 538, type: !7)
!149 = !DILocation(line: 510, column: 9, scope: !150)
!150 = distinct !DISubprogram(name: "Lexer.scan_number", linkageName: "Lexer.scan_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152, !153, !154}
!152 = !DILocalVariable(name: "start", scope: !150, file: !1, line: 462, type: !7)
!153 = !DILocalVariable(name: "is_float", scope: !150, file: !1, line: 463, type: !7)
!154 = !DILocalVariable(name: "lit", scope: !150, file: !1, line: 506, type: !7)
!155 = !DILocation(line: 519, column: 9, scope: !145)
!156 = !DILocation(line: 519, scope: !145)
!157 = !DILocation(line: 529, column: 24, scope: !145)
!158 = !DILocation(line: 532, column: 17, scope: !145)
!159 = !DILocation(line: 522, column: 36, scope: !145)
!160 = !DILocation(line: 523, column: 42, scope: !145)
!161 = !DILocation(line: 524, column: 42, scope: !145)
!162 = !DILocation(line: 525, column: 42, scope: !145)
!163 = !DILocation(line: 526, column: 41, scope: !145)
!164 = !DILocation(line: 527, column: 41, scope: !145)
!165 = !DILocation(line: 528, column: 41, scope: !145)
!166 = !DILocation(line: 538, column: 9, scope: !145)
!167 = !DILocation(line: 538, scope: !145)
!168 = !DILocation(line: 539, column: 9, scope: !145)
!169 = distinct !DISubprogram(name: "Lexer.scan_string", linkageName: "Lexer.scan_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172}
!171 = !DILocalVariable(name: "start", scope: !169, file: !1, line: 412, type: !7)
!172 = !DILocalVariable(name: "lit", scope: !169, file: !1, line: 419, type: !7)
!173 = !DILocation(line: 407, column: 9, scope: !174)
!174 = distinct !DISubprogram(name: "Lexer.scan_ident", linkageName: "Lexer.scan_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177, !178}
!176 = !DILocalVariable(name: "start", scope: !174, file: !1, line: 401, type: !7)
!177 = !DILocalVariable(name: "lit", scope: !174, file: !1, line: 405, type: !7)
!178 = !DILocalVariable(name: "kind", scope: !174, file: !1, line: 406, type: !7)
!179 = !DILocation(line: 412, column: 9, scope: !169)
!180 = !DILocation(line: 412, scope: !169)
!181 = !DILocation(line: 413, column: 9, scope: !169)
!182 = !DILocation(line: 419, column: 9, scope: !169)
!183 = !DILocation(line: 419, scope: !169)
!184 = !DILocation(line: 423, column: 9, scope: !169)
!185 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 544, column: 5, scope: !185)
!187 = !DILocation(line: 458, column: 9, scope: !188)
!188 = distinct !DISubprogram(name: "Lexer.scan_raw_string", linkageName: "Lexer.scan_raw_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194}
!190 = !DILocalVariable(name: "start", scope: !188, file: !1, line: 431, type: !7)
!191 = !DILocalVariable(name: "lit", scope: !188, file: !1, line: 434, type: !7)
!192 = !DILocalVariable(name: "lit", scope: !188, file: !1, line: 446, type: !7)
!193 = !DILocalVariable(name: "start", scope: !188, file: !1, line: 450, type: !7)
!194 = !DILocalVariable(name: "lit", scope: !188, file: !1, line: 454, type: !7)
!195 = !DILocation(line: 462, column: 9, scope: !150)
!196 = !DILocation(line: 462, scope: !150)
!197 = !DILocation(line: 463, column: 9, scope: !150)
!198 = !DILocation(line: 463, scope: !150)
!199 = !DILocation(line: 468, column: 13, scope: !150)
!200 = !DILocation(line: 471, column: 13, scope: !150)
!201 = !DILocation(line: 477, column: 13, scope: !150)
!202 = !DILocation(line: 480, column: 13, scope: !150)
!203 = !DILocation(line: 483, column: 9, scope: !150)
!204 = !DILocation(line: 488, column: 22, scope: !150)
!205 = !DILocation(line: 490, column: 13, scope: !150)
!206 = !DILocation(line: 496, column: 22, scope: !150)
!207 = !DILocation(line: 501, column: 13, scope: !150)
!208 = !DILocation(line: 506, column: 9, scope: !150)
!209 = !DILocation(line: 506, scope: !150)
!210 = !DILocation(line: 508, column: 13, scope: !150)
!211 = distinct !DISubprogram(name: "is_ident_start", linkageName: "is_ident_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 548, column: 5, scope: !213)
!213 = distinct !DISubprogram(name: "is_hex_digit", linkageName: "is_hex_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = !DILocation(line: 552, column: 5, scope: !211)
!215 = !DILocation(line: 401, column: 9, scope: !174)
!216 = !DILocation(line: 401, scope: !174)
!217 = !DILocation(line: 402, column: 9, scope: !174)
!218 = !DILocation(line: 405, column: 9, scope: !174)
!219 = !DILocation(line: 405, scope: !174)
!220 = !DILocation(line: 406, column: 9, scope: !174)
!221 = !DILocation(line: 406, scope: !174)
!222 = !DILocation(line: 431, column: 13, scope: !188)
!223 = !DILocation(line: 431, scope: !188)
!224 = !DILocation(line: 432, column: 13, scope: !188)
!225 = !DILocation(line: 447, column: 13, scope: !188)
!226 = !DILocation(line: 450, column: 9, scope: !188)
!227 = !DILocation(line: 450, scope: !188)
!228 = !DILocation(line: 451, column: 9, scope: !188)
!229 = !DILocation(line: 446, column: 13, scope: !188)
!230 = !DILocation(line: 446, scope: !188)
!231 = !DILocation(line: 434, column: 21, scope: !188)
!232 = !DILocation(line: 434, scope: !188)
!233 = !DILocation(line: 438, column: 21, scope: !188)
!234 = !DILocation(line: 454, column: 9, scope: !188)
!235 = !DILocation(line: 454, scope: !188)
!236 = distinct !DISubprogram(name: "is_ident_cont", linkageName: "is_ident_cont", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!237 = !DILocation(line: 556, column: 5, scope: !236)
