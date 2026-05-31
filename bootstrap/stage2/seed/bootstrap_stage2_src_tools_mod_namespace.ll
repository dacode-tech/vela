; ModuleID = 'bootstrap/stage2/src/tools/mod/namespace.vl'
source_filename = "bootstrap/stage2/src/tools/mod/namespace.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@NS_STATUS_UNVERIFIED = constant i64 0
@NS_STATUS_PENDING = constant i64 1
@NS_STATUS_DNS_VERIFIED = constant i64 2
@NS_STATUS_SCM_VERIFIED = constant i64 3
@NS_STATUS_ORG_VERIFIED = constant i64 4
@NS_STATUS_FROZEN = constant i64 5
@NS_CLAIM_DNS = constant i64 0
@NS_CLAIM_SCM = constant i64 1
@NS_CLAIM_ORG = constant i64 2
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"@vela/\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"@vela\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"@std/\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"@std\00" }>
@.vstr.12 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"namespace name is empty\00" }>
@.vstr.13 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"namespace name exceeds 64 characters\00" }>
@.vstr.14 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"namespace must start with @\00" }>
@.vstr.15 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"namespace name too short after @\00" }>
@.vstr.16 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"namespace must start with lowercase letter or digit after @\00" }>
@.vstr.17 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"invalid character in namespace name\00" }>
@.vstr.18 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"namespace must not end with hyphen\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"unverified\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pending\00" }>
@.vstr.25 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dns_verified\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"scm_verified\00" }>
@.vstr.27 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"org_verified\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"frozen\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"dns\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"scm\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"org\00" }>
@.vstr.33 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.34 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"claim namespace is empty\00" }>
@.vstr.35 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"cannot claim reserved namespace\00" }>
@.vstr.36 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"dns claim requires dns_txt record\00" }>
@.vstr.37 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"scm claim requires scm_url\00" }>
@.vstr.38 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"org claim requires org_name\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"no\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"yes\00" }>
@.vstr.48 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Namespace Claim: \00" }>
@.vstr.49 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"  Method: \00" }>
@.vstr.50 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"  Verified: \00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"  DNS TXT: \00" }>
@.vstr.53 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"  SCM URL: \00" }>
@.vstr.54 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  Org: \00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.58 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  Message: \00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.63 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.64 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A{\0A\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A}\0A\00" }>
@.vstr.67 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"namespace\00" }>
@.vstr.68 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.74 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.75 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"verified\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>

declare i64 @println(i64)

define internal i64 @str_has(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !11
  %call = call i64 @len(i64 %needle1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !15, !tbaa !11
  %call3 = call i64 @len(i64 %haystack2), !dbg !15
  %needle4 = load i64, ptr %needle, align 8, !dbg !15, !tbaa !11
  %call5 = call i64 @len(i64 %needle4), !dbg !15
  %lt = icmp slt i64 %call3, %call5, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond6, label %then7, label %else8, !dbg !15

then7:                                            ; preds = %merge
  ret i64 0, !dbg !16

else8:                                            ; preds = %merge
  br label %merge9, !dbg !16

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !11
    #dbg_declare(ptr %i, !6, !DIExpression(), !18)
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !19, !tbaa !11
  %call11 = call i64 @len(i64 %haystack10), !dbg !19
  %needle12 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !11
  %call13 = call i64 @len(i64 %needle12), !dbg !19
  %sub = sub i64 %call11, %call13, !dbg !19
  %add = add i64 %sub, 1, !dbg !19
  %limit = alloca i64, align 8, !dbg !19
  store i64 %add, ptr %limit, align 8, !dbg !19
    #dbg_declare(ptr %limit, !8, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge46, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %lt15 = icmp slt i64 %i14, %add, !dbg !21
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !21
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !21
  br i1 %cond17, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !22
  store i64 1, ptr %ok, align 8, !dbg !22, !tbaa !11
    #dbg_declare(ptr %ok, !9, !DIExpression(), !23)
  %j = alloca i64, align 8, !dbg !24
  store i64 0, ptr %j, align 8, !dbg !24, !tbaa !11
    #dbg_declare(ptr %j, !10, !DIExpression(), !25)
  br label %while.cond18, !dbg !26

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !27

while.cond18:                                     ; preds = %merge37, %while.body
  %j21 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %needle22 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %call23 = call i64 @len(i64 %needle22), !dbg !26
  %lt24 = icmp slt i64 %j21, %call23, !dbg !26
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !26
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !26
  br i1 %cond26, label %while.body19, label %while.end20, !dbg !26

while.body19:                                     ; preds = %while.cond18
  %haystack27 = load i64, ptr %haystack, align 8, !dbg !26, !tbaa !11
  %i28 = load i64, ptr %i, align 8, !dbg !26, !tbaa !11
  %j29 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %add30 = add i64 %i28, %j29, !dbg !26
  %chr = call i64 @byte_at(i64 %haystack27, i64 %add30), !dbg !26
  %needle31 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %j32 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %chr33 = call i64 @byte_at(i64 %needle31, i64 %j32), !dbg !26
  %ne = icmp ne i64 %chr, %chr33, !dbg !26
  %ne.i64 = zext i1 %ne to i64, !dbg !26
  %cond34 = trunc i64 %ne.i64 to i1, !dbg !26
  br i1 %cond34, label %then35, label %else36, !dbg !26

while.end20:                                      ; preds = %while.cond18
  %ok42 = load i64, ptr %ok, align 8, !dbg !28, !tbaa !11
  %cond43 = trunc i64 %ok42 to i1, !dbg !28
  br i1 %cond43, label %then44, label %else45, !dbg !28

then35:                                           ; preds = %while.body19
  store i64 0, ptr %ok, align 8, !dbg !29, !tbaa !11
  %needle38 = load i64, ptr %needle, align 8, !dbg !30, !tbaa !11
  %call39 = call i64 @len(i64 %needle38), !dbg !30
  store i64 %call39, ptr %j, align 8, !dbg !30, !tbaa !11
  br label %merge37, !dbg !30

else36:                                           ; preds = %while.body19
  br label %merge37, !dbg !30

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !30
  %j40 = load i64, ptr %j, align 8, !dbg !28, !tbaa !11
  %add41 = add i64 %j40, 1, !dbg !28
  store i64 %add41, ptr %j, align 8, !dbg !28, !tbaa !11
  br label %while.cond18, !dbg !28

then44:                                           ; preds = %while.end20
  ret i64 1, !dbg !31

else45:                                           ; preds = %while.end20
  br label %merge46, !dbg !31

merge46:                                          ; preds = %else45
  %i47 = load i64, ptr %i, align 8, !dbg !32, !tbaa !11
  %add48 = add i64 %i47, 1, !dbg !32
  store i64 %add48, ptr %i, align 8, !dbg !32, !tbaa !11
  br label %while.cond, !dbg !32
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @is_lower(i64 %0) !dbg !33 {
entry:
  %b = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %b, align 8, !dbg !27
  %b1 = load i64, ptr %b, align 8, !dbg !27, !tbaa !11
  %ge = icmp sge i64 %b1, 97, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  %cond = trunc i64 %ge.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !27, !tbaa !11
  %le = icmp sle i64 %b2, 122, !dbg !27
  %le.i64 = zext i1 %le to i64, !dbg !27
  %cond3 = trunc i64 %le.i64 to i1, !dbg !27
  br i1 %cond3, label %then4, label %else5, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !34
  ret i64 0, !dbg !35

then4:                                            ; preds = %then
  ret i64 1, !dbg !34

else5:                                            ; preds = %then
  br label %merge6, !dbg !34

merge6:                                           ; preds = %else5
  br label %merge, !dbg !34
}

define internal i64 @is_digit(i64 %0) !dbg !36 {
entry:
  %b = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %b, align 8, !dbg !35
  %b1 = load i64, ptr %b, align 8, !dbg !35, !tbaa !11
  %ge = icmp sge i64 %b1, 48, !dbg !35
  %ge.i64 = zext i1 %ge to i64, !dbg !35
  %cond = trunc i64 %ge.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !35, !tbaa !11
  %le = icmp sle i64 %b2, 57, !dbg !35
  %le.i64 = zext i1 %le to i64, !dbg !35
  %cond3 = trunc i64 %le.i64 to i1, !dbg !35
  br i1 %cond3, label %then4, label %else5, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !37
  ret i64 0, !dbg !38

then4:                                            ; preds = %then
  ret i64 1, !dbg !37

else5:                                            ; preds = %then
  br label %merge6, !dbg !37

merge6:                                           ; preds = %else5
  br label %merge, !dbg !37
}

define internal i64 @ns_is_ns_char(i64 %0) !dbg !39 {
entry:
  %b = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %b, align 8, !dbg !38
  %b1 = load i64, ptr %b, align 8, !dbg !38, !tbaa !11
  %call = call i64 @is_lower(i64 %b1), !dbg !38
  %cond = trunc i64 %call to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 1, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !40, !tbaa !11
  %call3 = call i64 @is_digit(i64 %b2), !dbg !40
  %cond4 = trunc i64 %call3 to i1, !dbg !40
  br i1 %cond4, label %then5, label %else6, !dbg !40

then5:                                            ; preds = %merge
  ret i64 1, !dbg !41

else6:                                            ; preds = %merge
  br label %merge7, !dbg !41

merge7:                                           ; preds = %else6
  %b8 = load i64, ptr %b, align 8, !dbg !41, !tbaa !11
  %eq = icmp eq i64 %b8, 45, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond9, label %then10, label %else11, !dbg !41

then10:                                           ; preds = %merge7
  ret i64 1, !dbg !42

else11:                                           ; preds = %merge7
  br label %merge12, !dbg !42

merge12:                                          ; preds = %else11
  %b13 = load i64, ptr %b, align 8, !dbg !42, !tbaa !11
  %eq14 = icmp eq i64 %b13, 95, !dbg !42
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !42
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !42
  br i1 %cond16, label %then17, label %else18, !dbg !42

then17:                                           ; preds = %merge12
  ret i64 1, !dbg !43

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !43

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !44
}

define internal i64 @ns_min(i64 %0, i64 %1) !dbg !45 {
entry:
  %a = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %a, align 8, !dbg !44
  %b = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %b, align 8, !dbg !44
  %a1 = load i64, ptr %a, align 8, !dbg !44, !tbaa !11
  %b2 = load i64, ptr %b, align 8, !dbg !44, !tbaa !11
  %lt = icmp slt i64 %a1, %b2, !dbg !44
  %lt.i64 = zext i1 %lt to i64, !dbg !44
  %cond = trunc i64 %lt.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !46, !tbaa !11
  ret i64 %a3, !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !47, !tbaa !11
  ret i64 %b4, !dbg !47
}

define internal i64 @ns_min3(i64 %0, i64 %1, i64 %2) !dbg !48 {
entry:
  %a = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %a, align 8, !dbg !47
  %b = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %b, align 8, !dbg !47
  %c = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %c, align 8, !dbg !47
  %a1 = load i64, ptr %a, align 8, !dbg !49, !tbaa !11
  %b2 = load i64, ptr %b, align 8, !dbg !49, !tbaa !11
  %call = call i64 @ns_min(i64 %a1, i64 %b2), !dbg !49
  %c3 = load i64, ptr %c, align 8, !dbg !49, !tbaa !11
  %call4 = call i64 @ns_min(i64 %call, i64 %c3), !dbg !49
  ret i64 %call4, !dbg !49
}

define i64 @Namespace.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %name = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %name, !dbg !49
}

define i64 @Namespace.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @Namespace.__field_get_package(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  %package = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %package, !dbg !49
}

define i64 @Namespace.__field_set_package(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @Namespace.__field_get_owner(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  %owner = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %owner, !dbg !49
}

define i64 @Namespace.__field_set_owner(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @Namespace.__field_get_status(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !49
  %status = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %status, !dbg !49
}

define i64 @Namespace.__field_set_status(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @Namespace.__field_get_domain(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !49
  %domain = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %domain, !dbg !49
}

define i64 @Namespace.__field_set_domain(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @Namespace.__field_get_frozen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !49
  %frozen = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %frozen, !dbg !49
}

define i64 @Namespace.__field_set_frozen(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_namespace(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %namespace = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %namespace, !dbg !49
}

define i64 @NamespaceClaim.__field_set_namespace(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_claimant(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  %claimant = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %claimant, !dbg !49
}

define i64 @NamespaceClaim.__field_set_claimant(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_method(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  %method = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %method, !dbg !49
}

define i64 @NamespaceClaim.__field_set_method(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_dns_txt(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !49
  %dns_txt = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %dns_txt, !dbg !49
}

define i64 @NamespaceClaim.__field_set_dns_txt(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_scm_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !49
  %scm_url = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %scm_url, !dbg !49
}

define i64 @NamespaceClaim.__field_set_scm_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_org_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !49
  %org_name = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %org_name, !dbg !49
}

define i64 @NamespaceClaim.__field_set_org_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_verified(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !49
  %verified = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %verified, !dbg !49
}

define i64 @NamespaceClaim.__field_set_verified(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @NamespaceClaim.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !49
  %message = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %message, !dbg !49
}

define i64 @NamespaceClaim.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @TyposquatResult.__field_get_candidate(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %candidate = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %candidate, !dbg !49
}

define i64 @TyposquatResult.__field_set_candidate(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @TyposquatResult.__field_get_similar_to(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  %similar_to = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %similar_to, !dbg !49
}

define i64 @TyposquatResult.__field_set_similar_to(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @TyposquatResult.__field_get_distance(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  %distance = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %distance, !dbg !49
}

define i64 @TyposquatResult.__field_set_distance(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @TyposquatResult.__field_get_is_suspect(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !49
  %is_suspect = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %is_suspect, !dbg !49
}

define i64 @TyposquatResult.__field_set_is_suspect(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !49
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @ns_create(i64 %0) !dbg !50 {
entry:
  %name = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %name, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %name1 = load i64, ptr %name, align 8, !dbg !51, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %name1, ptr %field, align 8, !dbg !51
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 0, ptr %field4, align 8, !dbg !51
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 0, ptr %field6, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  ret i64 %struct.i64, !dbg !51
}

declare noalias ptr @malloc(i32)

define i64 @ns_create_claim(i64 %0, i64 %1) !dbg !52 {
entry:
  %namespace = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %namespace, align 8, !dbg !51
  %method = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %method, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %namespace1 = load i64, ptr %namespace, align 8, !dbg !53, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %namespace1, ptr %field, align 8, !dbg !53
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !53
  %method3 = load i64, ptr %method, align 8, !dbg !53, !tbaa !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 %method3, ptr %field4, align 8, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !53
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !53
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !53
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !53
  store i64 0, ptr %field8, align 8, !dbg !53
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  ret i64 %struct.i64, !dbg !53
}

define internal i64 @ns_new_typosquat_result(i64 %0, i64 %1, i64 %2) !dbg !54 {
entry:
  %candidate = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %candidate, align 8, !dbg !53
  %similar = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %similar, align 8, !dbg !53
  %dist = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %dist, align 8, !dbg !53
  %suspect = alloca i64, align 8, !dbg !57
  store i64 0, ptr %suspect, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %suspect, !56, !DIExpression(), !58)
  %dist1 = load i64, ptr %dist, align 8, !dbg !57, !tbaa !11
  %le = icmp sle i64 %dist1, 2, !dbg !57
  %le.i64 = zext i1 %le to i64, !dbg !57
  %cond = trunc i64 %le.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  store i64 1, ptr %suspect, align 8, !dbg !59, !tbaa !11
  br label %merge, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !59
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %candidate2 = load i64, ptr %candidate, align 8, !dbg !60, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %candidate2, ptr %field, align 8, !dbg !60
  %similar3 = load i64, ptr %similar, align 8, !dbg !60, !tbaa !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %similar3, ptr %field4, align 8, !dbg !60
  %dist5 = load i64, ptr %dist, align 8, !dbg !60, !tbaa !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %dist5, ptr %field6, align 8, !dbg !60
  %suspect7 = load i64, ptr %suspect, align 8, !dbg !60, !tbaa !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 %suspect7, ptr %field8, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  ret i64 %struct.i64, !dbg !60
}

define i64 @ns_is_reserved(i64 %0) !dbg !61 {
entry:
  %name = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %name, align 8, !dbg !60
  %name1 = load i64, ptr %name, align 8, !dbg !60, !tbaa !11
  %call = call i64 @starts_with(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !60
  %cond = trunc i64 %call to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i64 1, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !62, !tbaa !11
  %streq = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !62
  %cond3 = trunc i64 %streq to i1, !dbg !62
  br i1 %cond3, label %then4, label %else5, !dbg !62

then4:                                            ; preds = %merge
  ret i64 1, !dbg !63

else5:                                            ; preds = %merge
  br label %merge6, !dbg !63

merge6:                                           ; preds = %else5
  %name7 = load i64, ptr %name, align 8, !dbg !63, !tbaa !11
  %call8 = call i64 @starts_with(i64 %name7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !63
  %cond9 = trunc i64 %call8 to i1, !dbg !63
  br i1 %cond9, label %then10, label %else11, !dbg !63

then10:                                           ; preds = %merge6
  ret i64 1, !dbg !64

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !64

merge12:                                          ; preds = %else11
  %name13 = load i64, ptr %name, align 8, !dbg !64, !tbaa !11
  %streq14 = call i64 @str_eq(i64 %name13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !64
  %cond15 = trunc i64 %streq14 to i1, !dbg !64
  br i1 %cond15, label %then16, label %else17, !dbg !64

then16:                                           ; preds = %merge12
  ret i64 1, !dbg !65

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !65

merge18:                                          ; preds = %else17
  ret i64 0, !dbg !66
}

declare i64 @starts_with(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @ns_validate_name(i64 %0) !dbg !67 {
entry:
  %name = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %name, align 8, !dbg !66
  %name1 = load i64, ptr %name, align 8, !dbg !66, !tbaa !11
  %call = call i64 @len(i64 %name1), !dbg !66
  %eq = icmp eq i64 %call, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !73, !tbaa !11
  %call3 = call i64 @len(i64 %name2), !dbg !73
  %gt = icmp sgt i64 %call3, 64, !dbg !73
  %gt.i64 = zext i1 %gt to i64, !dbg !73
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !73
  br i1 %cond4, label %then5, label %else6, !dbg !73

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !74

else6:                                            ; preds = %merge
  br label %merge7, !dbg !74

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !74, !tbaa !11
  %chr = call i64 @byte_at(i64 %name8, i64 0), !dbg !74
  %ne = icmp ne i64 %chr, 64, !dbg !74
  %ne.i64 = zext i1 %ne to i64, !dbg !74
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !74
  br i1 %cond9, label %then10, label %else11, !dbg !74

then10:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !75

else11:                                           ; preds = %merge7
  br label %merge12, !dbg !75

merge12:                                          ; preds = %else11
  %name13 = load i64, ptr %name, align 8, !dbg !75, !tbaa !11
  %call14 = call i64 @len(i64 %name13), !dbg !75
  %lt = icmp slt i64 %call14, 2, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond15, label %then16, label %else17, !dbg !75

then16:                                           ; preds = %merge12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !76

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !76

merge18:                                          ; preds = %else17
  %name19 = load i64, ptr %name, align 8, !dbg !77, !tbaa !11
  %chr20 = call i64 @byte_at(i64 %name19, i64 1), !dbg !77
  %first_after = alloca i64, align 8, !dbg !77
  store i64 %chr20, ptr %first_after, align 8, !dbg !77
    #dbg_declare(ptr %first_after, !69, !DIExpression(), !78)
  %call21 = call i64 @is_lower(i64 %chr20), !dbg !77
  %not.cmp = icmp eq i64 %call21, 0, !dbg !77
  %not = zext i1 %not.cmp to i64, !dbg !77
  %cond22 = trunc i64 %not to i1, !dbg !77
  br i1 %cond22, label %then23, label %else24, !dbg !77

then23:                                           ; preds = %merge18
  %call26 = call i64 @is_digit(i64 %chr20), !dbg !77
  %not.cmp27 = icmp eq i64 %call26, 0, !dbg !77
  %not28 = zext i1 %not.cmp27 to i64, !dbg !77
  %cond29 = trunc i64 %not28 to i1, !dbg !77
  br i1 %cond29, label %then30, label %else31, !dbg !77

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !79

merge25:                                          ; preds = %else24, %merge32
  %ifval = phi i64 [ 0, %merge32 ], [ 0, %else24 ], !dbg !79
  %i = alloca i64, align 8, !dbg !80
  store i64 1, ptr %i, align 8, !dbg !80, !tbaa !11
    #dbg_declare(ptr %i, !70, !DIExpression(), !81)
  br label %while.cond, !dbg !82

then30:                                           ; preds = %then23
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !79

else31:                                           ; preds = %then23
  br label %merge32, !dbg !79

merge32:                                          ; preds = %else31
  br label %merge25, !dbg !79

while.cond:                                       ; preds = %merge48, %merge25
  %i33 = load i64, ptr %i, align 8, !dbg !82, !tbaa !11
  %name34 = load i64, ptr %name, align 8, !dbg !82, !tbaa !11
  %call35 = call i64 @len(i64 %name34), !dbg !82
  %lt36 = icmp slt i64 %i33, %call35, !dbg !82
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !82
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !82
  br i1 %cond38, label %while.body, label %while.end, !dbg !82

while.body:                                       ; preds = %while.cond
  %name39 = load i64, ptr %name, align 8, !dbg !83, !tbaa !11
  %i40 = load i64, ptr %i, align 8, !dbg !83, !tbaa !11
  %chr41 = call i64 @byte_at(i64 %name39, i64 %i40), !dbg !83
  %b = alloca i64, align 8, !dbg !83
  store i64 %chr41, ptr %b, align 8, !dbg !83
    #dbg_declare(ptr %b, !71, !DIExpression(), !84)
  %call42 = call i64 @ns_is_ns_char(i64 %chr41), !dbg !83
  %not.cmp43 = icmp eq i64 %call42, 0, !dbg !83
  %not44 = zext i1 %not.cmp43 to i64, !dbg !83
  %cond45 = trunc i64 %not44 to i1, !dbg !83
  br i1 %cond45, label %then46, label %else47, !dbg !83

while.end:                                        ; preds = %while.cond
  %name50 = load i64, ptr %name, align 8, !dbg !85, !tbaa !11
  %name51 = load i64, ptr %name, align 8, !dbg !85, !tbaa !11
  %call52 = call i64 @len(i64 %name51), !dbg !85
  %sub = sub i64 %call52, 1, !dbg !85
  %chr53 = call i64 @byte_at(i64 %name50, i64 %sub), !dbg !85
  %last = alloca i64, align 8, !dbg !85
  store i64 %chr53, ptr %last, align 8, !dbg !85
    #dbg_declare(ptr %last, !72, !DIExpression(), !86)
  %eq54 = icmp eq i64 %chr53, 45, !dbg !85
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !85
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !85
  br i1 %cond56, label %then57, label %else58, !dbg !85

then46:                                           ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !87

else47:                                           ; preds = %while.body
  br label %merge48, !dbg !87

merge48:                                          ; preds = %else47
  %i49 = load i64, ptr %i, align 8, !dbg !88, !tbaa !11
  %add = add i64 %i49, 1, !dbg !88
  store i64 %add, ptr %i, align 8, !dbg !88, !tbaa !11
  br label %while.cond, !dbg !88

then57:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !89

else58:                                           ; preds = %while.end
  br label %merge59, !dbg !89

merge59:                                          ; preds = %else58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !90
}

define i64 @ns_is_valid_pkg_name(i64 %0) !dbg !91 {
entry:
  %name = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %name, align 8, !dbg !90
  %name1 = load i64, ptr %name, align 8, !dbg !90, !tbaa !11
  %call = call i64 @len(i64 %name1), !dbg !90
  %eq = icmp eq i64 %call, 0, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %cond = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  ret i64 0, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !95, !tbaa !11
  %call3 = call i64 @len(i64 %name2), !dbg !95
  %gt = icmp sgt i64 %call3, 64, !dbg !95
  %gt.i64 = zext i1 %gt to i64, !dbg !95
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !95
  br i1 %cond4, label %then5, label %else6, !dbg !95

then5:                                            ; preds = %merge
  ret i64 0, !dbg !96

else6:                                            ; preds = %merge
  br label %merge7, !dbg !96

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !96, !tbaa !11
  %chr = call i64 @byte_at(i64 %name8, i64 0), !dbg !96
  %call9 = call i64 @is_lower(i64 %chr), !dbg !96
  %not.cmp = icmp eq i64 %call9, 0, !dbg !96
  %not = zext i1 %not.cmp to i64, !dbg !96
  %cond10 = trunc i64 %not to i1, !dbg !96
  br i1 %cond10, label %then11, label %else12, !dbg !96

then11:                                           ; preds = %merge7
  ret i64 0, !dbg !97

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !97

merge13:                                          ; preds = %else12
  %i = alloca i64, align 8, !dbg !98
  store i64 0, ptr %i, align 8, !dbg !98, !tbaa !11
    #dbg_declare(ptr %i, !93, !DIExpression(), !99)
  br label %while.cond, !dbg !100

while.cond:                                       ; preds = %merge27, %merge13
  %i14 = load i64, ptr %i, align 8, !dbg !100, !tbaa !11
  %name15 = load i64, ptr %name, align 8, !dbg !100, !tbaa !11
  %call16 = call i64 @len(i64 %name15), !dbg !100
  %lt = icmp slt i64 %i14, %call16, !dbg !100
  %lt.i64 = zext i1 %lt to i64, !dbg !100
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !100
  br i1 %cond17, label %while.body, label %while.end, !dbg !100

while.body:                                       ; preds = %while.cond
  %name18 = load i64, ptr %name, align 8, !dbg !101, !tbaa !11
  %i19 = load i64, ptr %i, align 8, !dbg !101, !tbaa !11
  %chr20 = call i64 @byte_at(i64 %name18, i64 %i19), !dbg !101
  %b = alloca i64, align 8, !dbg !101
  store i64 %chr20, ptr %b, align 8, !dbg !101
    #dbg_declare(ptr %b, !94, !DIExpression(), !102)
  %call21 = call i64 @ns_is_ns_char(i64 %chr20), !dbg !101
  %not.cmp22 = icmp eq i64 %call21, 0, !dbg !101
  %not23 = zext i1 %not.cmp22 to i64, !dbg !101
  %cond24 = trunc i64 %not23 to i1, !dbg !101
  br i1 %cond24, label %then25, label %else26, !dbg !101

while.end:                                        ; preds = %while.cond
  %name29 = load i64, ptr %name, align 8, !dbg !103, !tbaa !11
  %name30 = load i64, ptr %name, align 8, !dbg !103, !tbaa !11
  %call31 = call i64 @len(i64 %name30), !dbg !103
  %sub = sub i64 %call31, 1, !dbg !103
  %chr32 = call i64 @byte_at(i64 %name29, i64 %sub), !dbg !103
  %eq33 = icmp eq i64 %chr32, 45, !dbg !103
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !103
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !103
  br i1 %cond35, label %then36, label %else37, !dbg !103

then25:                                           ; preds = %while.body
  ret i64 0, !dbg !104

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !104

merge27:                                          ; preds = %else26
  %i28 = load i64, ptr %i, align 8, !dbg !103, !tbaa !11
  %add = add i64 %i28, 1, !dbg !103
  store i64 %add, ptr %i, align 8, !dbg !103, !tbaa !11
  br label %while.cond, !dbg !103

then36:                                           ; preds = %while.end
  ret i64 0, !dbg !105

else37:                                           ; preds = %while.end
  br label %merge38, !dbg !105

merge38:                                          ; preds = %else37
  ret i64 1, !dbg !106
}

define i64 @ns_parse_qualified(i64 %0) !dbg !107 {
entry:
  %full_name = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %full_name, align 8, !dbg !106
  %result = alloca i64, align 8, !dbg !112
  %call = call i64 @ns_create(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !112
  store i64 %call, ptr %result, align 8, !dbg !112, !tbaa !11
    #dbg_declare(ptr %result, !109, !DIExpression(), !113)
  %full_name1 = load i64, ptr %full_name, align 8, !dbg !112, !tbaa !11
  %call2 = call i64 @len(i64 %full_name1), !dbg !112
  %eq = icmp eq i64 %call2, 0, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !114, !tbaa !11
  ret i64 %result3, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %full_name4 = load i64, ptr %full_name, align 8, !dbg !114, !tbaa !11
  %chr = call i64 @byte_at(i64 %full_name4, i64 0), !dbg !114
  %ne = icmp ne i64 %chr, 64, !dbg !114
  %ne.i64 = zext i1 %ne to i64, !dbg !114
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !114
  br i1 %cond5, label %then6, label %else7, !dbg !114

then6:                                            ; preds = %merge
  %result9 = load i64, ptr %result, align 8, !dbg !115, !tbaa !11
  ret i64 %result9, !dbg !115

else7:                                            ; preds = %merge
  br label %merge8, !dbg !115

merge8:                                           ; preds = %else7
  %slash_pos = alloca i64, align 8, !dbg !116
  store i64 -1, ptr %slash_pos, align 8, !dbg !116, !tbaa !11
    #dbg_declare(ptr %slash_pos, !110, !DIExpression(), !117)
  %i = alloca i64, align 8, !dbg !118
  store i64 1, ptr %i, align 8, !dbg !118, !tbaa !11
    #dbg_declare(ptr %i, !111, !DIExpression(), !119)
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %merge22, %merge8
  %i10 = load i64, ptr %i, align 8, !dbg !120, !tbaa !11
  %full_name11 = load i64, ptr %full_name, align 8, !dbg !120, !tbaa !11
  %call12 = call i64 @len(i64 %full_name11), !dbg !120
  %lt = icmp slt i64 %i10, %call12, !dbg !120
  %lt.i64 = zext i1 %lt to i64, !dbg !120
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !120
  br i1 %cond13, label %while.body, label %while.end, !dbg !120

while.body:                                       ; preds = %while.cond
  %full_name14 = load i64, ptr %full_name, align 8, !dbg !120, !tbaa !11
  %i15 = load i64, ptr %i, align 8, !dbg !120, !tbaa !11
  %chr16 = call i64 @byte_at(i64 %full_name14, i64 %i15), !dbg !120
  %eq17 = icmp eq i64 %chr16, 47, !dbg !120
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !120
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !120
  br i1 %cond19, label %then20, label %else21, !dbg !120

while.end:                                        ; preds = %while.cond
  %slash_pos27 = load i64, ptr %slash_pos, align 8, !dbg !121, !tbaa !11
  %lt28 = icmp slt i64 %slash_pos27, 0, !dbg !121
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !121
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !121
  br i1 %cond30, label %then31, label %else32, !dbg !121

then20:                                           ; preds = %while.body
  %i23 = load i64, ptr %i, align 8, !dbg !122, !tbaa !11
  store i64 %i23, ptr %slash_pos, align 8, !dbg !122, !tbaa !11
  %full_name24 = load i64, ptr %full_name, align 8, !dbg !123, !tbaa !11
  %call25 = call i64 @len(i64 %full_name24), !dbg !123
  store i64 %call25, ptr %i, align 8, !dbg !123, !tbaa !11
  br label %merge22, !dbg !123

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !123

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call25, %then20 ], [ 0, %else21 ], !dbg !123
  %i26 = load i64, ptr %i, align 8, !dbg !121, !tbaa !11
  %add = add i64 %i26, 1, !dbg !121
  store i64 %add, ptr %i, align 8, !dbg !121, !tbaa !11
  br label %while.cond, !dbg !121

then31:                                           ; preds = %while.end
  %full_name34 = load i64, ptr %full_name, align 8, !dbg !124, !tbaa !11
  %result35 = load i64, ptr %result, align 8, !dbg !124, !tbaa !11
  %s.ptr = inttoptr i64 %result35 to ptr, !dbg !124
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !124
  store i64 %full_name34, ptr %field, align 8, !dbg !124
  %result36 = load i64, ptr %result, align 8, !dbg !125, !tbaa !11
  ret i64 %result36, !dbg !125

else32:                                           ; preds = %while.end
  br label %merge33, !dbg !125

merge33:                                          ; preds = %else32
  %full_name37 = load i64, ptr %full_name, align 8, !dbg !126, !tbaa !11
  %slash_pos38 = load i64, ptr %slash_pos, align 8, !dbg !126, !tbaa !11
  %call39 = call i64 @slice(i64 %full_name37, i64 0, i64 %slash_pos38), !dbg !126
  %result40 = load i64, ptr %result, align 8, !dbg !126, !tbaa !11
  %s.ptr41 = inttoptr i64 %result40 to ptr, !dbg !126
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !126
  store i64 %call39, ptr %field42, align 8, !dbg !126
  %full_name43 = load i64, ptr %full_name, align 8, !dbg !127, !tbaa !11
  %slash_pos44 = load i64, ptr %slash_pos, align 8, !dbg !127, !tbaa !11
  %add45 = add i64 %slash_pos44, 1, !dbg !127
  %full_name46 = load i64, ptr %full_name, align 8, !dbg !127, !tbaa !11
  %call47 = call i64 @len(i64 %full_name46), !dbg !127
  %call48 = call i64 @slice(i64 %full_name43, i64 %add45, i64 %call47), !dbg !127
  %result49 = load i64, ptr %result, align 8, !dbg !127, !tbaa !11
  %s.ptr50 = inttoptr i64 %result49 to ptr, !dbg !127
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !127
  store i64 %call48, ptr %field51, align 8, !dbg !127
  %result52 = load i64, ptr %result, align 8, !dbg !128, !tbaa !11
  ret i64 %result52, !dbg !128
}

declare i64 @slice(i64, i64, i64)

define i64 @ns_edit_distance(i64 %0, i64 %1) !dbg !129 {
entry:
  %a = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %a, align 8, !dbg !128
  %b = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %b, align 8, !dbg !128
  %a1 = load i64, ptr %a, align 8, !dbg !144, !tbaa !11
  %call = call i64 @len(i64 %a1), !dbg !144
  %a_len = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %a_len, align 8, !dbg !144
    #dbg_declare(ptr %a_len, !131, !DIExpression(), !145)
  %b2 = load i64, ptr %b, align 8, !dbg !146, !tbaa !11
  %call3 = call i64 @len(i64 %b2), !dbg !146
  %b_len = alloca i64, align 8, !dbg !146
  store i64 %call3, ptr %b_len, align 8, !dbg !146
    #dbg_declare(ptr %b_len, !132, !DIExpression(), !147)
  %eq = icmp eq i64 %call, 0, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %cond = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  ret i64 %call3, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %eq4 = icmp eq i64 %call3, 0, !dbg !148
  %eq.i645 = zext i1 %eq4 to i64, !dbg !148
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !148
  br i1 %cond6, label %then7, label %else8, !dbg !148

then7:                                            ; preds = %merge
  ret i64 %call, !dbg !149

else8:                                            ; preds = %merge
  br label %merge9, !dbg !149

merge9:                                           ; preds = %else8
  %prev = alloca i64, align 8, !dbg !150
  %call10 = call i64 @List.new(), !dbg !150
  store i64 %call10, ptr %prev, align 8, !dbg !150, !tbaa !11
    #dbg_declare(ptr %prev, !133, !DIExpression(), !151)
  %curr = alloca i64, align 8, !dbg !152
  %call11 = call i64 @List.new(), !dbg !152
  store i64 %call11, ptr %curr, align 8, !dbg !152, !tbaa !11
    #dbg_declare(ptr %curr, !134, !DIExpression(), !153)
  %idx = alloca i64, align 8, !dbg !154
  store i64 0, ptr %idx, align 8, !dbg !154, !tbaa !11
    #dbg_declare(ptr %idx, !135, !DIExpression(), !155)
  br label %while.cond, !dbg !156

while.cond:                                       ; preds = %while.body, %merge9
  %idx12 = load i64, ptr %idx, align 8, !dbg !156, !tbaa !11
  %le = icmp sle i64 %idx12, %call3, !dbg !156
  %le.i64 = zext i1 %le to i64, !dbg !156
  %cond13 = trunc i64 %le.i64 to i1, !dbg !156
  br i1 %cond13, label %while.body, label %while.end, !dbg !156

while.body:                                       ; preds = %while.cond
  %prev14 = load i64, ptr %prev, align 8, !dbg !156, !tbaa !11
  %idx15 = load i64, ptr %idx, align 8, !dbg !156, !tbaa !11
  %call16 = call i64 @List.push(i64 %prev14, i64 %idx15), !dbg !156
  %curr17 = load i64, ptr %curr, align 8, !dbg !156, !tbaa !11
  %call18 = call i64 @List.push(i64 %curr17, i64 0), !dbg !156
  %idx19 = load i64, ptr %idx, align 8, !dbg !157, !tbaa !11
  %add = add i64 %idx19, 1, !dbg !157
  store i64 %add, ptr %idx, align 8, !dbg !157, !tbaa !11
  br label %while.cond, !dbg !157

while.end:                                        ; preds = %while.cond
  %i = alloca i64, align 8, !dbg !158
  store i64 1, ptr %i, align 8, !dbg !158, !tbaa !11
    #dbg_declare(ptr %i, !136, !DIExpression(), !159)
  br label %while.cond20, !dbg !160

while.cond20:                                     ; preds = %while.end44, %while.end
  %i23 = load i64, ptr %i, align 8, !dbg !160, !tbaa !11
  %le24 = icmp sle i64 %i23, %call, !dbg !160
  %le.i6425 = zext i1 %le24 to i64, !dbg !160
  %cond26 = trunc i64 %le.i6425 to i1, !dbg !160
  br i1 %cond26, label %while.body21, label %while.end22, !dbg !160

while.body21:                                     ; preds = %while.cond20
  %call27 = call i64 @List.new(), !dbg !161
  store i64 %call27, ptr %curr, align 8, !dbg !161, !tbaa !11
  %curr28 = load i64, ptr %curr, align 8, !dbg !161, !tbaa !11
  %i29 = load i64, ptr %i, align 8, !dbg !161, !tbaa !11
  %call30 = call i64 @List.push(i64 %curr28, i64 %i29), !dbg !161
  %fill = alloca i64, align 8, !dbg !162
  store i64 1, ptr %fill, align 8, !dbg !162, !tbaa !11
    #dbg_declare(ptr %fill, !137, !DIExpression(), !163)
  br label %while.cond31, !dbg !164

while.end22:                                      ; preds = %while.cond20
  %prev86 = load i64, ptr %prev, align 8, !dbg !165, !tbaa !11
  %idx87 = call i64 @List.__index(i64 %prev86, i64 %call3), !dbg !165
  ret i64 %idx87, !dbg !165

while.cond31:                                     ; preds = %while.body32, %while.body21
  %fill34 = load i64, ptr %fill, align 8, !dbg !164, !tbaa !11
  %le35 = icmp sle i64 %fill34, %call3, !dbg !164
  %le.i6436 = zext i1 %le35 to i64, !dbg !164
  %cond37 = trunc i64 %le.i6436 to i1, !dbg !164
  br i1 %cond37, label %while.body32, label %while.end33, !dbg !164

while.body32:                                     ; preds = %while.cond31
  %curr38 = load i64, ptr %curr, align 8, !dbg !164, !tbaa !11
  %call39 = call i64 @List.push(i64 %curr38, i64 0), !dbg !164
  %fill40 = load i64, ptr %fill, align 8, !dbg !166, !tbaa !11
  %add41 = add i64 %fill40, 1, !dbg !166
  store i64 %add41, ptr %fill, align 8, !dbg !166, !tbaa !11
  br label %while.cond31, !dbg !166

while.end33:                                      ; preds = %while.cond31
  %j = alloca i64, align 8, !dbg !167
  store i64 1, ptr %j, align 8, !dbg !167, !tbaa !11
    #dbg_declare(ptr %j, !138, !DIExpression(), !168)
  br label %while.cond42, !dbg !169

while.cond42:                                     ; preds = %merge60, %while.end33
  %j45 = load i64, ptr %j, align 8, !dbg !169, !tbaa !11
  %le46 = icmp sle i64 %j45, %call3, !dbg !169
  %le.i6447 = zext i1 %le46 to i64, !dbg !169
  %cond48 = trunc i64 %le.i6447 to i1, !dbg !169
  br i1 %cond48, label %while.body43, label %while.end44, !dbg !169

while.body43:                                     ; preds = %while.cond42
  %cost = alloca i64, align 8, !dbg !170
  store i64 1, ptr %cost, align 8, !dbg !170, !tbaa !11
    #dbg_declare(ptr %cost, !139, !DIExpression(), !171)
  %a49 = load i64, ptr %a, align 8, !dbg !170, !tbaa !11
  %i50 = load i64, ptr %i, align 8, !dbg !170, !tbaa !11
  %sub = sub i64 %i50, 1, !dbg !170
  %chr = call i64 @byte_at(i64 %a49, i64 %sub), !dbg !170
  %b51 = load i64, ptr %b, align 8, !dbg !170, !tbaa !11
  %j52 = load i64, ptr %j, align 8, !dbg !170, !tbaa !11
  %sub53 = sub i64 %j52, 1, !dbg !170
  %chr54 = call i64 @byte_at(i64 %b51, i64 %sub53), !dbg !170
  %eq55 = icmp eq i64 %chr, %chr54, !dbg !170
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !170
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !170
  br i1 %cond57, label %then58, label %else59, !dbg !170

while.end44:                                      ; preds = %while.cond42
  %curr83 = load i64, ptr %curr, align 8, !dbg !172, !tbaa !11
  store i64 %curr83, ptr %prev, align 8, !dbg !172, !tbaa !11
  %i84 = load i64, ptr %i, align 8, !dbg !173, !tbaa !11
  %add85 = add i64 %i84, 1, !dbg !173
  store i64 %add85, ptr %i, align 8, !dbg !173, !tbaa !11
  br label %while.cond20, !dbg !173

then58:                                           ; preds = %while.body43
  store i64 0, ptr %cost, align 8, !dbg !174, !tbaa !11
  br label %merge60, !dbg !174

else59:                                           ; preds = %while.body43
  br label %merge60, !dbg !174

merge60:                                          ; preds = %else59, %then58
  %ifval = phi i64 [ 0, %then58 ], [ 0, %else59 ], !dbg !174
  %prev61 = load i64, ptr %prev, align 8, !dbg !175, !tbaa !11
  %j62 = load i64, ptr %j, align 8, !dbg !175, !tbaa !11
  %idx63 = call i64 @List.__index(i64 %prev61, i64 %j62), !dbg !175
  %add64 = add i64 %idx63, 1, !dbg !175
  %del = alloca i64, align 8, !dbg !175
  store i64 %add64, ptr %del, align 8, !dbg !175
    #dbg_declare(ptr %del, !140, !DIExpression(), !176)
  %curr65 = load i64, ptr %curr, align 8, !dbg !177, !tbaa !11
  %j66 = load i64, ptr %j, align 8, !dbg !177, !tbaa !11
  %sub67 = sub i64 %j66, 1, !dbg !177
  %idx68 = call i64 @List.__index(i64 %curr65, i64 %sub67), !dbg !177
  %add69 = add i64 %idx68, 1, !dbg !177
  %ins = alloca i64, align 8, !dbg !177
  store i64 %add69, ptr %ins, align 8, !dbg !177
    #dbg_declare(ptr %ins, !141, !DIExpression(), !178)
  %prev70 = load i64, ptr %prev, align 8, !dbg !179, !tbaa !11
  %j71 = load i64, ptr %j, align 8, !dbg !179, !tbaa !11
  %sub72 = sub i64 %j71, 1, !dbg !179
  %idx73 = call i64 @List.__index(i64 %prev70, i64 %sub72), !dbg !179
  %cost74 = load i64, ptr %cost, align 8, !dbg !179, !tbaa !11
  %add75 = add i64 %idx73, %cost74, !dbg !179
  %sub76 = alloca i64, align 8, !dbg !179
  store i64 %add75, ptr %sub76, align 8, !dbg !179
    #dbg_declare(ptr %sub76, !142, !DIExpression(), !180)
  %call77 = call i64 @ns_min3(i64 %add64, i64 %add69, i64 %add75), !dbg !181
  %best = alloca i64, align 8, !dbg !181
  store i64 %call77, ptr %best, align 8, !dbg !181
    #dbg_declare(ptr %best, !143, !DIExpression(), !182)
  %curr78 = load i64, ptr %curr, align 8, !dbg !183, !tbaa !11
  %j79 = load i64, ptr %j, align 8, !dbg !183, !tbaa !11
  %idx80 = call i64 @List.__index(i64 %curr78, i64 %j79), !dbg !183
  %j81 = load i64, ptr %j, align 8, !dbg !184, !tbaa !11
  %add82 = add i64 %j81, 1, !dbg !184
  store i64 %add82, ptr %j, align 8, !dbg !184, !tbaa !11
  br label %while.cond42, !dbg !184
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define i64 @ns_check_typosquat(i64 %0, i64 %1) !dbg !185 {
entry:
  %name = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %name, align 8, !dbg !165
  %known = alloca i64, align 8, !dbg !165
  store i64 %1, ptr %known, align 8, !dbg !165
  %best_dist = alloca i64, align 8, !dbg !192
  store i64 999, ptr %best_dist, align 8, !dbg !192, !tbaa !11
    #dbg_declare(ptr %best_dist, !187, !DIExpression(), !193)
  %best_match = alloca i64, align 8, !dbg !194
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %best_match, align 8, !dbg !194, !tbaa !11
    #dbg_declare(ptr %best_match, !188, !DIExpression(), !195)
  %i = alloca i64, align 8, !dbg !196
  store i64 0, ptr %i, align 8, !dbg !196, !tbaa !11
    #dbg_declare(ptr %i, !189, !DIExpression(), !197)
  br label %while.cond, !dbg !198

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !198, !tbaa !11
  %known2 = load i64, ptr %known, align 8, !dbg !198, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %known2), !dbg !198
  %lt = icmp slt i64 %i1, %tlen, !dbg !198
  %lt.i64 = zext i1 %lt to i64, !dbg !198
  %cond = trunc i64 %lt.i64 to i1, !dbg !198
  br i1 %cond, label %while.body, label %while.end, !dbg !198

while.body:                                       ; preds = %while.cond
  %known3 = load i64, ptr %known, align 8, !dbg !199, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !199, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %known3, i64 %i4), !dbg !199
  %k = alloca i64, align 8, !dbg !199
  store i64 %tget, ptr %k, align 8, !dbg !199
    #dbg_declare(ptr %k, !190, !DIExpression(), !200)
  %name5 = load i64, ptr %name, align 8, !dbg !199, !tbaa !11
  %streq = call i64 @str_eq(i64 %name5, i64 %tget), !dbg !199
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !199
  %strne = zext i1 %strne.cmp to i64, !dbg !199
  %cond6 = trunc i64 %strne to i1, !dbg !199
  br i1 %cond6, label %then, label %else, !dbg !199

while.end:                                        ; preds = %while.cond
  %best_dist17 = load i64, ptr %best_dist, align 8, !dbg !201, !tbaa !11
  %gt = icmp sgt i64 %best_dist17, 900, !dbg !201
  %gt.i64 = zext i1 %gt to i64, !dbg !201
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !201
  br i1 %cond18, label %then19, label %else20, !dbg !201

then:                                             ; preds = %while.body
  %name7 = load i64, ptr %name, align 8, !dbg !202, !tbaa !11
  %call = call i64 @ns_edit_distance(i64 %name7, i64 %tget), !dbg !202
  %d = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %d, align 8, !dbg !202
    #dbg_declare(ptr %d, !191, !DIExpression(), !203)
  %best_dist8 = load i64, ptr %best_dist, align 8, !dbg !202, !tbaa !11
  %lt9 = icmp slt i64 %call, %best_dist8, !dbg !202
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !202
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !202
  br i1 %cond11, label %then12, label %else13, !dbg !202

else:                                             ; preds = %while.body
  br label %merge, !dbg !204

merge:                                            ; preds = %else, %merge14
  %ifval15 = phi i64 [ %ifval, %merge14 ], [ 0, %else ], !dbg !204
  %i16 = load i64, ptr %i, align 8, !dbg !201, !tbaa !11
  %add = add i64 %i16, 1, !dbg !201
  store i64 %add, ptr %i, align 8, !dbg !201, !tbaa !11
  br label %while.cond, !dbg !201

then12:                                           ; preds = %then
  store i64 %call, ptr %best_dist, align 8, !dbg !205, !tbaa !11
  store i64 %tget, ptr %best_match, align 8, !dbg !204, !tbaa !11
  br label %merge14, !dbg !204

else13:                                           ; preds = %then
  br label %merge14, !dbg !204

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %tget, %then12 ], [ 0, %else13 ], !dbg !204
  br label %merge, !dbg !204

then19:                                           ; preds = %while.end
  %name22 = load i64, ptr %name, align 8, !dbg !206, !tbaa !11
  %call23 = call i64 @ns_new_typosquat_result(i64 %name22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 0), !dbg !206
  ret i64 %call23, !dbg !206

else20:                                           ; preds = %while.end
  br label %merge21, !dbg !206

merge21:                                          ; preds = %else20
  %name24 = load i64, ptr %name, align 8, !dbg !207, !tbaa !11
  %best_match25 = load i64, ptr %best_match, align 8, !dbg !207, !tbaa !11
  %best_dist26 = load i64, ptr %best_dist, align 8, !dbg !207, !tbaa !11
  %call27 = call i64 @ns_new_typosquat_result(i64 %name24, i64 %best_match25, i64 %best_dist26), !dbg !207
  ret i64 %call27, !dbg !207
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @ns_suggest_similar(i64 %0, i64 %1, i64 %2) !dbg !208 {
entry:
  %name = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %name, align 8, !dbg !207
  %known = alloca i64, align 8, !dbg !207
  store i64 %1, ptr %known, align 8, !dbg !207
  %max_results = alloca i64, align 8, !dbg !207
  store i64 %2, ptr %max_results, align 8, !dbg !207
  %results = alloca i64, align 8, !dbg !222
  %call = call i64 @List.new(), !dbg !222
  store i64 %call, ptr %results, align 8, !dbg !222, !tbaa !11
    #dbg_declare(ptr %results, !210, !DIExpression(), !223)
  %dists = alloca i64, align 8, !dbg !224
  %call1 = call i64 @List.new(), !dbg !224
  store i64 %call1, ptr %dists, align 8, !dbg !224, !tbaa !11
    #dbg_declare(ptr %dists, !211, !DIExpression(), !225)
  %names = alloca i64, align 8, !dbg !226
  %call2 = call i64 @List.new(), !dbg !226
  store i64 %call2, ptr %names, align 8, !dbg !226, !tbaa !11
    #dbg_declare(ptr %names, !212, !DIExpression(), !227)
  %i = alloca i64, align 8, !dbg !228
  store i64 0, ptr %i, align 8, !dbg !228, !tbaa !11
    #dbg_declare(ptr %i, !213, !DIExpression(), !229)
  br label %while.cond, !dbg !230

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !230, !tbaa !11
  %known4 = load i64, ptr %known, align 8, !dbg !230, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %known4), !dbg !230
  %lt = icmp slt i64 %i3, %tlen, !dbg !230
  %lt.i64 = zext i1 %lt to i64, !dbg !230
  %cond = trunc i64 %lt.i64 to i1, !dbg !230
  br i1 %cond, label %while.body, label %while.end, !dbg !230

while.body:                                       ; preds = %while.cond
  %known5 = load i64, ptr %known, align 8, !dbg !231, !tbaa !11
  %i6 = load i64, ptr %i, align 8, !dbg !231, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %known5, i64 %i6), !dbg !231
  %k = alloca i64, align 8, !dbg !231
  store i64 %tget, ptr %k, align 8, !dbg !231
    #dbg_declare(ptr %k, !214, !DIExpression(), !232)
  %name7 = load i64, ptr %name, align 8, !dbg !231, !tbaa !11
  %streq = call i64 @str_eq(i64 %name7, i64 %tget), !dbg !231
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !231
  %strne = zext i1 %strne.cmp to i64, !dbg !231
  %cond8 = trunc i64 %strne to i1, !dbg !231
  br i1 %cond8, label %then, label %else, !dbg !231

while.end:                                        ; preds = %while.cond
  %count = alloca i64, align 8, !dbg !233
  store i64 0, ptr %count, align 8, !dbg !233, !tbaa !11
    #dbg_declare(ptr %count, !216, !DIExpression(), !234)
  %used = alloca i64, align 8, !dbg !235
  %call21 = call i64 @List.new(), !dbg !235
  store i64 %call21, ptr %used, align 8, !dbg !235, !tbaa !11
    #dbg_declare(ptr %used, !217, !DIExpression(), !236)
  %u = alloca i64, align 8, !dbg !237
  store i64 0, ptr %u, align 8, !dbg !237, !tbaa !11
    #dbg_declare(ptr %u, !218, !DIExpression(), !238)
  br label %while.cond22, !dbg !239

then:                                             ; preds = %while.body
  %name9 = load i64, ptr %name, align 8, !dbg !240, !tbaa !11
  %call10 = call i64 @ns_edit_distance(i64 %name9, i64 %tget), !dbg !240
  %d = alloca i64, align 8, !dbg !240
  store i64 %call10, ptr %d, align 8, !dbg !240
    #dbg_declare(ptr %d, !215, !DIExpression(), !241)
  %le = icmp sle i64 %call10, 3, !dbg !240
  %le.i64 = zext i1 %le to i64, !dbg !240
  %cond11 = trunc i64 %le.i64 to i1, !dbg !240
  br i1 %cond11, label %then12, label %else13, !dbg !240

else:                                             ; preds = %while.body
  br label %merge, !dbg !240

merge:                                            ; preds = %else, %merge14
  %ifval19 = phi i64 [ %ifval, %merge14 ], [ 0, %else ], !dbg !240
  %i20 = load i64, ptr %i, align 8, !dbg !242, !tbaa !11
  %add = add i64 %i20, 1, !dbg !242
  store i64 %add, ptr %i, align 8, !dbg !242, !tbaa !11
  br label %while.cond, !dbg !242

then12:                                           ; preds = %then
  %dists15 = load i64, ptr %dists, align 8, !dbg !240, !tbaa !11
  %call16 = call i64 @List.push(i64 %dists15, i64 %call10), !dbg !240
  %names17 = load i64, ptr %names, align 8, !dbg !240, !tbaa !11
  %call18 = call i64 @List.push(i64 %names17, i64 %tget), !dbg !240
  br label %merge14, !dbg !240

else13:                                           ; preds = %then
  br label %merge14, !dbg !240

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %call18, %then12 ], [ 0, %else13 ], !dbg !240
  br label %merge, !dbg !240

while.cond22:                                     ; preds = %while.body23, %while.end
  %u25 = load i64, ptr %u, align 8, !dbg !239, !tbaa !11
  %dists26 = load i64, ptr %dists, align 8, !dbg !239, !tbaa !11
  %call27 = call i64 @List.len(i64 %dists26), !dbg !239
  %lt28 = icmp slt i64 %u25, %call27, !dbg !239
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !239
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !239
  br i1 %cond30, label %while.body23, label %while.end24, !dbg !239

while.body23:                                     ; preds = %while.cond22
  %used31 = load i64, ptr %used, align 8, !dbg !239, !tbaa !11
  %call32 = call i64 @List.push(i64 %used31, i64 0), !dbg !239
  %u33 = load i64, ptr %u, align 8, !dbg !243, !tbaa !11
  %add34 = add i64 %u33, 1, !dbg !243
  store i64 %add34, ptr %u, align 8, !dbg !243, !tbaa !11
  br label %while.cond22, !dbg !243

while.end24:                                      ; preds = %while.cond22
  br label %while.cond35, !dbg !244

while.cond35:                                     ; preds = %merge82, %while.end24
  %count38 = load i64, ptr %count, align 8, !dbg !244, !tbaa !11
  %max_results39 = load i64, ptr %max_results, align 8, !dbg !244, !tbaa !11
  %lt40 = icmp slt i64 %count38, %max_results39, !dbg !244
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !244
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !244
  br i1 %cond42, label %while.body36, label %while.end37, !dbg !244

while.body36:                                     ; preds = %while.cond35
  %best_idx = alloca i64, align 8, !dbg !245
  store i64 -1, ptr %best_idx, align 8, !dbg !245, !tbaa !11
    #dbg_declare(ptr %best_idx, !219, !DIExpression(), !246)
  %best_d = alloca i64, align 8, !dbg !247
  store i64 999, ptr %best_d, align 8, !dbg !247, !tbaa !11
    #dbg_declare(ptr %best_d, !220, !DIExpression(), !248)
  %si = alloca i64, align 8, !dbg !249
  store i64 0, ptr %si, align 8, !dbg !249, !tbaa !11
    #dbg_declare(ptr %si, !221, !DIExpression(), !250)
  br label %while.cond43, !dbg !251

while.end37:                                      ; preds = %while.cond35
  %results95 = load i64, ptr %results, align 8, !dbg !252, !tbaa !11
  ret i64 %results95, !dbg !252

while.cond43:                                     ; preds = %merge57, %while.body36
  %si46 = load i64, ptr %si, align 8, !dbg !251, !tbaa !11
  %dists47 = load i64, ptr %dists, align 8, !dbg !251, !tbaa !11
  %call48 = call i64 @List.len(i64 %dists47), !dbg !251
  %lt49 = icmp slt i64 %si46, %call48, !dbg !251
  %lt.i6450 = zext i1 %lt49 to i64, !dbg !251
  %cond51 = trunc i64 %lt.i6450 to i1, !dbg !251
  br i1 %cond51, label %while.body44, label %while.end45, !dbg !251

while.body44:                                     ; preds = %while.cond43
  %used52 = load i64, ptr %used, align 8, !dbg !251, !tbaa !11
  %si53 = load i64, ptr %si, align 8, !dbg !251, !tbaa !11
  %idx = call i64 @List.__index(i64 %used52, i64 %si53), !dbg !251
  %eq = icmp eq i64 %idx, 0, !dbg !251
  %eq.i64 = zext i1 %eq to i64, !dbg !251
  %cond54 = trunc i64 %eq.i64 to i1, !dbg !251
  br i1 %cond54, label %then55, label %else56, !dbg !251

while.end45:                                      ; preds = %while.cond43
  %best_idx76 = load i64, ptr %best_idx, align 8, !dbg !253, !tbaa !11
  %lt77 = icmp slt i64 %best_idx76, 0, !dbg !253
  %lt.i6478 = zext i1 %lt77 to i64, !dbg !253
  %cond79 = trunc i64 %lt.i6478 to i1, !dbg !253
  br i1 %cond79, label %then80, label %else81, !dbg !253

then55:                                           ; preds = %while.body44
  %dists58 = load i64, ptr %dists, align 8, !dbg !251, !tbaa !11
  %si59 = load i64, ptr %si, align 8, !dbg !251, !tbaa !11
  %idx60 = call i64 @List.__index(i64 %dists58, i64 %si59), !dbg !251
  %best_d61 = load i64, ptr %best_d, align 8, !dbg !251, !tbaa !11
  %lt62 = icmp slt i64 %idx60, %best_d61, !dbg !251
  %lt.i6463 = zext i1 %lt62 to i64, !dbg !251
  %cond64 = trunc i64 %lt.i6463 to i1, !dbg !251
  br i1 %cond64, label %then65, label %else66, !dbg !251

else56:                                           ; preds = %while.body44
  br label %merge57, !dbg !254

merge57:                                          ; preds = %else56, %merge67
  %ifval73 = phi i64 [ %ifval72, %merge67 ], [ 0, %else56 ], !dbg !254
  %si74 = load i64, ptr %si, align 8, !dbg !253, !tbaa !11
  %add75 = add i64 %si74, 1, !dbg !253
  store i64 %add75, ptr %si, align 8, !dbg !253, !tbaa !11
  br label %while.cond43, !dbg !253

then65:                                           ; preds = %then55
  %dists68 = load i64, ptr %dists, align 8, !dbg !255, !tbaa !11
  %si69 = load i64, ptr %si, align 8, !dbg !255, !tbaa !11
  %idx70 = call i64 @List.__index(i64 %dists68, i64 %si69), !dbg !255
  store i64 %idx70, ptr %best_d, align 8, !dbg !255, !tbaa !11
  %si71 = load i64, ptr %si, align 8, !dbg !254, !tbaa !11
  store i64 %si71, ptr %best_idx, align 8, !dbg !254, !tbaa !11
  br label %merge67, !dbg !254

else66:                                           ; preds = %then55
  br label %merge67, !dbg !254

merge67:                                          ; preds = %else66, %then65
  %ifval72 = phi i64 [ %si71, %then65 ], [ 0, %else66 ], !dbg !254
  br label %merge57, !dbg !254

then80:                                           ; preds = %while.end45
  %max_results83 = load i64, ptr %max_results, align 8, !dbg !256, !tbaa !11
  store i64 %max_results83, ptr %count, align 8, !dbg !256, !tbaa !11
  br label %merge82, !dbg !256

else81:                                           ; preds = %while.end45
  %results84 = load i64, ptr %results, align 8, !dbg !256, !tbaa !11
  %names85 = load i64, ptr %names, align 8, !dbg !256, !tbaa !11
  %best_idx86 = load i64, ptr %best_idx, align 8, !dbg !256, !tbaa !11
  %idx87 = call i64 @List.__index(i64 %names85, i64 %best_idx86), !dbg !256
  %call88 = call i64 @List.push(i64 %results84, i64 %idx87), !dbg !256
  %used89 = load i64, ptr %used, align 8, !dbg !257, !tbaa !11
  %best_idx90 = load i64, ptr %best_idx, align 8, !dbg !257, !tbaa !11
  %idx91 = call i64 @List.__index(i64 %used89, i64 %best_idx90), !dbg !257
  %count92 = load i64, ptr %count, align 8, !dbg !258, !tbaa !11
  %add93 = add i64 %count92, 1, !dbg !258
  store i64 %add93, ptr %count, align 8, !dbg !258, !tbaa !11
  br label %merge82, !dbg !258

merge82:                                          ; preds = %else81, %then80
  %ifval94 = phi i64 [ %max_results83, %then80 ], [ %add93, %else81 ], !dbg !258
  br label %while.cond35, !dbg !258
}

declare i64 @List.len(i64)

define i64 @ns_verify_status_name(i64 %0) !dbg !259 {
entry:
  %status = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %status, align 8, !dbg !252
  %status1 = load i64, ptr %status, align 8, !dbg !252, !tbaa !11
  %eq = icmp eq i64 %status1, 0, !dbg !252
  %eq.i64 = zext i1 %eq to i64, !dbg !252
  %cond = trunc i64 %eq.i64 to i1, !dbg !252
  br i1 %cond, label %then, label %else, !dbg !252

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !260

else:                                             ; preds = %entry
  br label %merge, !dbg !260

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !260, !tbaa !11
  %eq3 = icmp eq i64 %status2, 1, !dbg !260
  %eq.i644 = zext i1 %eq3 to i64, !dbg !260
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !260
  br i1 %cond5, label %then6, label %else7, !dbg !260

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !261

else7:                                            ; preds = %merge
  br label %merge8, !dbg !261

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !261, !tbaa !11
  %eq10 = icmp eq i64 %status9, 2, !dbg !261
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !261
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !261
  br i1 %cond12, label %then13, label %else14, !dbg !261

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !262

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !262

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !262, !tbaa !11
  %eq17 = icmp eq i64 %status16, 3, !dbg !262
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !262
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !262
  br i1 %cond19, label %then20, label %else21, !dbg !262

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !263

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !263

merge22:                                          ; preds = %else21
  %status23 = load i64, ptr %status, align 8, !dbg !263, !tbaa !11
  %eq24 = icmp eq i64 %status23, 4, !dbg !263
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !263
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !263
  br i1 %cond26, label %then27, label %else28, !dbg !263

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !264

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !264

merge29:                                          ; preds = %else28
  %status30 = load i64, ptr %status, align 8, !dbg !264, !tbaa !11
  %eq31 = icmp eq i64 %status30, 5, !dbg !264
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !264
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !264
  br i1 %cond33, label %then34, label %else35, !dbg !264

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !265

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !265

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !266
}

define internal i64 @ns_claim_method_name(i64 %0) !dbg !267 {
entry:
  %method = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %method, align 8, !dbg !266
  %method1 = load i64, ptr %method, align 8, !dbg !266, !tbaa !11
  %eq = icmp eq i64 %method1, 0, !dbg !266
  %eq.i64 = zext i1 %eq to i64, !dbg !266
  %cond = trunc i64 %eq.i64 to i1, !dbg !266
  br i1 %cond, label %then, label %else, !dbg !266

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !268

else:                                             ; preds = %entry
  br label %merge, !dbg !268

merge:                                            ; preds = %else
  %method2 = load i64, ptr %method, align 8, !dbg !268, !tbaa !11
  %eq3 = icmp eq i64 %method2, 1, !dbg !268
  %eq.i644 = zext i1 %eq3 to i64, !dbg !268
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !268
  br i1 %cond5, label %then6, label %else7, !dbg !268

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !269

else7:                                            ; preds = %merge
  br label %merge8, !dbg !269

merge8:                                           ; preds = %else7
  %method9 = load i64, ptr %method, align 8, !dbg !269, !tbaa !11
  %eq10 = icmp eq i64 %method9, 2, !dbg !269
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !269
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !269
  br i1 %cond12, label %then13, label %else14, !dbg !269

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !270

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !270

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !271
}

define i64 @ns_validate_claim(i64 %0) !dbg !272 {
entry:
  %claim = alloca i64, align 8, !dbg !271
  store i64 %0, ptr %claim, align 8, !dbg !271
  %claim1 = load i64, ptr %claim, align 8, !dbg !271, !tbaa !11
  %s.ptr = inttoptr i64 %claim1 to ptr, !dbg !271
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !271
  %namespace = load i64, ptr %field, align 8, !dbg !271
  %call = call i64 @len(i64 %namespace), !dbg !271
  %eq = icmp eq i64 %call, 0, !dbg !271
  %eq.i64 = zext i1 %eq to i64, !dbg !271
  %cond = trunc i64 %eq.i64 to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !275

else:                                             ; preds = %entry
  br label %merge, !dbg !275

merge:                                            ; preds = %else
  %claim2 = load i64, ptr %claim, align 8, !dbg !276, !tbaa !11
  %s.ptr3 = inttoptr i64 %claim2 to ptr, !dbg !276
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !276
  %namespace5 = load i64, ptr %field4, align 8, !dbg !276
  %call6 = call i64 @ns_validate_name(i64 %namespace5), !dbg !276
  %ns_err = alloca i64, align 8, !dbg !276
  store i64 %call6, ptr %ns_err, align 8, !dbg !276
    #dbg_declare(ptr %ns_err, !274, !DIExpression(), !277)
  %call7 = call i64 @len(i64 %call6), !dbg !276
  %gt = icmp sgt i64 %call7, 0, !dbg !276
  %gt.i64 = zext i1 %gt to i64, !dbg !276
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !276
  br i1 %cond8, label %then9, label %else10, !dbg !276

then9:                                            ; preds = %merge
  ret i64 %call6, !dbg !278

else10:                                           ; preds = %merge
  br label %merge11, !dbg !278

merge11:                                          ; preds = %else10
  %claim12 = load i64, ptr %claim, align 8, !dbg !278, !tbaa !11
  %s.ptr13 = inttoptr i64 %claim12 to ptr, !dbg !278
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !278
  %namespace15 = load i64, ptr %field14, align 8, !dbg !278
  %call16 = call i64 @ns_is_reserved(i64 %namespace15), !dbg !278
  %cond17 = trunc i64 %call16 to i1, !dbg !278
  br i1 %cond17, label %then18, label %else19, !dbg !278

then18:                                           ; preds = %merge11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !279

else19:                                           ; preds = %merge11
  br label %merge20, !dbg !279

merge20:                                          ; preds = %else19
  %claim21 = load i64, ptr %claim, align 8, !dbg !279, !tbaa !11
  %s.ptr22 = inttoptr i64 %claim21 to ptr, !dbg !279
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !279
  %method = load i64, ptr %field23, align 8, !dbg !279
  %eq24 = icmp eq i64 %method, 0, !dbg !279
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !279
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !279
  br i1 %cond26, label %then27, label %else28, !dbg !279

then27:                                           ; preds = %merge20
  %claim30 = load i64, ptr %claim, align 8, !dbg !279, !tbaa !11
  %s.ptr31 = inttoptr i64 %claim30 to ptr, !dbg !279
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !279
  %dns_txt = load i64, ptr %field32, align 8, !dbg !279
  %call33 = call i64 @len(i64 %dns_txt), !dbg !279
  %eq34 = icmp eq i64 %call33, 0, !dbg !279
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !279
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !279
  br i1 %cond36, label %then37, label %else38, !dbg !279

else28:                                           ; preds = %merge20
  br label %merge29, !dbg !280

merge29:                                          ; preds = %else28, %merge39
  %ifval = phi i64 [ 0, %merge39 ], [ 0, %else28 ], !dbg !280
  %claim40 = load i64, ptr %claim, align 8, !dbg !280, !tbaa !11
  %s.ptr41 = inttoptr i64 %claim40 to ptr, !dbg !280
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !280
  %method43 = load i64, ptr %field42, align 8, !dbg !280
  %eq44 = icmp eq i64 %method43, 1, !dbg !280
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !280
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !280
  br i1 %cond46, label %then47, label %else48, !dbg !280

then37:                                           ; preds = %then27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !280

else38:                                           ; preds = %then27
  br label %merge39, !dbg !280

merge39:                                          ; preds = %else38
  br label %merge29, !dbg !280

then47:                                           ; preds = %merge29
  %claim50 = load i64, ptr %claim, align 8, !dbg !280, !tbaa !11
  %s.ptr51 = inttoptr i64 %claim50 to ptr, !dbg !280
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 4, !dbg !280
  %scm_url = load i64, ptr %field52, align 8, !dbg !280
  %call53 = call i64 @len(i64 %scm_url), !dbg !280
  %eq54 = icmp eq i64 %call53, 0, !dbg !280
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !280
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !280
  br i1 %cond56, label %then57, label %else58, !dbg !280

else48:                                           ; preds = %merge29
  br label %merge49, !dbg !281

merge49:                                          ; preds = %else48, %merge59
  %ifval60 = phi i64 [ 0, %merge59 ], [ 0, %else48 ], !dbg !281
  %claim61 = load i64, ptr %claim, align 8, !dbg !281, !tbaa !11
  %s.ptr62 = inttoptr i64 %claim61 to ptr, !dbg !281
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !281
  %method64 = load i64, ptr %field63, align 8, !dbg !281
  %eq65 = icmp eq i64 %method64, 2, !dbg !281
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !281
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !281
  br i1 %cond67, label %then68, label %else69, !dbg !281

then57:                                           ; preds = %then47
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !281

else58:                                           ; preds = %then47
  br label %merge59, !dbg !281

merge59:                                          ; preds = %else58
  br label %merge49, !dbg !281

then68:                                           ; preds = %merge49
  %claim71 = load i64, ptr %claim, align 8, !dbg !281, !tbaa !11
  %s.ptr72 = inttoptr i64 %claim71 to ptr, !dbg !281
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 5, !dbg !281
  %org_name = load i64, ptr %field73, align 8, !dbg !281
  %call74 = call i64 @len(i64 %org_name), !dbg !281
  %eq75 = icmp eq i64 %call74, 0, !dbg !281
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !281
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !281
  br i1 %cond77, label %then78, label %else79, !dbg !281

else69:                                           ; preds = %merge49
  br label %merge70, !dbg !282

merge70:                                          ; preds = %else69, %merge80
  %ifval81 = phi i64 [ 0, %merge80 ], [ 0, %else69 ], !dbg !282
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !283

then78:                                           ; preds = %then68
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !282

else79:                                           ; preds = %then68
  br label %merge80, !dbg !282

merge80:                                          ; preds = %else79
  br label %merge70, !dbg !282
}

define internal i64 @ns_escape_json(i64 %0) !dbg !284 {
entry:
  %s = alloca i64, align 8, !dbg !283
  store i64 %0, ptr %s, align 8, !dbg !283
  %out = alloca i64, align 8, !dbg !289
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !289, !tbaa !11
    #dbg_declare(ptr %out, !286, !DIExpression(), !290)
  %i = alloca i64, align 8, !dbg !291
  store i64 0, ptr %i, align 8, !dbg !291, !tbaa !11
    #dbg_declare(ptr %i, !287, !DIExpression(), !292)
  br label %while.cond, !dbg !293

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !293, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !293, !tbaa !11
  %call = call i64 @len(i64 %s2), !dbg !293
  %lt = icmp slt i64 %i1, %call, !dbg !293
  %lt.i64 = zext i1 %lt to i64, !dbg !293
  %cond = trunc i64 %lt.i64 to i1, !dbg !293
  br i1 %cond, label %while.body, label %while.end, !dbg !293

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !294, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !294, !tbaa !11
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !294
  %b = alloca i64, align 8, !dbg !294
  store i64 %chr, ptr %b, align 8, !dbg !294
    #dbg_declare(ptr %b, !288, !DIExpression(), !295)
  %eq = icmp eq i64 %chr, 92, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !294
  br i1 %cond5, label %then, label %else, !dbg !294

while.end:                                        ; preds = %while.cond
  %out57 = load i64, ptr %out, align 8, !dbg !296, !tbaa !11
  ret i64 %out57, !dbg !296

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !297, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !297
  store i64 %concat, ptr %out, align 8, !dbg !297, !tbaa !11
  br label %merge, !dbg !297

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 10, !dbg !297
  %eq.i648 = zext i1 %eq7 to i64, !dbg !297
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !297
  br i1 %cond9, label %then10, label %else11, !dbg !297

merge:                                            ; preds = %merge12, %then
  %ifval54 = phi i64 [ %concat, %then ], [ %ifval53, %merge12 ], !dbg !298
  %i55 = load i64, ptr %i, align 8, !dbg !299, !tbaa !11
  %add56 = add i64 %i55, 1, !dbg !299
  store i64 %add56, ptr %i, align 8, !dbg !299, !tbaa !11
  br label %while.cond, !dbg !299

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !300, !tbaa !11
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !300
  store i64 %concat14, ptr %out, align 8, !dbg !300, !tbaa !11
  br label %merge12, !dbg !300

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 13, !dbg !300
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !300
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !300
  br i1 %cond17, label %then18, label %else19, !dbg !300

merge12:                                          ; preds = %merge20, %then10
  %ifval53 = phi i64 [ %concat14, %then10 ], [ %ifval52, %merge20 ], !dbg !298
  br label %merge, !dbg !298

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !301, !tbaa !11
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !301
  store i64 %concat22, ptr %out, align 8, !dbg !301, !tbaa !11
  br label %merge20, !dbg !301

else19:                                           ; preds = %else11
  %eq23 = icmp eq i64 %chr, 9, !dbg !301
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !301
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !301
  br i1 %cond25, label %then26, label %else27, !dbg !301

merge20:                                          ; preds = %merge28, %then18
  %ifval52 = phi i64 [ %concat22, %then18 ], [ %ifval51, %merge28 ], !dbg !298
  br label %merge12, !dbg !298

then26:                                           ; preds = %else19
  %out29 = load i64, ptr %out, align 8, !dbg !302, !tbaa !11
  %concat30 = call i64 @__vela_string_concat(i64 %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !302
  store i64 %concat30, ptr %out, align 8, !dbg !302, !tbaa !11
  br label %merge28, !dbg !302

else27:                                           ; preds = %else19
  %eq31 = icmp eq i64 %chr, 34, !dbg !302
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !302
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !302
  br i1 %cond33, label %then34, label %else35, !dbg !302

merge28:                                          ; preds = %merge36, %then26
  %ifval51 = phi i64 [ %concat30, %then26 ], [ %ifval, %merge36 ], !dbg !298
  br label %merge20, !dbg !298

then34:                                           ; preds = %else27
  %out37 = load i64, ptr %out, align 8, !dbg !303, !tbaa !11
  %concat38 = call i64 @__vela_string_concat(i64 %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !303
  %s39 = load i64, ptr %s, align 8, !dbg !303, !tbaa !11
  %i40 = load i64, ptr %i, align 8, !dbg !303, !tbaa !11
  %i41 = load i64, ptr %i, align 8, !dbg !303, !tbaa !11
  %add = add i64 %i41, 1, !dbg !303
  %call42 = call i64 @slice(i64 %s39, i64 %i40, i64 %add), !dbg !303
  %concat43 = call i64 @__vela_string_concat(i64 %concat38, i64 %call42), !dbg !303
  store i64 %concat43, ptr %out, align 8, !dbg !303, !tbaa !11
  br label %merge36, !dbg !303

else35:                                           ; preds = %else27
  %out44 = load i64, ptr %out, align 8, !dbg !298, !tbaa !11
  %s45 = load i64, ptr %s, align 8, !dbg !298, !tbaa !11
  %i46 = load i64, ptr %i, align 8, !dbg !298, !tbaa !11
  %i47 = load i64, ptr %i, align 8, !dbg !298, !tbaa !11
  %add48 = add i64 %i47, 1, !dbg !298
  %call49 = call i64 @slice(i64 %s45, i64 %i46, i64 %add48), !dbg !298
  %concat50 = call i64 @__vela_string_concat(i64 %out44, i64 %call49), !dbg !298
  store i64 %concat50, ptr %out, align 8, !dbg !298, !tbaa !11
  br label %merge36, !dbg !298

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ %concat43, %then34 ], [ %concat50, %else35 ], !dbg !298
  br label %merge28, !dbg !298
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @ns_format_claim_text(i64 %0) !dbg !304 {
entry:
  %claim = alloca i64, align 8, !dbg !296
  store i64 %0, ptr %claim, align 8, !dbg !296
  %claim1 = load i64, ptr %claim, align 8, !dbg !312, !tbaa !11
  %s.ptr = inttoptr i64 %claim1 to ptr, !dbg !312
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !312
  %method = load i64, ptr %field, align 8, !dbg !312
  %call = call i64 @ns_claim_method_name(i64 %method), !dbg !312
  %method_str = alloca i64, align 8, !dbg !312
  store i64 %call, ptr %method_str, align 8, !dbg !312
    #dbg_declare(ptr %method_str, !306, !DIExpression(), !313)
  %verified_str = alloca i64, align 8, !dbg !314
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !314, !tbaa !11
    #dbg_declare(ptr %verified_str, !307, !DIExpression(), !315)
  %claim2 = load i64, ptr %claim, align 8, !dbg !314, !tbaa !11
  %s.ptr3 = inttoptr i64 %claim2 to ptr, !dbg !314
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !314
  %verified = load i64, ptr %field4, align 8, !dbg !314
  %cond = trunc i64 %verified to i1, !dbg !314
  br i1 %cond, label %then, label %else, !dbg !314

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !316, !tbaa !11
  br label %merge, !dbg !316

else:                                             ; preds = %entry
  br label %merge, !dbg !316

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !316
  %claim5 = load i64, ptr %claim, align 8, !dbg !317, !tbaa !11
  %s.ptr6 = inttoptr i64 %claim5 to ptr, !dbg !317
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !317
  %namespace = load i64, ptr %field7, align 8, !dbg !317
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %namespace), !dbg !317
  %line1 = alloca i64, align 8, !dbg !317
  store i64 %concat, ptr %line1, align 8, !dbg !317
    #dbg_declare(ptr %line1, !308, !DIExpression(), !318)
  %concat8 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %call), !dbg !319
  %line2 = alloca i64, align 8, !dbg !319
  store i64 %concat8, ptr %line2, align 8, !dbg !319
    #dbg_declare(ptr %line2, !309, !DIExpression(), !320)
  %verified_str9 = load i64, ptr %verified_str, align 8, !dbg !321, !tbaa !11
  %concat10 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %verified_str9), !dbg !321
  %line3 = alloca i64, align 8, !dbg !321
  store i64 %concat10, ptr %line3, align 8, !dbg !321
    #dbg_declare(ptr %line3, !310, !DIExpression(), !322)
  %detail = alloca i64, align 8, !dbg !323
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %detail, align 8, !dbg !323, !tbaa !11
    #dbg_declare(ptr %detail, !311, !DIExpression(), !324)
  %claim11 = load i64, ptr %claim, align 8, !dbg !323, !tbaa !11
  %s.ptr12 = inttoptr i64 %claim11 to ptr, !dbg !323
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !323
  %method14 = load i64, ptr %field13, align 8, !dbg !323
  %eq = icmp eq i64 %method14, 0, !dbg !323
  %eq.i64 = zext i1 %eq to i64, !dbg !323
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !323
  br i1 %cond15, label %then16, label %else17, !dbg !323

then16:                                           ; preds = %merge
  %claim19 = load i64, ptr %claim, align 8, !dbg !325, !tbaa !11
  %s.ptr20 = inttoptr i64 %claim19 to ptr, !dbg !325
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !325
  %dns_txt = load i64, ptr %field21, align 8, !dbg !325
  %concat22 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %dns_txt), !dbg !325
  store i64 %concat22, ptr %detail, align 8, !dbg !325, !tbaa !11
  br label %merge18, !dbg !325

else17:                                           ; preds = %merge
  br label %merge18, !dbg !325

merge18:                                          ; preds = %else17, %then16
  %ifval23 = phi i64 [ %concat22, %then16 ], [ 0, %else17 ], !dbg !325
  %claim24 = load i64, ptr %claim, align 8, !dbg !325, !tbaa !11
  %s.ptr25 = inttoptr i64 %claim24 to ptr, !dbg !325
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !325
  %method27 = load i64, ptr %field26, align 8, !dbg !325
  %eq28 = icmp eq i64 %method27, 1, !dbg !325
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !325
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !325
  br i1 %cond30, label %then31, label %else32, !dbg !325

then31:                                           ; preds = %merge18
  %claim34 = load i64, ptr %claim, align 8, !dbg !326, !tbaa !11
  %s.ptr35 = inttoptr i64 %claim34 to ptr, !dbg !326
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 4, !dbg !326
  %scm_url = load i64, ptr %field36, align 8, !dbg !326
  %concat37 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %scm_url), !dbg !326
  store i64 %concat37, ptr %detail, align 8, !dbg !326, !tbaa !11
  br label %merge33, !dbg !326

else32:                                           ; preds = %merge18
  br label %merge33, !dbg !326

merge33:                                          ; preds = %else32, %then31
  %ifval38 = phi i64 [ %concat37, %then31 ], [ 0, %else32 ], !dbg !326
  %claim39 = load i64, ptr %claim, align 8, !dbg !326, !tbaa !11
  %s.ptr40 = inttoptr i64 %claim39 to ptr, !dbg !326
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !326
  %method42 = load i64, ptr %field41, align 8, !dbg !326
  %eq43 = icmp eq i64 %method42, 2, !dbg !326
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !326
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !326
  br i1 %cond45, label %then46, label %else47, !dbg !326

then46:                                           ; preds = %merge33
  %claim49 = load i64, ptr %claim, align 8, !dbg !327, !tbaa !11
  %s.ptr50 = inttoptr i64 %claim49 to ptr, !dbg !327
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 5, !dbg !327
  %org_name = load i64, ptr %field51, align 8, !dbg !327
  %concat52 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %org_name), !dbg !327
  store i64 %concat52, ptr %detail, align 8, !dbg !327, !tbaa !11
  br label %merge48, !dbg !327

else47:                                           ; preds = %merge33
  br label %merge48, !dbg !327

merge48:                                          ; preds = %else47, %then46
  %ifval53 = phi i64 [ %concat52, %then46 ], [ 0, %else47 ], !dbg !327
  %claim54 = load i64, ptr %claim, align 8, !dbg !327, !tbaa !11
  %s.ptr55 = inttoptr i64 %claim54 to ptr, !dbg !327
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 7, !dbg !327
  %message = load i64, ptr %field56, align 8, !dbg !327
  %call57 = call i64 @len(i64 %message), !dbg !327
  %gt = icmp sgt i64 %call57, 0, !dbg !327
  %gt.i64 = zext i1 %gt to i64, !dbg !327
  %cond58 = trunc i64 %gt.i64 to i1, !dbg !327
  br i1 %cond58, label %then59, label %else60, !dbg !327

then59:                                           ; preds = %merge48
  %istr = call i64 @__vela_i64_to_string(i64 %concat), !dbg !328
  %concat62 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !328
  %istr63 = call i64 @__vela_i64_to_string(i64 %concat8), !dbg !328
  %concat64 = call i64 @__vela_string_concat(i64 %concat62, i64 %istr63), !dbg !328
  %concat65 = call i64 @__vela_string_concat(i64 %concat64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !328
  %istr66 = call i64 @__vela_i64_to_string(i64 %concat10), !dbg !328
  %concat67 = call i64 @__vela_string_concat(i64 %concat65, i64 %istr66), !dbg !328
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !328
  %detail69 = load i64, ptr %detail, align 8, !dbg !328, !tbaa !11
  %concat70 = call i64 @__vela_string_concat(i64 %concat68, i64 %detail69), !dbg !328
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !328
  %claim72 = load i64, ptr %claim, align 8, !dbg !328, !tbaa !11
  %s.ptr73 = inttoptr i64 %claim72 to ptr, !dbg !328
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 7, !dbg !328
  %message75 = load i64, ptr %field74, align 8, !dbg !328
  %concat76 = call i64 @__vela_string_concat(i64 %concat71, i64 %message75), !dbg !328
  ret i64 %concat76, !dbg !328

else60:                                           ; preds = %merge48
  br label %merge61, !dbg !328

merge61:                                          ; preds = %else60
  %istr77 = call i64 @__vela_i64_to_string(i64 %concat), !dbg !329
  %concat78 = call i64 @__vela_string_concat(i64 %istr77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !329
  %istr79 = call i64 @__vela_i64_to_string(i64 %concat8), !dbg !329
  %concat80 = call i64 @__vela_string_concat(i64 %concat78, i64 %istr79), !dbg !329
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !329
  %istr82 = call i64 @__vela_i64_to_string(i64 %concat10), !dbg !329
  %concat83 = call i64 @__vela_string_concat(i64 %concat81, i64 %istr82), !dbg !329
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !329
  %detail85 = load i64, ptr %detail, align 8, !dbg !329, !tbaa !11
  %concat86 = call i64 @__vela_string_concat(i64 %concat84, i64 %detail85), !dbg !329
  ret i64 %concat86, !dbg !329
}

declare i64 @__vela_i64_to_string(i64)

define i64 @ns_format_claim_json(i64 %0) !dbg !330 {
entry:
  %claim = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %claim, align 8, !dbg !329
  %q = alloca i64, align 8, !dbg !341
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !341
    #dbg_declare(ptr %q, !332, !DIExpression(), !342)
  %claim1 = load i64, ptr %claim, align 8, !dbg !343, !tbaa !11
  %s.ptr = inttoptr i64 %claim1 to ptr, !dbg !343
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !343
  %namespace = load i64, ptr %field, align 8, !dbg !343
  %call = call i64 @ns_escape_json(i64 %namespace), !dbg !343
  %esc_ns = alloca i64, align 8, !dbg !343
  store i64 %call, ptr %esc_ns, align 8, !dbg !343
    #dbg_declare(ptr %esc_ns, !333, !DIExpression(), !344)
  %claim2 = load i64, ptr %claim, align 8, !dbg !345, !tbaa !11
  %s.ptr3 = inttoptr i64 %claim2 to ptr, !dbg !345
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !345
  %method = load i64, ptr %field4, align 8, !dbg !345
  %call5 = call i64 @ns_claim_method_name(i64 %method), !dbg !345
  %method_str = alloca i64, align 8, !dbg !345
  store i64 %call5, ptr %method_str, align 8, !dbg !345
    #dbg_declare(ptr %method_str, !334, !DIExpression(), !346)
  %verified_str = alloca i64, align 8, !dbg !347
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !347, !tbaa !11
    #dbg_declare(ptr %verified_str, !335, !DIExpression(), !348)
  %claim6 = load i64, ptr %claim, align 8, !dbg !347, !tbaa !11
  %s.ptr7 = inttoptr i64 %claim6 to ptr, !dbg !347
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !347
  %verified = load i64, ptr %field8, align 8, !dbg !347
  %cond = trunc i64 %verified to i1, !dbg !347
  br i1 %cond, label %then, label %else, !dbg !347

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !349, !tbaa !11
  br label %merge, !dbg !349

else:                                             ; preds = %entry
  br label %merge, !dbg !349

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !349
  %lb = alloca i64, align 8, !dbg !350
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !350
    #dbg_declare(ptr %lb, !336, !DIExpression(), !351)
  %rb = alloca i64, align 8, !dbg !352
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !352
    #dbg_declare(ptr %rb, !337, !DIExpression(), !353)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !354
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !354
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !354
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !354
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !354
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 %call), !dbg !354
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !354
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !354
  %line1 = alloca i64, align 8, !dbg !354
  store i64 %concat15, ptr %line1, align 8, !dbg !354
    #dbg_declare(ptr %line1, !338, !DIExpression(), !355)
  %concat16 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !356
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !356
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !356
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !356
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !356
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 %call5), !dbg !356
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !356
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !356
  %line2 = alloca i64, align 8, !dbg !356
  store i64 %concat23, ptr %line2, align 8, !dbg !356
    #dbg_declare(ptr %line2, !339, !DIExpression(), !357)
  %concat24 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !358
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !358
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !358
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !358
  %verified_str28 = load i64, ptr %verified_str, align 8, !dbg !358, !tbaa !11
  %concat29 = call i64 @__vela_string_concat(i64 %concat27, i64 %verified_str28), !dbg !358
  %line3 = alloca i64, align 8, !dbg !358
  store i64 %concat29, ptr %line3, align 8, !dbg !358
    #dbg_declare(ptr %line3, !340, !DIExpression(), !359)
  %istr = call i64 @__vela_i64_to_string(i64 %concat15), !dbg !360
  %istr30 = call i64 @__vela_i64_to_string(i64 %concat23), !dbg !360
  %concat31 = call i64 @__vela_string_concat(i64 %istr, i64 %istr30), !dbg !360
  %istr32 = call i64 @__vela_i64_to_string(i64 %concat29), !dbg !360
  %concat33 = call i64 @__vela_string_concat(i64 %concat31, i64 %istr32), !dbg !360
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !360
  ret i64 %concat34, !dbg !360
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/namespace.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 12, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 13, type: !7)
!9 = !DILocalVariable(name: "ok", scope: !2, file: !1, line: 15, type: !7)
!10 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 16, type: !7)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 10, column: 28, scope: !2)
!16 = !DILocation(line: 11, column: 40, scope: !2)
!17 = !DILocation(line: 12, column: 5, scope: !2)
!18 = !DILocation(line: 12, scope: !2)
!19 = !DILocation(line: 13, column: 5, scope: !2)
!20 = !DILocation(line: 13, scope: !2)
!21 = !DILocation(line: 14, column: 5, scope: !2)
!22 = !DILocation(line: 15, column: 9, scope: !2)
!23 = !DILocation(line: 15, scope: !2)
!24 = !DILocation(line: 16, column: 9, scope: !2)
!25 = !DILocation(line: 16, scope: !2)
!26 = !DILocation(line: 17, column: 9, scope: !2)
!27 = !DILocation(line: 27, column: 5, scope: !2)
!28 = !DILocation(line: 22, column: 15, scope: !2)
!29 = !DILocation(line: 19, column: 20, scope: !2)
!30 = !DILocation(line: 20, column: 19, scope: !2)
!31 = !DILocation(line: 24, column: 17, scope: !2)
!32 = !DILocation(line: 25, column: 11, scope: !2)
!33 = distinct !DISubprogram(name: "is_lower", linkageName: "is_lower", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 31, column: 32, scope: !33)
!35 = !DILocation(line: 32, column: 5, scope: !33)
!36 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 36, column: 31, scope: !36)
!38 = !DILocation(line: 37, column: 5, scope: !36)
!39 = distinct !DISubprogram(name: "ns_is_ns_char", linkageName: "ns_is_ns_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 41, column: 22, scope: !39)
!41 = !DILocation(line: 42, column: 22, scope: !39)
!42 = !DILocation(line: 43, column: 18, scope: !39)
!43 = !DILocation(line: 44, column: 18, scope: !39)
!44 = !DILocation(line: 45, column: 5, scope: !39)
!45 = distinct !DISubprogram(name: "ns_min", linkageName: "ns_min", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 49, column: 16, scope: !45)
!47 = !DILocation(line: 50, column: 5, scope: !45)
!48 = distinct !DISubprogram(name: "ns_min3", linkageName: "ns_min3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 54, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "ns_create", linkageName: "ns_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 104, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "ns_create_claim", linkageName: "ns_create_claim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 115, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "ns_new_typosquat_result", linkageName: "ns_new_typosquat_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "suspect", scope: !54, file: !1, line: 128, type: !7)
!57 = !DILocation(line: 128, column: 5, scope: !54)
!58 = !DILocation(line: 128, scope: !54)
!59 = !DILocation(line: 129, column: 28, scope: !54)
!60 = !DILocation(line: 130, column: 5, scope: !54)
!61 = distinct !DISubprogram(name: "ns_is_reserved", linkageName: "ns_is_reserved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 141, column: 38, scope: !61)
!63 = !DILocation(line: 142, column: 26, scope: !61)
!64 = !DILocation(line: 143, column: 37, scope: !61)
!65 = !DILocation(line: 144, column: 25, scope: !61)
!66 = !DILocation(line: 145, column: 5, scope: !61)
!67 = distinct !DISubprogram(name: "ns_validate_name", linkageName: "ns_validate_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72}
!69 = !DILocalVariable(name: "first_after", scope: !67, file: !1, line: 159, type: !7)
!70 = !DILocalVariable(name: "i", scope: !67, file: !1, line: 165, type: !7)
!71 = !DILocalVariable(name: "b", scope: !67, file: !1, line: 167, type: !7)
!72 = !DILocalVariable(name: "last", scope: !67, file: !1, line: 174, type: !7)
!73 = !DILocation(line: 152, column: 26, scope: !67)
!74 = !DILocation(line: 153, column: 26, scope: !67)
!75 = !DILocation(line: 155, column: 24, scope: !67)
!76 = !DILocation(line: 156, column: 25, scope: !67)
!77 = !DILocation(line: 159, column: 5, scope: !67)
!78 = !DILocation(line: 159, scope: !67)
!79 = !DILocation(line: 162, column: 13, scope: !67)
!80 = !DILocation(line: 165, column: 5, scope: !67)
!81 = !DILocation(line: 165, scope: !67)
!82 = !DILocation(line: 166, column: 5, scope: !67)
!83 = !DILocation(line: 167, column: 9, scope: !67)
!84 = !DILocation(line: 167, scope: !67)
!85 = !DILocation(line: 174, column: 5, scope: !67)
!86 = !DILocation(line: 174, scope: !67)
!87 = !DILocation(line: 169, column: 13, scope: !67)
!88 = !DILocation(line: 171, column: 11, scope: !67)
!89 = !DILocation(line: 175, column: 21, scope: !67)
!90 = !DILocation(line: 176, column: 5, scope: !67)
!91 = distinct !DISubprogram(name: "ns_is_valid_pkg_name", linkageName: "ns_is_valid_pkg_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 185, type: !7)
!94 = !DILocalVariable(name: "b", scope: !91, file: !1, line: 187, type: !7)
!95 = !DILocation(line: 181, column: 26, scope: !91)
!96 = !DILocation(line: 182, column: 26, scope: !91)
!97 = !DILocation(line: 184, column: 32, scope: !91)
!98 = !DILocation(line: 185, column: 5, scope: !91)
!99 = !DILocation(line: 185, scope: !91)
!100 = !DILocation(line: 186, column: 5, scope: !91)
!101 = !DILocation(line: 187, column: 9, scope: !91)
!102 = !DILocation(line: 187, scope: !91)
!103 = !DILocation(line: 189, column: 11, scope: !91)
!104 = !DILocation(line: 188, column: 35, scope: !91)
!105 = !DILocation(line: 192, column: 37, scope: !91)
!106 = !DILocation(line: 193, column: 5, scope: !91)
!107 = distinct !DISubprogram(name: "ns_parse_qualified", linkageName: "ns_parse_qualified", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111}
!109 = !DILocalVariable(name: "result", scope: !107, file: !1, line: 201, type: !7)
!110 = !DILocalVariable(name: "slash_pos", scope: !107, file: !1, line: 205, type: !7)
!111 = !DILocalVariable(name: "i", scope: !107, file: !1, line: 206, type: !7)
!112 = !DILocation(line: 201, column: 5, scope: !107)
!113 = !DILocation(line: 201, scope: !107)
!114 = !DILocation(line: 202, column: 31, scope: !107)
!115 = !DILocation(line: 203, column: 29, scope: !107)
!116 = !DILocation(line: 205, column: 5, scope: !107)
!117 = !DILocation(line: 205, scope: !107)
!118 = !DILocation(line: 206, column: 5, scope: !107)
!119 = !DILocation(line: 206, scope: !107)
!120 = !DILocation(line: 207, column: 5, scope: !107)
!121 = !DILocation(line: 212, column: 11, scope: !107)
!122 = !DILocation(line: 209, column: 23, scope: !107)
!123 = !DILocation(line: 210, column: 15, scope: !107)
!124 = !DILocation(line: 216, column: 21, scope: !107)
!125 = !DILocation(line: 217, column: 9, scope: !107)
!126 = !DILocation(line: 220, column: 17, scope: !107)
!127 = !DILocation(line: 221, column: 20, scope: !107)
!128 = !DILocation(line: 222, column: 5, scope: !107)
!129 = distinct !DISubprogram(name: "ns_edit_distance", linkageName: "ns_edit_distance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143}
!131 = !DILocalVariable(name: "a_len", scope: !129, file: !1, line: 228, type: !7)
!132 = !DILocalVariable(name: "b_len", scope: !129, file: !1, line: 229, type: !7)
!133 = !DILocalVariable(name: "prev", scope: !129, file: !1, line: 233, type: !7)
!134 = !DILocalVariable(name: "curr", scope: !129, file: !1, line: 234, type: !7)
!135 = !DILocalVariable(name: "idx", scope: !129, file: !1, line: 235, type: !7)
!136 = !DILocalVariable(name: "i", scope: !129, file: !1, line: 241, type: !7)
!137 = !DILocalVariable(name: "fill", scope: !129, file: !1, line: 245, type: !7)
!138 = !DILocalVariable(name: "j", scope: !129, file: !1, line: 250, type: !7)
!139 = !DILocalVariable(name: "cost", scope: !129, file: !1, line: 252, type: !7)
!140 = !DILocalVariable(name: "del", scope: !129, file: !1, line: 256, type: !7)
!141 = !DILocalVariable(name: "ins", scope: !129, file: !1, line: 257, type: !7)
!142 = !DILocalVariable(name: "sub", scope: !129, file: !1, line: 258, type: !7)
!143 = !DILocalVariable(name: "best", scope: !129, file: !1, line: 259, type: !7)
!144 = !DILocation(line: 228, column: 5, scope: !129)
!145 = !DILocation(line: 228, scope: !129)
!146 = !DILocation(line: 229, column: 5, scope: !129)
!147 = !DILocation(line: 229, scope: !129)
!148 = !DILocation(line: 230, column: 21, scope: !129)
!149 = !DILocation(line: 231, column: 21, scope: !129)
!150 = !DILocation(line: 233, column: 5, scope: !129)
!151 = !DILocation(line: 233, scope: !129)
!152 = !DILocation(line: 234, column: 5, scope: !129)
!153 = !DILocation(line: 234, scope: !129)
!154 = !DILocation(line: 235, column: 5, scope: !129)
!155 = !DILocation(line: 235, scope: !129)
!156 = !DILocation(line: 236, column: 5, scope: !129)
!157 = !DILocation(line: 239, column: 13, scope: !129)
!158 = !DILocation(line: 241, column: 5, scope: !129)
!159 = !DILocation(line: 241, scope: !129)
!160 = !DILocation(line: 242, column: 5, scope: !129)
!161 = !DILocation(line: 243, column: 14, scope: !129)
!162 = !DILocation(line: 245, column: 9, scope: !129)
!163 = !DILocation(line: 245, scope: !129)
!164 = !DILocation(line: 246, column: 9, scope: !129)
!165 = !DILocation(line: 267, column: 5, scope: !129)
!166 = !DILocation(line: 248, column: 18, scope: !129)
!167 = !DILocation(line: 250, column: 9, scope: !129)
!168 = !DILocation(line: 250, scope: !129)
!169 = !DILocation(line: 251, column: 9, scope: !129)
!170 = !DILocation(line: 252, column: 13, scope: !129)
!171 = !DILocation(line: 252, scope: !129)
!172 = !DILocation(line: 264, column: 14, scope: !129)
!173 = !DILocation(line: 265, column: 11, scope: !129)
!174 = !DILocation(line: 254, column: 22, scope: !129)
!175 = !DILocation(line: 256, column: 13, scope: !129)
!176 = !DILocation(line: 256, scope: !129)
!177 = !DILocation(line: 257, column: 13, scope: !129)
!178 = !DILocation(line: 257, scope: !129)
!179 = !DILocation(line: 258, column: 13, scope: !129)
!180 = !DILocation(line: 258, scope: !129)
!181 = !DILocation(line: 259, column: 13, scope: !129)
!182 = !DILocation(line: 259, scope: !129)
!183 = !DILocation(line: 260, column: 21, scope: !129)
!184 = !DILocation(line: 261, column: 15, scope: !129)
!185 = distinct !DISubprogram(name: "ns_check_typosquat", linkageName: "ns_check_typosquat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188, !189, !190, !191}
!187 = !DILocalVariable(name: "best_dist", scope: !185, file: !1, line: 273, type: !7)
!188 = !DILocalVariable(name: "best_match", scope: !185, file: !1, line: 274, type: !7)
!189 = !DILocalVariable(name: "i", scope: !185, file: !1, line: 275, type: !7)
!190 = !DILocalVariable(name: "k", scope: !185, file: !1, line: 277, type: !7)
!191 = !DILocalVariable(name: "d", scope: !185, file: !1, line: 279, type: !7)
!192 = !DILocation(line: 273, column: 5, scope: !185)
!193 = !DILocation(line: 273, scope: !185)
!194 = !DILocation(line: 274, column: 5, scope: !185)
!195 = !DILocation(line: 274, scope: !185)
!196 = !DILocation(line: 275, column: 5, scope: !185)
!197 = !DILocation(line: 275, scope: !185)
!198 = !DILocation(line: 276, column: 5, scope: !185)
!199 = !DILocation(line: 277, column: 9, scope: !185)
!200 = !DILocation(line: 277, scope: !185)
!201 = !DILocation(line: 285, column: 11, scope: !185)
!202 = !DILocation(line: 279, column: 13, scope: !185)
!203 = !DILocation(line: 279, scope: !185)
!204 = !DILocation(line: 282, column: 28, scope: !185)
!205 = !DILocation(line: 281, column: 27, scope: !185)
!206 = !DILocation(line: 288, column: 9, scope: !185)
!207 = !DILocation(line: 290, column: 5, scope: !185)
!208 = distinct !DISubprogram(name: "ns_suggest_similar", linkageName: "ns_suggest_similar", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !209)
!209 = !{!210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221}
!210 = !DILocalVariable(name: "results", scope: !208, file: !1, line: 295, type: !7)
!211 = !DILocalVariable(name: "dists", scope: !208, file: !1, line: 297, type: !7)
!212 = !DILocalVariable(name: "names", scope: !208, file: !1, line: 298, type: !7)
!213 = !DILocalVariable(name: "i", scope: !208, file: !1, line: 299, type: !7)
!214 = !DILocalVariable(name: "k", scope: !208, file: !1, line: 301, type: !7)
!215 = !DILocalVariable(name: "d", scope: !208, file: !1, line: 303, type: !7)
!216 = !DILocalVariable(name: "count", scope: !208, file: !1, line: 312, type: !7)
!217 = !DILocalVariable(name: "used", scope: !208, file: !1, line: 313, type: !7)
!218 = !DILocalVariable(name: "u", scope: !208, file: !1, line: 314, type: !7)
!219 = !DILocalVariable(name: "best_idx", scope: !208, file: !1, line: 320, type: !7)
!220 = !DILocalVariable(name: "best_d", scope: !208, file: !1, line: 321, type: !7)
!221 = !DILocalVariable(name: "si", scope: !208, file: !1, line: 322, type: !7)
!222 = !DILocation(line: 295, column: 5, scope: !208)
!223 = !DILocation(line: 295, scope: !208)
!224 = !DILocation(line: 297, column: 5, scope: !208)
!225 = !DILocation(line: 297, scope: !208)
!226 = !DILocation(line: 298, column: 5, scope: !208)
!227 = !DILocation(line: 298, scope: !208)
!228 = !DILocation(line: 299, column: 5, scope: !208)
!229 = !DILocation(line: 299, scope: !208)
!230 = !DILocation(line: 300, column: 5, scope: !208)
!231 = !DILocation(line: 301, column: 9, scope: !208)
!232 = !DILocation(line: 301, scope: !208)
!233 = !DILocation(line: 312, column: 5, scope: !208)
!234 = !DILocation(line: 312, scope: !208)
!235 = !DILocation(line: 313, column: 5, scope: !208)
!236 = !DILocation(line: 313, scope: !208)
!237 = !DILocation(line: 314, column: 5, scope: !208)
!238 = !DILocation(line: 314, scope: !208)
!239 = !DILocation(line: 315, column: 5, scope: !208)
!240 = !DILocation(line: 303, column: 13, scope: !208)
!241 = !DILocation(line: 303, scope: !208)
!242 = !DILocation(line: 309, column: 11, scope: !208)
!243 = !DILocation(line: 317, column: 11, scope: !208)
!244 = !DILocation(line: 319, column: 5, scope: !208)
!245 = !DILocation(line: 320, column: 9, scope: !208)
!246 = !DILocation(line: 320, scope: !208)
!247 = !DILocation(line: 321, column: 9, scope: !208)
!248 = !DILocation(line: 321, scope: !208)
!249 = !DILocation(line: 322, column: 9, scope: !208)
!250 = !DILocation(line: 322, scope: !208)
!251 = !DILocation(line: 323, column: 9, scope: !208)
!252 = !DILocation(line: 340, column: 5, scope: !208)
!253 = !DILocation(line: 330, column: 16, scope: !208)
!254 = !DILocation(line: 327, column: 30, scope: !208)
!255 = !DILocation(line: 326, column: 28, scope: !208)
!256 = !DILocation(line: 333, column: 19, scope: !208)
!257 = !DILocation(line: 336, column: 28, scope: !208)
!258 = !DILocation(line: 337, column: 19, scope: !208)
!259 = distinct !DISubprogram(name: "ns_verify_status_name", linkageName: "ns_verify_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!260 = !DILocation(line: 346, column: 41, scope: !259)
!261 = !DILocation(line: 347, column: 38, scope: !259)
!262 = !DILocation(line: 348, column: 43, scope: !259)
!263 = !DILocation(line: 349, column: 43, scope: !259)
!264 = !DILocation(line: 350, column: 43, scope: !259)
!265 = !DILocation(line: 351, column: 37, scope: !259)
!266 = !DILocation(line: 352, column: 5, scope: !259)
!267 = distinct !DISubprogram(name: "ns_claim_method_name", linkageName: "ns_claim_method_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!268 = !DILocation(line: 356, column: 33, scope: !267)
!269 = !DILocation(line: 357, column: 33, scope: !267)
!270 = !DILocation(line: 358, column: 33, scope: !267)
!271 = !DILocation(line: 359, column: 5, scope: !267)
!272 = distinct !DISubprogram(name: "ns_validate_claim", linkageName: "ns_validate_claim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !273)
!273 = !{!274}
!274 = !DILocalVariable(name: "ns_err", scope: !272, file: !1, line: 367, type: !7)
!275 = !DILocation(line: 366, column: 37, scope: !272)
!276 = !DILocation(line: 367, column: 5, scope: !272)
!277 = !DILocation(line: 367, scope: !272)
!278 = !DILocation(line: 368, column: 27, scope: !272)
!279 = !DILocation(line: 369, column: 42, scope: !272)
!280 = !DILocation(line: 371, column: 39, scope: !272)
!281 = !DILocation(line: 374, column: 39, scope: !272)
!282 = !DILocation(line: 377, column: 40, scope: !272)
!283 = !DILocation(line: 379, column: 5, scope: !272)
!284 = distinct !DISubprogram(name: "ns_escape_json", linkageName: "ns_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !285)
!285 = !{!286, !287, !288}
!286 = !DILocalVariable(name: "out", scope: !284, file: !1, line: 385, type: !7)
!287 = !DILocalVariable(name: "i", scope: !284, file: !1, line: 386, type: !7)
!288 = !DILocalVariable(name: "b", scope: !284, file: !1, line: 388, type: !7)
!289 = !DILocation(line: 385, column: 5, scope: !284)
!290 = !DILocation(line: 385, scope: !284)
!291 = !DILocation(line: 386, column: 5, scope: !284)
!292 = !DILocation(line: 386, scope: !284)
!293 = !DILocation(line: 387, column: 5, scope: !284)
!294 = !DILocation(line: 388, column: 9, scope: !284)
!295 = !DILocation(line: 388, scope: !284)
!296 = !DILocation(line: 397, column: 5, scope: !284)
!297 = !DILocation(line: 389, column: 26, scope: !284)
!298 = !DILocation(line: 394, column: 20, scope: !284)
!299 = !DILocation(line: 395, column: 11, scope: !284)
!300 = !DILocation(line: 390, column: 31, scope: !284)
!301 = !DILocation(line: 391, column: 31, scope: !284)
!302 = !DILocation(line: 392, column: 30, scope: !284)
!303 = !DILocation(line: 393, column: 31, scope: !284)
!304 = distinct !DISubprogram(name: "ns_format_claim_text", linkageName: "ns_format_claim_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306, !307, !308, !309, !310, !311}
!306 = !DILocalVariable(name: "method_str", scope: !304, file: !1, line: 401, type: !7)
!307 = !DILocalVariable(name: "verified_str", scope: !304, file: !1, line: 402, type: !7)
!308 = !DILocalVariable(name: "line1", scope: !304, file: !1, line: 404, type: !7)
!309 = !DILocalVariable(name: "line2", scope: !304, file: !1, line: 405, type: !7)
!310 = !DILocalVariable(name: "line3", scope: !304, file: !1, line: 406, type: !7)
!311 = !DILocalVariable(name: "detail", scope: !304, file: !1, line: 407, type: !7)
!312 = !DILocation(line: 401, column: 5, scope: !304)
!313 = !DILocation(line: 401, scope: !304)
!314 = !DILocation(line: 402, column: 5, scope: !304)
!315 = !DILocation(line: 402, scope: !304)
!316 = !DILocation(line: 403, column: 38, scope: !304)
!317 = !DILocation(line: 404, column: 5, scope: !304)
!318 = !DILocation(line: 404, scope: !304)
!319 = !DILocation(line: 405, column: 5, scope: !304)
!320 = !DILocation(line: 405, scope: !304)
!321 = !DILocation(line: 406, column: 5, scope: !304)
!322 = !DILocation(line: 406, scope: !304)
!323 = !DILocation(line: 407, column: 5, scope: !304)
!324 = !DILocation(line: 407, scope: !304)
!325 = !DILocation(line: 409, column: 16, scope: !304)
!326 = !DILocation(line: 412, column: 16, scope: !304)
!327 = !DILocation(line: 415, column: 16, scope: !304)
!328 = !DILocation(line: 418, column: 9, scope: !304)
!329 = !DILocation(line: 420, column: 5, scope: !304)
!330 = distinct !DISubprogram(name: "ns_format_claim_json", linkageName: "ns_format_claim_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !331)
!331 = !{!332, !333, !334, !335, !336, !337, !338, !339, !340}
!332 = !DILocalVariable(name: "q", scope: !330, file: !1, line: 424, type: !7)
!333 = !DILocalVariable(name: "esc_ns", scope: !330, file: !1, line: 427, type: !7)
!334 = !DILocalVariable(name: "method_str", scope: !330, file: !1, line: 428, type: !7)
!335 = !DILocalVariable(name: "verified_str", scope: !330, file: !1, line: 429, type: !7)
!336 = !DILocalVariable(name: "lb", scope: !330, file: !1, line: 431, type: !7)
!337 = !DILocalVariable(name: "rb", scope: !330, file: !1, line: 434, type: !7)
!338 = !DILocalVariable(name: "line1", scope: !330, file: !1, line: 437, type: !7)
!339 = !DILocalVariable(name: "line2", scope: !330, file: !1, line: 438, type: !7)
!340 = !DILocalVariable(name: "line3", scope: !330, file: !1, line: 439, type: !7)
!341 = !DILocation(line: 424, column: 5, scope: !330)
!342 = !DILocation(line: 424, scope: !330)
!343 = !DILocation(line: 427, column: 5, scope: !330)
!344 = !DILocation(line: 427, scope: !330)
!345 = !DILocation(line: 428, column: 5, scope: !330)
!346 = !DILocation(line: 428, scope: !330)
!347 = !DILocation(line: 429, column: 5, scope: !330)
!348 = !DILocation(line: 429, scope: !330)
!349 = !DILocation(line: 430, column: 38, scope: !330)
!350 = !DILocation(line: 431, column: 5, scope: !330)
!351 = !DILocation(line: 431, scope: !330)
!352 = !DILocation(line: 434, column: 5, scope: !330)
!353 = !DILocation(line: 434, scope: !330)
!354 = !DILocation(line: 437, column: 5, scope: !330)
!355 = !DILocation(line: 437, scope: !330)
!356 = !DILocation(line: 438, column: 5, scope: !330)
!357 = !DILocation(line: 438, scope: !330)
!358 = !DILocation(line: 439, column: 5, scope: !330)
!359 = !DILocation(line: 439, scope: !330)
!360 = !DILocation(line: 440, column: 5, scope: !330)
