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
@.vstr.46 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.47 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"no\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"yes\00" }>
@.vstr.50 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Namespace Claim: \00" }>
@.vstr.51 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"  Method: \00" }>
@.vstr.52 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"  Verified: \00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"  DNS TXT: \00" }>
@.vstr.55 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"  SCM URL: \00" }>
@.vstr.56 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  Org: \00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.60 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  Message: \00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.67 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A{\0A\00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A}\0A\00" }>
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"namespace\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.77 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"verified\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>

declare void @println(ptr)

define internal i1 @str_has(ptr %0, ptr %1) !dbg !2 {
entry:
  %haystack = alloca ptr, align 8
  store ptr %0, ptr %haystack, align 8
  %needle = alloca ptr, align 8
  store ptr %1, ptr %needle, align 8
  %needle1 = load ptr, ptr %needle, align 8
  %v.i64 = ptrtoint ptr %needle1 to i64
  %call = call i64 @len(i64 %v.i64)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 true, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !11
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !11
  %call4 = call i64 @len(i64 %v.i643), !dbg !11
  %needle5 = load ptr, ptr %needle, align 8, !dbg !11
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !11
  %call7 = call i64 @len(i64 %v.i646), !dbg !11
  %lt = icmp slt i64 %call4, %call7, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond8, label %then9, label %else10, !dbg !11

then9:                                            ; preds = %merge
  ret i1 false, !dbg !12

else10:                                           ; preds = %merge
  br label %merge11, !dbg !12

merge11:                                          ; preds = %else10
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !6, !DIExpression(), !14)
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !15
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !15
  %call14 = call i64 @len(i64 %v.i6413), !dbg !15
  %needle15 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !15
  %call17 = call i64 @len(i64 %v.i6416), !dbg !15
  %sub = sub i64 %call14, %call17, !dbg !15
  %add = add i64 %sub, 1, !dbg !15
  %limit = alloca i64, align 8, !dbg !15
  store i64 %add, ptr %limit, align 8, !dbg !15
    #dbg_declare(ptr %limit, !8, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge54, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !17
  %lt19 = icmp slt i64 %i18, %add, !dbg !17
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !17
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !17
  br i1 %cond21, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !18
  store i64 1, ptr %ok, align 8, !dbg !18
    #dbg_declare(ptr %ok, !9, !DIExpression(), !19)
  %j = alloca i64, align 8, !dbg !20
  store i64 0, ptr %j, align 8, !dbg !20
    #dbg_declare(ptr %j, !10, !DIExpression(), !21)
  br label %while.cond22, !dbg !22

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !23

while.cond22:                                     ; preds = %merge44, %while.body
  %j25 = load i64, ptr %j, align 8, !dbg !22
  %needle26 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !22
  %call28 = call i64 @len(i64 %v.i6427), !dbg !22
  %lt29 = icmp slt i64 %j25, %call28, !dbg !22
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !22
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !22
  br i1 %cond31, label %while.body23, label %while.end24, !dbg !22

while.body23:                                     ; preds = %while.cond22
  %haystack32 = load ptr, ptr %haystack, align 8, !dbg !22
  %v.i6433 = ptrtoint ptr %haystack32 to i64, !dbg !22
  %i34 = load i64, ptr %i, align 8, !dbg !22
  %j35 = load i64, ptr %j, align 8, !dbg !22
  %add36 = add i64 %i34, %j35, !dbg !22
  %chr = call i64 @byte_at(i64 %v.i6433, i64 %add36), !dbg !22
  %needle37 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6438 = ptrtoint ptr %needle37 to i64, !dbg !22
  %j39 = load i64, ptr %j, align 8, !dbg !22
  %chr40 = call i64 @byte_at(i64 %v.i6438, i64 %j39), !dbg !22
  %ne = icmp ne i64 %chr, %chr40, !dbg !22
  %ne.i64 = zext i1 %ne to i64, !dbg !22
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond41, label %then42, label %else43, !dbg !22

while.end24:                                      ; preds = %while.cond22
  %ok50 = load i64, ptr %ok, align 8, !dbg !24
  %cond51 = trunc i64 %ok50 to i1, !dbg !24
  br i1 %cond51, label %then52, label %else53, !dbg !24

then42:                                           ; preds = %while.body23
  store i64 0, ptr %ok, align 8, !dbg !25
  %needle45 = load ptr, ptr %needle, align 8, !dbg !26
  %v.i6446 = ptrtoint ptr %needle45 to i64, !dbg !26
  %call47 = call i64 @len(i64 %v.i6446), !dbg !26
  store i64 %call47, ptr %j, align 8, !dbg !26
  br label %merge44, !dbg !26

else43:                                           ; preds = %while.body23
  br label %merge44, !dbg !26

merge44:                                          ; preds = %else43, %then42
  %ifval = phi i64 [ %call47, %then42 ], [ 0, %else43 ], !dbg !26
  %j48 = load i64, ptr %j, align 8, !dbg !24
  %add49 = add i64 %j48, 1, !dbg !24
  store i64 %add49, ptr %j, align 8, !dbg !24
  br label %while.cond22, !dbg !24

then52:                                           ; preds = %while.end24
  ret i1 true, !dbg !27

else53:                                           ; preds = %while.end24
  br label %merge54, !dbg !27

merge54:                                          ; preds = %else53
  %i55 = load i64, ptr %i, align 8, !dbg !28
  %add56 = add i64 %i55, 1, !dbg !28
  store i64 %add56, ptr %i, align 8, !dbg !28
  br label %while.cond, !dbg !28
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @is_lower(i64 %0) !dbg !29 {
entry:
  %b = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %b, align 8, !dbg !23
  %b1 = load i64, ptr %b, align 8, !dbg !23
  %ge = icmp sge i64 %b1, 97, !dbg !23
  %ge.i64 = zext i1 %ge to i64, !dbg !23
  %cond = trunc i64 %ge.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !23
  %le = icmp sle i64 %b2, 122, !dbg !23
  %le.i64 = zext i1 %le to i64, !dbg !23
  %cond3 = trunc i64 %le.i64 to i1, !dbg !23
  br i1 %cond3, label %then4, label %else5, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !30
  ret i1 false, !dbg !31

then4:                                            ; preds = %then
  ret i1 true, !dbg !30

else5:                                            ; preds = %then
  br label %merge6, !dbg !30

merge6:                                           ; preds = %else5
  br label %merge, !dbg !30
}

define internal i1 @is_digit(i64 %0) !dbg !32 {
entry:
  %b = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %b, align 8, !dbg !31
  %b1 = load i64, ptr %b, align 8, !dbg !31
  %ge = icmp sge i64 %b1, 48, !dbg !31
  %ge.i64 = zext i1 %ge to i64, !dbg !31
  %cond = trunc i64 %ge.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !31
  %le = icmp sle i64 %b2, 57, !dbg !31
  %le.i64 = zext i1 %le to i64, !dbg !31
  %cond3 = trunc i64 %le.i64 to i1, !dbg !31
  br i1 %cond3, label %then4, label %else5, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !33
  ret i1 false, !dbg !34

then4:                                            ; preds = %then
  ret i1 true, !dbg !33

else5:                                            ; preds = %then
  br label %merge6, !dbg !33

merge6:                                           ; preds = %else5
  br label %merge, !dbg !33
}

define internal i1 @ns_is_ns_char(i64 %0) !dbg !35 {
entry:
  %b = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %b, align 8, !dbg !34
  %b1 = load i64, ptr %b, align 8, !dbg !34
  %call = call i1 @is_lower(i64 %b1), !dbg !34
  %p.nat = zext i1 %call to i64, !dbg !34
  %cond = trunc i64 %p.nat to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i1 true, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !36
  %call3 = call i1 @is_digit(i64 %b2), !dbg !36
  %p.nat4 = zext i1 %call3 to i64, !dbg !36
  %cond5 = trunc i64 %p.nat4 to i1, !dbg !36
  br i1 %cond5, label %then6, label %else7, !dbg !36

then6:                                            ; preds = %merge
  ret i1 true, !dbg !37

else7:                                            ; preds = %merge
  br label %merge8, !dbg !37

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !37
  %eq = icmp eq i64 %b9, 45, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond10, label %then11, label %else12, !dbg !37

then11:                                           ; preds = %merge8
  ret i1 true, !dbg !38

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !38

merge13:                                          ; preds = %else12
  %b14 = load i64, ptr %b, align 8, !dbg !38
  %eq15 = icmp eq i64 %b14, 95, !dbg !38
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !38
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !38
  br i1 %cond17, label %then18, label %else19, !dbg !38

then18:                                           ; preds = %merge13
  ret i1 true, !dbg !39

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !39

merge20:                                          ; preds = %else19
  ret i1 false, !dbg !40
}

define internal i64 @ns_min(i64 %0, i64 %1) !dbg !41 {
entry:
  %a = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %a, align 8, !dbg !40
  %b = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %b, align 8, !dbg !40
  %a1 = load i64, ptr %a, align 8, !dbg !40
  %b2 = load i64, ptr %b, align 8, !dbg !40
  %lt = icmp slt i64 %a1, %b2, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !42
  ret i64 %a3, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !43
  ret i64 %b4, !dbg !43
}

define internal i64 @ns_min3(i64 %0, i64 %1, i64 %2) !dbg !44 {
entry:
  %a = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %a, align 8, !dbg !43
  %b = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %b, align 8, !dbg !43
  %c = alloca i64, align 8, !dbg !43
  store i64 %2, ptr %c, align 8, !dbg !43
  %a1 = load i64, ptr %a, align 8, !dbg !45
  %b2 = load i64, ptr %b, align 8, !dbg !45
  %call = call i64 @ns_min(i64 %a1, i64 %b2), !dbg !45
  %c3 = load i64, ptr %c, align 8, !dbg !45
  %call4 = call i64 @ns_min(i64 %call, i64 %c3), !dbg !45
  ret i64 %call4, !dbg !45
}

define i64 @Namespace.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !45
  %name = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %name, !dbg !45
}

define i64 @Namespace.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @Namespace.__field_get_package(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !45
  %package = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %package, !dbg !45
}

define i64 @Namespace.__field_set_package(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @Namespace.__field_get_owner(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !45
  %owner = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %owner, !dbg !45
}

define i64 @Namespace.__field_set_owner(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @Namespace.__field_get_status(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !45
  %status = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %status, !dbg !45
}

define i64 @Namespace.__field_set_status(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @Namespace.__field_get_domain(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !45
  %domain = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %domain, !dbg !45
}

define i64 @Namespace.__field_set_domain(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @Namespace.__field_get_frozen(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !45
  %frozen = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %frozen, !dbg !45
}

define i64 @Namespace.__field_set_frozen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_namespace(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !45
  %namespace = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %namespace, !dbg !45
}

define i64 @NamespaceClaim.__field_set_namespace(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_claimant(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !45
  %claimant = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %claimant, !dbg !45
}

define i64 @NamespaceClaim.__field_set_claimant(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_method(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !45
  %method = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %method, !dbg !45
}

define i64 @NamespaceClaim.__field_set_method(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_dns_txt(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !45
  %dns_txt = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %dns_txt, !dbg !45
}

define i64 @NamespaceClaim.__field_set_dns_txt(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_scm_url(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !45
  %scm_url = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %scm_url, !dbg !45
}

define i64 @NamespaceClaim.__field_set_scm_url(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_org_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !45
  %org_name = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %org_name, !dbg !45
}

define i64 @NamespaceClaim.__field_set_org_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_verified(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !45
  %verified = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %verified, !dbg !45
}

define i64 @NamespaceClaim.__field_set_verified(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @NamespaceClaim.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !45
  %message = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %message, !dbg !45
}

define i64 @NamespaceClaim.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @TyposquatResult.__field_get_candidate(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !45
  %candidate = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %candidate, !dbg !45
}

define i64 @TyposquatResult.__field_set_candidate(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @TyposquatResult.__field_get_similar_to(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !45
  %similar_to = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %similar_to, !dbg !45
}

define i64 @TyposquatResult.__field_set_similar_to(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @TyposquatResult.__field_get_distance(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !45
  %distance = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %distance, !dbg !45
}

define i64 @TyposquatResult.__field_set_distance(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @TyposquatResult.__field_get_is_suspect(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !45
  %is_suspect = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %is_suspect, !dbg !45
}

define i64 @TyposquatResult.__field_set_is_suspect(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define ptr @ns_create(ptr %0) !dbg !46 {
entry:
  %name = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %name, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %name1 = load ptr, ptr %name, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %v.i64, ptr %field, align 8, !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 0, ptr %field4, align 8, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 0, ptr %field6, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

declare noalias ptr @malloc(i32)

define ptr @ns_create_claim(ptr %0, i64 %1) !dbg !48 {
entry:
  %namespace = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %namespace, align 8, !dbg !47
  %method = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %method, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %namespace1 = load ptr, ptr %namespace, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %namespace1 to i64, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %v.i64, ptr %field, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !49
  %method3 = load i64, ptr %method, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 %method3, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !49
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !49
  store i64 0, ptr %field8, align 8, !dbg !49
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49
}

define internal ptr @ns_new_typosquat_result(ptr %0, ptr %1, i64 %2) !dbg !50 {
entry:
  %candidate = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %candidate, align 8, !dbg !49
  %similar = alloca ptr, align 8, !dbg !49
  store ptr %1, ptr %similar, align 8, !dbg !49
  %dist = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %dist, align 8, !dbg !49
  %suspect = alloca i64, align 8, !dbg !53
  store i64 0, ptr %suspect, align 8, !dbg !53
    #dbg_declare(ptr %suspect, !52, !DIExpression(), !54)
  %dist1 = load i64, ptr %dist, align 8, !dbg !53
  %le = icmp sle i64 %dist1, 2, !dbg !53
  %le.i64 = zext i1 %le to i64, !dbg !53
  %cond = trunc i64 %le.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  store i64 1, ptr %suspect, align 8, !dbg !55
  br label %merge, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !55
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %candidate2 = load ptr, ptr %candidate, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %candidate2 to i64, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %v.i64, ptr %field, align 8, !dbg !56
  %similar3 = load ptr, ptr %similar, align 8, !dbg !56
  %v.i644 = ptrtoint ptr %similar3 to i64, !dbg !56
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %v.i644, ptr %field5, align 8, !dbg !56
  %dist6 = load i64, ptr %dist, align 8, !dbg !56
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 %dist6, ptr %field7, align 8, !dbg !56
  %suspect8 = load i64, ptr %suspect, align 8, !dbg !56
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 %suspect8, ptr %field9, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !56
  ret ptr %ret.ptr, !dbg !56
}

define i1 @ns_is_reserved(ptr %0) !dbg !57 {
entry:
  %name = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %name, align 8, !dbg !56
  %name1 = load ptr, ptr %name, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !56
  %call = call i64 @starts_with(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !56
  %cond = trunc i64 %call to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i1 true, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !58
  %streq = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !58
  %cond4 = trunc i64 %streq to i1, !dbg !58
  br i1 %cond4, label %then5, label %else6, !dbg !58

then5:                                            ; preds = %merge
  ret i1 true, !dbg !59

else6:                                            ; preds = %merge
  br label %merge7, !dbg !59

merge7:                                           ; preds = %else6
  %name8 = load ptr, ptr %name, align 8, !dbg !59
  %v.i649 = ptrtoint ptr %name8 to i64, !dbg !59
  %call10 = call i64 @starts_with(i64 %v.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !59
  %cond11 = trunc i64 %call10 to i1, !dbg !59
  br i1 %cond11, label %then12, label %else13, !dbg !59

then12:                                           ; preds = %merge7
  ret i1 true, !dbg !60

else13:                                           ; preds = %merge7
  br label %merge14, !dbg !60

merge14:                                          ; preds = %else13
  %name15 = load ptr, ptr %name, align 8, !dbg !60
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !60
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !60
  %cond18 = trunc i64 %streq17 to i1, !dbg !60
  br i1 %cond18, label %then19, label %else20, !dbg !60

then19:                                           ; preds = %merge14
  ret i1 true, !dbg !61

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !61

merge21:                                          ; preds = %else20
  ret i1 false, !dbg !62
}

declare i64 @starts_with(i64, i64)

declare i64 @str_eq(ptr, ptr)

define ptr @ns_validate_name(ptr %0) !dbg !63 {
entry:
  %name = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %name, align 8, !dbg !62
  %name1 = load ptr, ptr %name, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !62
  %call = call i64 @len(i64 %v.i64), !dbg !62
  %eq = icmp eq i64 %call, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !69
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !69
  %call4 = call i64 @len(i64 %v.i643), !dbg !69
  %gt = icmp sgt i64 %call4, 64, !dbg !69
  %gt.i64 = zext i1 %gt to i64, !dbg !69
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !69
  br i1 %cond5, label %then6, label %else7, !dbg !69

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !70

else7:                                            ; preds = %merge
  br label %merge8, !dbg !70

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !70
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !70
  %chr = call i64 @byte_at(i64 %v.i6410, i64 0), !dbg !70
  %ne = icmp ne i64 %chr, 64, !dbg !70
  %ne.i64 = zext i1 %ne to i64, !dbg !70
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !70
  br i1 %cond11, label %then12, label %else13, !dbg !70

then12:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !71

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !71

merge14:                                          ; preds = %else13
  %name15 = load ptr, ptr %name, align 8, !dbg !71
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !71
  %call17 = call i64 @len(i64 %v.i6416), !dbg !71
  %lt = icmp slt i64 %call17, 2, !dbg !71
  %lt.i64 = zext i1 %lt to i64, !dbg !71
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !71
  br i1 %cond18, label %then19, label %else20, !dbg !71

then19:                                           ; preds = %merge14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !72

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !72

merge21:                                          ; preds = %else20
  %name22 = load ptr, ptr %name, align 8, !dbg !73
  %v.i6423 = ptrtoint ptr %name22 to i64, !dbg !73
  %chr24 = call i64 @byte_at(i64 %v.i6423, i64 1), !dbg !73
  %first_after = alloca i64, align 8, !dbg !73
  store i64 %chr24, ptr %first_after, align 8, !dbg !73
    #dbg_declare(ptr %first_after, !65, !DIExpression(), !74)
  %call25 = call i1 @is_lower(i64 %chr24), !dbg !73
  %p.nat = zext i1 %call25 to i64, !dbg !73
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !73
  %not = zext i1 %not.cmp to i64, !dbg !73
  %cond26 = trunc i64 %not to i1, !dbg !73
  br i1 %cond26, label %then27, label %else28, !dbg !73

then27:                                           ; preds = %merge21
  %call30 = call i1 @is_digit(i64 %chr24), !dbg !73
  %p.nat31 = zext i1 %call30 to i64, !dbg !73
  %not.cmp32 = icmp eq i64 %p.nat31, 0, !dbg !73
  %not33 = zext i1 %not.cmp32 to i64, !dbg !73
  %cond34 = trunc i64 %not33 to i1, !dbg !73
  br i1 %cond34, label %then35, label %else36, !dbg !73

else28:                                           ; preds = %merge21
  br label %merge29, !dbg !75

merge29:                                          ; preds = %else28, %merge37
  %ifval = phi i64 [ 0, %merge37 ], [ 0, %else28 ], !dbg !75
  %i = alloca i64, align 8, !dbg !76
  store i64 1, ptr %i, align 8, !dbg !76
    #dbg_declare(ptr %i, !66, !DIExpression(), !77)
  br label %while.cond, !dbg !78

then35:                                           ; preds = %then27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !75

else36:                                           ; preds = %then27
  br label %merge37, !dbg !75

merge37:                                          ; preds = %else36
  br label %merge29, !dbg !75

while.cond:                                       ; preds = %merge56, %merge29
  %i38 = load i64, ptr %i, align 8, !dbg !78
  %name39 = load ptr, ptr %name, align 8, !dbg !78
  %v.i6440 = ptrtoint ptr %name39 to i64, !dbg !78
  %call41 = call i64 @len(i64 %v.i6440), !dbg !78
  %lt42 = icmp slt i64 %i38, %call41, !dbg !78
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !78
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !78
  br i1 %cond44, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %name45 = load ptr, ptr %name, align 8, !dbg !79
  %v.i6446 = ptrtoint ptr %name45 to i64, !dbg !79
  %i47 = load i64, ptr %i, align 8, !dbg !79
  %chr48 = call i64 @byte_at(i64 %v.i6446, i64 %i47), !dbg !79
  %b = alloca i64, align 8, !dbg !79
  store i64 %chr48, ptr %b, align 8, !dbg !79
    #dbg_declare(ptr %b, !67, !DIExpression(), !80)
  %call49 = call i1 @ns_is_ns_char(i64 %chr48), !dbg !79
  %p.nat50 = zext i1 %call49 to i64, !dbg !79
  %not.cmp51 = icmp eq i64 %p.nat50, 0, !dbg !79
  %not52 = zext i1 %not.cmp51 to i64, !dbg !79
  %cond53 = trunc i64 %not52 to i1, !dbg !79
  br i1 %cond53, label %then54, label %else55, !dbg !79

while.end:                                        ; preds = %while.cond
  %name58 = load ptr, ptr %name, align 8, !dbg !81
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !81
  %name60 = load ptr, ptr %name, align 8, !dbg !81
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !81
  %call62 = call i64 @len(i64 %v.i6461), !dbg !81
  %sub = sub i64 %call62, 1, !dbg !81
  %chr63 = call i64 @byte_at(i64 %v.i6459, i64 %sub), !dbg !81
  %last = alloca i64, align 8, !dbg !81
  store i64 %chr63, ptr %last, align 8, !dbg !81
    #dbg_declare(ptr %last, !68, !DIExpression(), !82)
  %eq64 = icmp eq i64 %chr63, 45, !dbg !81
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !81
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !81
  br i1 %cond66, label %then67, label %else68, !dbg !81

then54:                                           ; preds = %while.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !83

else55:                                           ; preds = %while.body
  br label %merge56, !dbg !83

merge56:                                          ; preds = %else55
  %i57 = load i64, ptr %i, align 8, !dbg !84
  %add = add i64 %i57, 1, !dbg !84
  store i64 %add, ptr %i, align 8, !dbg !84
  br label %while.cond, !dbg !84

then67:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !85

else68:                                           ; preds = %while.end
  br label %merge69, !dbg !85

merge69:                                          ; preds = %else68
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !86
}

define i1 @ns_is_valid_pkg_name(ptr %0) !dbg !87 {
entry:
  %name = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %name, align 8, !dbg !86
  %name1 = load ptr, ptr %name, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !86
  %call = call i64 @len(i64 %v.i64), !dbg !86
  %eq = icmp eq i64 %call, 0, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  %cond = trunc i64 %eq.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  ret i1 false, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !91
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !91
  %call4 = call i64 @len(i64 %v.i643), !dbg !91
  %gt = icmp sgt i64 %call4, 64, !dbg !91
  %gt.i64 = zext i1 %gt to i64, !dbg !91
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !91
  br i1 %cond5, label %then6, label %else7, !dbg !91

then6:                                            ; preds = %merge
  ret i1 false, !dbg !92

else7:                                            ; preds = %merge
  br label %merge8, !dbg !92

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !92
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !92
  %chr = call i64 @byte_at(i64 %v.i6410, i64 0), !dbg !92
  %call11 = call i1 @is_lower(i64 %chr), !dbg !92
  %p.nat = zext i1 %call11 to i64, !dbg !92
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !92
  %not = zext i1 %not.cmp to i64, !dbg !92
  %cond12 = trunc i64 %not to i1, !dbg !92
  br i1 %cond12, label %then13, label %else14, !dbg !92

then13:                                           ; preds = %merge8
  ret i1 false, !dbg !93

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !93

merge15:                                          ; preds = %else14
  %i = alloca i64, align 8, !dbg !94
  store i64 0, ptr %i, align 8, !dbg !94
    #dbg_declare(ptr %i, !89, !DIExpression(), !95)
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %merge32, %merge15
  %i16 = load i64, ptr %i, align 8, !dbg !96
  %name17 = load ptr, ptr %name, align 8, !dbg !96
  %v.i6418 = ptrtoint ptr %name17 to i64, !dbg !96
  %call19 = call i64 @len(i64 %v.i6418), !dbg !96
  %lt = icmp slt i64 %i16, %call19, !dbg !96
  %lt.i64 = zext i1 %lt to i64, !dbg !96
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !96
  br i1 %cond20, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %name21 = load ptr, ptr %name, align 8, !dbg !97
  %v.i6422 = ptrtoint ptr %name21 to i64, !dbg !97
  %i23 = load i64, ptr %i, align 8, !dbg !97
  %chr24 = call i64 @byte_at(i64 %v.i6422, i64 %i23), !dbg !97
  %b = alloca i64, align 8, !dbg !97
  store i64 %chr24, ptr %b, align 8, !dbg !97
    #dbg_declare(ptr %b, !90, !DIExpression(), !98)
  %call25 = call i1 @ns_is_ns_char(i64 %chr24), !dbg !97
  %p.nat26 = zext i1 %call25 to i64, !dbg !97
  %not.cmp27 = icmp eq i64 %p.nat26, 0, !dbg !97
  %not28 = zext i1 %not.cmp27 to i64, !dbg !97
  %cond29 = trunc i64 %not28 to i1, !dbg !97
  br i1 %cond29, label %then30, label %else31, !dbg !97

while.end:                                        ; preds = %while.cond
  %name34 = load ptr, ptr %name, align 8, !dbg !99
  %v.i6435 = ptrtoint ptr %name34 to i64, !dbg !99
  %name36 = load ptr, ptr %name, align 8, !dbg !99
  %v.i6437 = ptrtoint ptr %name36 to i64, !dbg !99
  %call38 = call i64 @len(i64 %v.i6437), !dbg !99
  %sub = sub i64 %call38, 1, !dbg !99
  %chr39 = call i64 @byte_at(i64 %v.i6435, i64 %sub), !dbg !99
  %eq40 = icmp eq i64 %chr39, 45, !dbg !99
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !99
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !99
  br i1 %cond42, label %then43, label %else44, !dbg !99

then30:                                           ; preds = %while.body
  ret i1 false, !dbg !100

else31:                                           ; preds = %while.body
  br label %merge32, !dbg !100

merge32:                                          ; preds = %else31
  %i33 = load i64, ptr %i, align 8, !dbg !99
  %add = add i64 %i33, 1, !dbg !99
  store i64 %add, ptr %i, align 8, !dbg !99
  br label %while.cond, !dbg !99

then43:                                           ; preds = %while.end
  ret i1 false, !dbg !101

else44:                                           ; preds = %while.end
  br label %merge45, !dbg !101

merge45:                                          ; preds = %else44
  ret i1 true, !dbg !102
}

define ptr @ns_parse_qualified(ptr %0) !dbg !103 {
entry:
  %full_name = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %full_name, align 8, !dbg !102
  %result = alloca ptr, align 8, !dbg !108
  %call = call ptr @ns_create(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !108
  %r.nat = ptrtoint ptr %call to i64, !dbg !108
  store i64 %r.nat, ptr %result, align 8, !dbg !108
    #dbg_declare(ptr %result, !105, !DIExpression(), !109)
  %full_name1 = load ptr, ptr %full_name, align 8, !dbg !108
  %v.i64 = ptrtoint ptr %full_name1 to i64, !dbg !108
  %call2 = call i64 @len(i64 %v.i64), !dbg !108
  %eq = icmp eq i64 %call2, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  %result3 = load ptr, ptr %result, align 8, !dbg !110
  %v.i644 = ptrtoint ptr %result3 to i64, !dbg !110
  %ret.ptr = inttoptr i64 %v.i644 to ptr, !dbg !110
  ret ptr %ret.ptr, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %full_name5 = load ptr, ptr %full_name, align 8, !dbg !110
  %v.i646 = ptrtoint ptr %full_name5 to i64, !dbg !110
  %chr = call i64 @byte_at(i64 %v.i646, i64 0), !dbg !110
  %ne = icmp ne i64 %chr, 64, !dbg !110
  %ne.i64 = zext i1 %ne to i64, !dbg !110
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !110
  br i1 %cond7, label %then8, label %else9, !dbg !110

then8:                                            ; preds = %merge
  %result11 = load ptr, ptr %result, align 8, !dbg !111
  %v.i6412 = ptrtoint ptr %result11 to i64, !dbg !111
  %ret.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !111
  ret ptr %ret.ptr13, !dbg !111

else9:                                            ; preds = %merge
  br label %merge10, !dbg !111

merge10:                                          ; preds = %else9
  %slash_pos = alloca i64, align 8, !dbg !112
  store i64 -1, ptr %slash_pos, align 8, !dbg !112
    #dbg_declare(ptr %slash_pos, !106, !DIExpression(), !113)
  %i = alloca i64, align 8, !dbg !114
  store i64 1, ptr %i, align 8, !dbg !114
    #dbg_declare(ptr %i, !107, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %merge28, %merge10
  %i14 = load i64, ptr %i, align 8, !dbg !116
  %full_name15 = load ptr, ptr %full_name, align 8, !dbg !116
  %v.i6416 = ptrtoint ptr %full_name15 to i64, !dbg !116
  %call17 = call i64 @len(i64 %v.i6416), !dbg !116
  %lt = icmp slt i64 %i14, %call17, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond18, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %full_name19 = load ptr, ptr %full_name, align 8, !dbg !116
  %v.i6420 = ptrtoint ptr %full_name19 to i64, !dbg !116
  %i21 = load i64, ptr %i, align 8, !dbg !116
  %chr22 = call i64 @byte_at(i64 %v.i6420, i64 %i21), !dbg !116
  %eq23 = icmp eq i64 %chr22, 47, !dbg !116
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !116
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !116
  br i1 %cond25, label %then26, label %else27, !dbg !116

while.end:                                        ; preds = %while.cond
  %slash_pos34 = load i64, ptr %slash_pos, align 8, !dbg !117
  %lt35 = icmp slt i64 %slash_pos34, 0, !dbg !117
  %lt.i6436 = zext i1 %lt35 to i64, !dbg !117
  %cond37 = trunc i64 %lt.i6436 to i1, !dbg !117
  br i1 %cond37, label %then38, label %else39, !dbg !117

then26:                                           ; preds = %while.body
  %i29 = load i64, ptr %i, align 8, !dbg !118
  store i64 %i29, ptr %slash_pos, align 8, !dbg !118
  %full_name30 = load ptr, ptr %full_name, align 8, !dbg !119
  %v.i6431 = ptrtoint ptr %full_name30 to i64, !dbg !119
  %call32 = call i64 @len(i64 %v.i6431), !dbg !119
  store i64 %call32, ptr %i, align 8, !dbg !119
  br label %merge28, !dbg !119

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !119

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %call32, %then26 ], [ 0, %else27 ], !dbg !119
  %i33 = load i64, ptr %i, align 8, !dbg !117
  %add = add i64 %i33, 1, !dbg !117
  store i64 %add, ptr %i, align 8, !dbg !117
  br label %while.cond, !dbg !117

then38:                                           ; preds = %while.end
  %full_name41 = load ptr, ptr %full_name, align 8, !dbg !120
  %v.i6442 = ptrtoint ptr %full_name41 to i64, !dbg !120
  %result43 = load ptr, ptr %result, align 8, !dbg !120
  %v.i6444 = ptrtoint ptr %result43 to i64, !dbg !120
  %s.ptr = inttoptr i64 %v.i6444 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !120
  store i64 %v.i6442, ptr %field, align 8, !dbg !120
  %result45 = load ptr, ptr %result, align 8, !dbg !121
  %v.i6446 = ptrtoint ptr %result45 to i64, !dbg !121
  %ret.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !121
  ret ptr %ret.ptr47, !dbg !121

else39:                                           ; preds = %while.end
  br label %merge40, !dbg !121

merge40:                                          ; preds = %else39
  %full_name48 = load ptr, ptr %full_name, align 8, !dbg !122
  %v.i6449 = ptrtoint ptr %full_name48 to i64, !dbg !122
  %slash_pos50 = load i64, ptr %slash_pos, align 8, !dbg !122
  %call51 = call ptr @slice(i64 %v.i6449, i64 0, i64 %slash_pos50), !dbg !122
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !122
  %result53 = load ptr, ptr %result, align 8, !dbg !122
  %v.i6454 = ptrtoint ptr %result53 to i64, !dbg !122
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !122
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !122
  store i64 %r.nat52, ptr %field56, align 8, !dbg !122
  %full_name57 = load ptr, ptr %full_name, align 8, !dbg !123
  %v.i6458 = ptrtoint ptr %full_name57 to i64, !dbg !123
  %slash_pos59 = load i64, ptr %slash_pos, align 8, !dbg !123
  %add60 = add i64 %slash_pos59, 1, !dbg !123
  %full_name61 = load ptr, ptr %full_name, align 8, !dbg !123
  %v.i6462 = ptrtoint ptr %full_name61 to i64, !dbg !123
  %call63 = call i64 @len(i64 %v.i6462), !dbg !123
  %call64 = call ptr @slice(i64 %v.i6458, i64 %add60, i64 %call63), !dbg !123
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !123
  %result66 = load ptr, ptr %result, align 8, !dbg !123
  %v.i6467 = ptrtoint ptr %result66 to i64, !dbg !123
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !123
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 1, !dbg !123
  store i64 %r.nat65, ptr %field69, align 8, !dbg !123
  %result70 = load ptr, ptr %result, align 8, !dbg !124
  %v.i6471 = ptrtoint ptr %result70 to i64, !dbg !124
  %ret.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !124
  ret ptr %ret.ptr72, !dbg !124
}

declare ptr @slice(ptr, i64, i64)

define i64 @ns_edit_distance(ptr %0, ptr %1) !dbg !125 {
entry:
  %a = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %a, align 8, !dbg !124
  %b = alloca ptr, align 8, !dbg !124
  store ptr %1, ptr %b, align 8, !dbg !124
  %a1 = load ptr, ptr %a, align 8, !dbg !140
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !140
  %call = call i64 @len(i64 %v.i64), !dbg !140
  %a_len = alloca i64, align 8, !dbg !140
  store i64 %call, ptr %a_len, align 8, !dbg !140
    #dbg_declare(ptr %a_len, !127, !DIExpression(), !141)
  %b2 = load ptr, ptr %b, align 8, !dbg !142
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !142
  %call4 = call i64 @len(i64 %v.i643), !dbg !142
  %b_len = alloca i64, align 8, !dbg !142
  store i64 %call4, ptr %b_len, align 8, !dbg !142
    #dbg_declare(ptr %b_len, !128, !DIExpression(), !143)
  %eq = icmp eq i64 %call, 0, !dbg !142
  %eq.i64 = zext i1 %eq to i64, !dbg !142
  %cond = trunc i64 %eq.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 %call4, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %eq5 = icmp eq i64 %call4, 0, !dbg !144
  %eq.i646 = zext i1 %eq5 to i64, !dbg !144
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !144
  br i1 %cond7, label %then8, label %else9, !dbg !144

then8:                                            ; preds = %merge
  ret i64 %call, !dbg !145

else9:                                            ; preds = %merge
  br label %merge10, !dbg !145

merge10:                                          ; preds = %else9
  %prev = alloca i64, align 8, !dbg !146
  %call11 = call i64 @List.new(), !dbg !146
  store i64 %call11, ptr %prev, align 8, !dbg !146
    #dbg_declare(ptr %prev, !129, !DIExpression(), !147)
  %curr = alloca i64, align 8, !dbg !148
  %call12 = call i64 @List.new(), !dbg !148
  store i64 %call12, ptr %curr, align 8, !dbg !148
    #dbg_declare(ptr %curr, !130, !DIExpression(), !149)
  %idx = alloca i64, align 8, !dbg !150
  store i64 0, ptr %idx, align 8, !dbg !150
    #dbg_declare(ptr %idx, !131, !DIExpression(), !151)
  br label %while.cond, !dbg !152

while.cond:                                       ; preds = %while.body, %merge10
  %idx13 = load i64, ptr %idx, align 8, !dbg !152
  %le = icmp sle i64 %idx13, %call4, !dbg !152
  %le.i64 = zext i1 %le to i64, !dbg !152
  %cond14 = trunc i64 %le.i64 to i1, !dbg !152
  br i1 %cond14, label %while.body, label %while.end, !dbg !152

while.body:                                       ; preds = %while.cond
  %prev15 = load i64, ptr %prev, align 8, !dbg !152
  %idx16 = load i64, ptr %idx, align 8, !dbg !152
  %call17 = call i64 @List.push(i64 %prev15, i64 %idx16), !dbg !152
  %curr18 = load i64, ptr %curr, align 8, !dbg !152
  %call19 = call i64 @List.push(i64 %curr18, i64 0), !dbg !152
  %idx20 = load i64, ptr %idx, align 8, !dbg !153
  %add = add i64 %idx20, 1, !dbg !153
  store i64 %add, ptr %idx, align 8, !dbg !153
  br label %while.cond, !dbg !153

while.end:                                        ; preds = %while.cond
  %i = alloca i64, align 8, !dbg !154
  store i64 1, ptr %i, align 8, !dbg !154
    #dbg_declare(ptr %i, !132, !DIExpression(), !155)
  br label %while.cond21, !dbg !156

while.cond21:                                     ; preds = %while.end45, %while.end
  %i24 = load i64, ptr %i, align 8, !dbg !156
  %le25 = icmp sle i64 %i24, %call, !dbg !156
  %le.i6426 = zext i1 %le25 to i64, !dbg !156
  %cond27 = trunc i64 %le.i6426 to i1, !dbg !156
  br i1 %cond27, label %while.body22, label %while.end23, !dbg !156

while.body22:                                     ; preds = %while.cond21
  %call28 = call i64 @List.new(), !dbg !157
  store i64 %call28, ptr %curr, align 8, !dbg !157
  %curr29 = load i64, ptr %curr, align 8, !dbg !157
  %i30 = load i64, ptr %i, align 8, !dbg !157
  %call31 = call i64 @List.push(i64 %curr29, i64 %i30), !dbg !157
  %fill = alloca i64, align 8, !dbg !158
  store i64 1, ptr %fill, align 8, !dbg !158
    #dbg_declare(ptr %fill, !133, !DIExpression(), !159)
  br label %while.cond32, !dbg !160

while.end23:                                      ; preds = %while.cond21
  %prev89 = load i64, ptr %prev, align 8, !dbg !161
  %idx90 = call i64 @List.__index(i64 %prev89, i64 %call4), !dbg !161
  ret i64 %idx90, !dbg !161

while.cond32:                                     ; preds = %while.body33, %while.body22
  %fill35 = load i64, ptr %fill, align 8, !dbg !160
  %le36 = icmp sle i64 %fill35, %call4, !dbg !160
  %le.i6437 = zext i1 %le36 to i64, !dbg !160
  %cond38 = trunc i64 %le.i6437 to i1, !dbg !160
  br i1 %cond38, label %while.body33, label %while.end34, !dbg !160

while.body33:                                     ; preds = %while.cond32
  %curr39 = load i64, ptr %curr, align 8, !dbg !160
  %call40 = call i64 @List.push(i64 %curr39, i64 0), !dbg !160
  %fill41 = load i64, ptr %fill, align 8, !dbg !162
  %add42 = add i64 %fill41, 1, !dbg !162
  store i64 %add42, ptr %fill, align 8, !dbg !162
  br label %while.cond32, !dbg !162

while.end34:                                      ; preds = %while.cond32
  %j = alloca i64, align 8, !dbg !163
  store i64 1, ptr %j, align 8, !dbg !163
    #dbg_declare(ptr %j, !134, !DIExpression(), !164)
  br label %while.cond43, !dbg !165

while.cond43:                                     ; preds = %merge63, %while.end34
  %j46 = load i64, ptr %j, align 8, !dbg !165
  %le47 = icmp sle i64 %j46, %call4, !dbg !165
  %le.i6448 = zext i1 %le47 to i64, !dbg !165
  %cond49 = trunc i64 %le.i6448 to i1, !dbg !165
  br i1 %cond49, label %while.body44, label %while.end45, !dbg !165

while.body44:                                     ; preds = %while.cond43
  %cost = alloca i64, align 8, !dbg !166
  store i64 1, ptr %cost, align 8, !dbg !166
    #dbg_declare(ptr %cost, !135, !DIExpression(), !167)
  %a50 = load ptr, ptr %a, align 8, !dbg !166
  %v.i6451 = ptrtoint ptr %a50 to i64, !dbg !166
  %i52 = load i64, ptr %i, align 8, !dbg !166
  %sub = sub i64 %i52, 1, !dbg !166
  %chr = call i64 @byte_at(i64 %v.i6451, i64 %sub), !dbg !166
  %b53 = load ptr, ptr %b, align 8, !dbg !166
  %v.i6454 = ptrtoint ptr %b53 to i64, !dbg !166
  %j55 = load i64, ptr %j, align 8, !dbg !166
  %sub56 = sub i64 %j55, 1, !dbg !166
  %chr57 = call i64 @byte_at(i64 %v.i6454, i64 %sub56), !dbg !166
  %eq58 = icmp eq i64 %chr, %chr57, !dbg !166
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !166
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !166
  br i1 %cond60, label %then61, label %else62, !dbg !166

while.end45:                                      ; preds = %while.cond43
  %curr86 = load i64, ptr %curr, align 8, !dbg !168
  store i64 %curr86, ptr %prev, align 8, !dbg !168
  %i87 = load i64, ptr %i, align 8, !dbg !169
  %add88 = add i64 %i87, 1, !dbg !169
  store i64 %add88, ptr %i, align 8, !dbg !169
  br label %while.cond21, !dbg !169

then61:                                           ; preds = %while.body44
  store i64 0, ptr %cost, align 8, !dbg !170
  br label %merge63, !dbg !170

else62:                                           ; preds = %while.body44
  br label %merge63, !dbg !170

merge63:                                          ; preds = %else62, %then61
  %ifval = phi i64 [ 0, %then61 ], [ 0, %else62 ], !dbg !170
  %prev64 = load i64, ptr %prev, align 8, !dbg !171
  %j65 = load i64, ptr %j, align 8, !dbg !171
  %idx66 = call i64 @List.__index(i64 %prev64, i64 %j65), !dbg !171
  %add67 = add i64 %idx66, 1, !dbg !171
  %del = alloca i64, align 8, !dbg !171
  store i64 %add67, ptr %del, align 8, !dbg !171
    #dbg_declare(ptr %del, !136, !DIExpression(), !172)
  %curr68 = load i64, ptr %curr, align 8, !dbg !173
  %j69 = load i64, ptr %j, align 8, !dbg !173
  %sub70 = sub i64 %j69, 1, !dbg !173
  %idx71 = call i64 @List.__index(i64 %curr68, i64 %sub70), !dbg !173
  %add72 = add i64 %idx71, 1, !dbg !173
  %ins = alloca i64, align 8, !dbg !173
  store i64 %add72, ptr %ins, align 8, !dbg !173
    #dbg_declare(ptr %ins, !137, !DIExpression(), !174)
  %prev73 = load i64, ptr %prev, align 8, !dbg !175
  %j74 = load i64, ptr %j, align 8, !dbg !175
  %sub75 = sub i64 %j74, 1, !dbg !175
  %idx76 = call i64 @List.__index(i64 %prev73, i64 %sub75), !dbg !175
  %cost77 = load i64, ptr %cost, align 8, !dbg !175
  %add78 = add i64 %idx76, %cost77, !dbg !175
  %sub79 = alloca i64, align 8, !dbg !175
  store i64 %add78, ptr %sub79, align 8, !dbg !175
    #dbg_declare(ptr %sub79, !138, !DIExpression(), !176)
  %call80 = call i64 @ns_min3(i64 %add67, i64 %add72, i64 %add78), !dbg !177
  %best = alloca i64, align 8, !dbg !177
  store i64 %call80, ptr %best, align 8, !dbg !177
    #dbg_declare(ptr %best, !139, !DIExpression(), !178)
  %curr81 = load i64, ptr %curr, align 8, !dbg !179
  %j82 = load i64, ptr %j, align 8, !dbg !179
  %idx83 = call i64 @List.__index(i64 %curr81, i64 %j82), !dbg !179
  %j84 = load i64, ptr %j, align 8, !dbg !180
  %add85 = add i64 %j84, 1, !dbg !180
  store i64 %add85, ptr %j, align 8, !dbg !180
  br label %while.cond43, !dbg !180
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define ptr @ns_check_typosquat(ptr %0, ptr %1) !dbg !181 {
entry:
  %name = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %name, align 8, !dbg !161
  %known = alloca ptr, align 8, !dbg !161
  store ptr %1, ptr %known, align 8, !dbg !161
  %best_dist = alloca i64, align 8, !dbg !188
  store i64 999, ptr %best_dist, align 8, !dbg !188
    #dbg_declare(ptr %best_dist, !183, !DIExpression(), !189)
  %best_match = alloca ptr, align 8, !dbg !190
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %best_match, align 8, !dbg !190
    #dbg_declare(ptr %best_match, !184, !DIExpression(), !191)
  %i = alloca i64, align 8, !dbg !192
  store i64 0, ptr %i, align 8, !dbg !192
    #dbg_declare(ptr %i, !185, !DIExpression(), !193)
  br label %while.cond, !dbg !194

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !194
  %known2 = load i64, ptr %known, align 8, !dbg !194
  %call = call i64 @List.len(i64 %known2), !dbg !194
  %lt = icmp slt i64 %i1, %call, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond, label %while.body, label %while.end, !dbg !194

while.body:                                       ; preds = %while.cond
  %known3 = load i64, ptr %known, align 8, !dbg !195
  %i4 = load i64, ptr %i, align 8, !dbg !195
  %idx = call i64 @List.__index(i64 %known3, i64 %i4), !dbg !195
  %k = alloca i64, align 8, !dbg !195
  store i64 %idx, ptr %k, align 8, !dbg !195
    #dbg_declare(ptr %k, !186, !DIExpression(), !196)
  %name5 = load ptr, ptr %name, align 8, !dbg !195
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !195
  %streq = call i64 @str_eq(i64 %v.i64, i64 %idx), !dbg !195
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !195
  %strne = zext i1 %strne.cmp to i64, !dbg !195
  %cond6 = trunc i64 %strne to i1, !dbg !195
  br i1 %cond6, label %then, label %else, !dbg !195

while.end:                                        ; preds = %while.cond
  %best_dist20 = load i64, ptr %best_dist, align 8, !dbg !197
  %gt = icmp sgt i64 %best_dist20, 900, !dbg !197
  %gt.i64 = zext i1 %gt to i64, !dbg !197
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !197
  br i1 %cond21, label %then22, label %else23, !dbg !197

then:                                             ; preds = %while.body
  %name7 = load ptr, ptr %name, align 8, !dbg !198
  %v.i648 = ptrtoint ptr %name7 to i64, !dbg !198
  %a.ptr = inttoptr i64 %v.i648 to ptr, !dbg !198
  %a.ptr9 = inttoptr i64 %idx to ptr, !dbg !198
  %call10 = call i64 @ns_edit_distance(ptr %a.ptr, ptr %a.ptr9), !dbg !198
  %d = alloca i64, align 8, !dbg !198
  store i64 %call10, ptr %d, align 8, !dbg !198
    #dbg_declare(ptr %d, !187, !DIExpression(), !199)
  %best_dist11 = load i64, ptr %best_dist, align 8, !dbg !198
  %lt12 = icmp slt i64 %call10, %best_dist11, !dbg !198
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !198
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !198
  br i1 %cond14, label %then15, label %else16, !dbg !198

else:                                             ; preds = %while.body
  br label %merge, !dbg !200

merge:                                            ; preds = %else, %merge17
  %ifval18 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !200
  %i19 = load i64, ptr %i, align 8, !dbg !197
  %add = add i64 %i19, 1, !dbg !197
  store i64 %add, ptr %i, align 8, !dbg !197
  br label %while.cond, !dbg !197

then15:                                           ; preds = %then
  store i64 %call10, ptr %best_dist, align 8, !dbg !201
  store i64 %idx, ptr %best_match, align 8, !dbg !200
  br label %merge17, !dbg !200

else16:                                           ; preds = %then
  br label %merge17, !dbg !200

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %idx, %then15 ], [ 0, %else16 ], !dbg !200
  br label %merge, !dbg !200

then22:                                           ; preds = %while.end
  %name25 = load ptr, ptr %name, align 8, !dbg !202
  %v.i6426 = ptrtoint ptr %name25 to i64, !dbg !202
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !202
  %call28 = call ptr @ns_new_typosquat_result(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !202
  %r.nat = ptrtoint ptr %call28 to i64, !dbg !202
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !202
  ret ptr %ret.ptr, !dbg !202

else23:                                           ; preds = %while.end
  br label %merge24, !dbg !202

merge24:                                          ; preds = %else23
  %name29 = load ptr, ptr %name, align 8, !dbg !203
  %v.i6430 = ptrtoint ptr %name29 to i64, !dbg !203
  %best_match31 = load ptr, ptr %best_match, align 8, !dbg !203
  %v.i6432 = ptrtoint ptr %best_match31 to i64, !dbg !203
  %best_dist33 = load i64, ptr %best_dist, align 8, !dbg !203
  %a.ptr34 = inttoptr i64 %v.i6430 to ptr, !dbg !203
  %a.ptr35 = inttoptr i64 %v.i6432 to ptr, !dbg !203
  %call36 = call ptr @ns_new_typosquat_result(ptr %a.ptr34, ptr %a.ptr35, i64 %best_dist33), !dbg !203
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !203
  %ret.ptr38 = inttoptr i64 %r.nat37 to ptr, !dbg !203
  ret ptr %ret.ptr38, !dbg !203
}

declare i64 @List.len(i64)

define ptr @ns_suggest_similar(ptr %0, ptr %1, i64 %2) !dbg !204 {
entry:
  %name = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %name, align 8, !dbg !203
  %known = alloca ptr, align 8, !dbg !203
  store ptr %1, ptr %known, align 8, !dbg !203
  %max_results = alloca i64, align 8, !dbg !203
  store i64 %2, ptr %max_results, align 8, !dbg !203
  %results = alloca i64, align 8, !dbg !218
  %call = call i64 @List.new(), !dbg !218
  store i64 %call, ptr %results, align 8, !dbg !218
    #dbg_declare(ptr %results, !206, !DIExpression(), !219)
  %dists = alloca i64, align 8, !dbg !220
  %call1 = call i64 @List.new(), !dbg !220
  store i64 %call1, ptr %dists, align 8, !dbg !220
    #dbg_declare(ptr %dists, !207, !DIExpression(), !221)
  %names = alloca i64, align 8, !dbg !222
  %call2 = call i64 @List.new(), !dbg !222
  store i64 %call2, ptr %names, align 8, !dbg !222
    #dbg_declare(ptr %names, !208, !DIExpression(), !223)
  %i = alloca i64, align 8, !dbg !224
  store i64 0, ptr %i, align 8, !dbg !224
    #dbg_declare(ptr %i, !209, !DIExpression(), !225)
  br label %while.cond, !dbg !226

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !226
  %known4 = load i64, ptr %known, align 8, !dbg !226
  %call5 = call i64 @List.len(i64 %known4), !dbg !226
  %lt = icmp slt i64 %i3, %call5, !dbg !226
  %lt.i64 = zext i1 %lt to i64, !dbg !226
  %cond = trunc i64 %lt.i64 to i1, !dbg !226
  br i1 %cond, label %while.body, label %while.end, !dbg !226

while.body:                                       ; preds = %while.cond
  %known6 = load i64, ptr %known, align 8, !dbg !227
  %i7 = load i64, ptr %i, align 8, !dbg !227
  %idx = call i64 @List.__index(i64 %known6, i64 %i7), !dbg !227
  %k = alloca i64, align 8, !dbg !227
  store i64 %idx, ptr %k, align 8, !dbg !227
    #dbg_declare(ptr %k, !210, !DIExpression(), !228)
  %name8 = load ptr, ptr %name, align 8, !dbg !227
  %v.i64 = ptrtoint ptr %name8 to i64, !dbg !227
  %streq = call i64 @str_eq(i64 %v.i64, i64 %idx), !dbg !227
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !227
  %strne = zext i1 %strne.cmp to i64, !dbg !227
  %cond9 = trunc i64 %strne to i1, !dbg !227
  br i1 %cond9, label %then, label %else, !dbg !227

while.end:                                        ; preds = %while.cond
  %count = alloca i64, align 8, !dbg !229
  store i64 0, ptr %count, align 8, !dbg !229
    #dbg_declare(ptr %count, !212, !DIExpression(), !230)
  %used = alloca i64, align 8, !dbg !231
  %call24 = call i64 @List.new(), !dbg !231
  store i64 %call24, ptr %used, align 8, !dbg !231
    #dbg_declare(ptr %used, !213, !DIExpression(), !232)
  %u = alloca i64, align 8, !dbg !233
  store i64 0, ptr %u, align 8, !dbg !233
    #dbg_declare(ptr %u, !214, !DIExpression(), !234)
  br label %while.cond25, !dbg !235

then:                                             ; preds = %while.body
  %name10 = load ptr, ptr %name, align 8, !dbg !236
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !236
  %a.ptr = inttoptr i64 %v.i6411 to ptr, !dbg !236
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !236
  %call13 = call i64 @ns_edit_distance(ptr %a.ptr, ptr %a.ptr12), !dbg !236
  %d = alloca i64, align 8, !dbg !236
  store i64 %call13, ptr %d, align 8, !dbg !236
    #dbg_declare(ptr %d, !211, !DIExpression(), !237)
  %le = icmp sle i64 %call13, 3, !dbg !236
  %le.i64 = zext i1 %le to i64, !dbg !236
  %cond14 = trunc i64 %le.i64 to i1, !dbg !236
  br i1 %cond14, label %then15, label %else16, !dbg !236

else:                                             ; preds = %while.body
  br label %merge, !dbg !236

merge:                                            ; preds = %else, %merge17
  %ifval22 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !236
  %i23 = load i64, ptr %i, align 8, !dbg !238
  %add = add i64 %i23, 1, !dbg !238
  store i64 %add, ptr %i, align 8, !dbg !238
  br label %while.cond, !dbg !238

then15:                                           ; preds = %then
  %dists18 = load i64, ptr %dists, align 8, !dbg !236
  %call19 = call i64 @List.push(i64 %dists18, i64 %call13), !dbg !236
  %names20 = load i64, ptr %names, align 8, !dbg !236
  %call21 = call i64 @List.push(i64 %names20, i64 %idx), !dbg !236
  br label %merge17, !dbg !236

else16:                                           ; preds = %then
  br label %merge17, !dbg !236

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call21, %then15 ], [ 0, %else16 ], !dbg !236
  br label %merge, !dbg !236

while.cond25:                                     ; preds = %while.body26, %while.end
  %u28 = load i64, ptr %u, align 8, !dbg !235
  %dists29 = load i64, ptr %dists, align 8, !dbg !235
  %call30 = call i64 @List.len(i64 %dists29), !dbg !235
  %lt31 = icmp slt i64 %u28, %call30, !dbg !235
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !235
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !235
  br i1 %cond33, label %while.body26, label %while.end27, !dbg !235

while.body26:                                     ; preds = %while.cond25
  %used34 = load i64, ptr %used, align 8, !dbg !235
  %call35 = call i64 @List.push(i64 %used34, i64 0), !dbg !235
  %u36 = load i64, ptr %u, align 8, !dbg !239
  %add37 = add i64 %u36, 1, !dbg !239
  store i64 %add37, ptr %u, align 8, !dbg !239
  br label %while.cond25, !dbg !239

while.end27:                                      ; preds = %while.cond25
  br label %while.cond38, !dbg !240

while.cond38:                                     ; preds = %merge86, %while.end27
  %count41 = load i64, ptr %count, align 8, !dbg !240
  %max_results42 = load i64, ptr %max_results, align 8, !dbg !240
  %lt43 = icmp slt i64 %count41, %max_results42, !dbg !240
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !240
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !240
  br i1 %cond45, label %while.body39, label %while.end40, !dbg !240

while.body39:                                     ; preds = %while.cond38
  %best_idx = alloca i64, align 8, !dbg !241
  store i64 -1, ptr %best_idx, align 8, !dbg !241
    #dbg_declare(ptr %best_idx, !215, !DIExpression(), !242)
  %best_d = alloca i64, align 8, !dbg !243
  store i64 999, ptr %best_d, align 8, !dbg !243
    #dbg_declare(ptr %best_d, !216, !DIExpression(), !244)
  %si = alloca i64, align 8, !dbg !245
  store i64 0, ptr %si, align 8, !dbg !245
    #dbg_declare(ptr %si, !217, !DIExpression(), !246)
  br label %while.cond46, !dbg !247

while.end40:                                      ; preds = %while.cond38
  %results99 = load i64, ptr %results, align 8, !dbg !248
  %ret.ptr = inttoptr i64 %results99 to ptr, !dbg !248
  ret ptr %ret.ptr, !dbg !248

while.cond46:                                     ; preds = %merge61, %while.body39
  %si49 = load i64, ptr %si, align 8, !dbg !247
  %dists50 = load i64, ptr %dists, align 8, !dbg !247
  %call51 = call i64 @List.len(i64 %dists50), !dbg !247
  %lt52 = icmp slt i64 %si49, %call51, !dbg !247
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !247
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !247
  br i1 %cond54, label %while.body47, label %while.end48, !dbg !247

while.body47:                                     ; preds = %while.cond46
  %used55 = load i64, ptr %used, align 8, !dbg !247
  %si56 = load i64, ptr %si, align 8, !dbg !247
  %idx57 = call i64 @List.__index(i64 %used55, i64 %si56), !dbg !247
  %eq = icmp eq i64 %idx57, 0, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond58 = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond58, label %then59, label %else60, !dbg !247

while.end48:                                      ; preds = %while.cond46
  %best_idx80 = load i64, ptr %best_idx, align 8, !dbg !249
  %lt81 = icmp slt i64 %best_idx80, 0, !dbg !249
  %lt.i6482 = zext i1 %lt81 to i64, !dbg !249
  %cond83 = trunc i64 %lt.i6482 to i1, !dbg !249
  br i1 %cond83, label %then84, label %else85, !dbg !249

then59:                                           ; preds = %while.body47
  %dists62 = load i64, ptr %dists, align 8, !dbg !247
  %si63 = load i64, ptr %si, align 8, !dbg !247
  %idx64 = call i64 @List.__index(i64 %dists62, i64 %si63), !dbg !247
  %best_d65 = load i64, ptr %best_d, align 8, !dbg !247
  %lt66 = icmp slt i64 %idx64, %best_d65, !dbg !247
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !247
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !247
  br i1 %cond68, label %then69, label %else70, !dbg !247

else60:                                           ; preds = %while.body47
  br label %merge61, !dbg !250

merge61:                                          ; preds = %else60, %merge71
  %ifval77 = phi i64 [ %ifval76, %merge71 ], [ 0, %else60 ], !dbg !250
  %si78 = load i64, ptr %si, align 8, !dbg !249
  %add79 = add i64 %si78, 1, !dbg !249
  store i64 %add79, ptr %si, align 8, !dbg !249
  br label %while.cond46, !dbg !249

then69:                                           ; preds = %then59
  %dists72 = load i64, ptr %dists, align 8, !dbg !251
  %si73 = load i64, ptr %si, align 8, !dbg !251
  %idx74 = call i64 @List.__index(i64 %dists72, i64 %si73), !dbg !251
  store i64 %idx74, ptr %best_d, align 8, !dbg !251
  %si75 = load i64, ptr %si, align 8, !dbg !250
  store i64 %si75, ptr %best_idx, align 8, !dbg !250
  br label %merge71, !dbg !250

else70:                                           ; preds = %then59
  br label %merge71, !dbg !250

merge71:                                          ; preds = %else70, %then69
  %ifval76 = phi i64 [ %si75, %then69 ], [ 0, %else70 ], !dbg !250
  br label %merge61, !dbg !250

then84:                                           ; preds = %while.end48
  %max_results87 = load i64, ptr %max_results, align 8, !dbg !252
  store i64 %max_results87, ptr %count, align 8, !dbg !252
  br label %merge86, !dbg !252

else85:                                           ; preds = %while.end48
  %results88 = load i64, ptr %results, align 8, !dbg !252
  %names89 = load i64, ptr %names, align 8, !dbg !252
  %best_idx90 = load i64, ptr %best_idx, align 8, !dbg !252
  %idx91 = call i64 @List.__index(i64 %names89, i64 %best_idx90), !dbg !252
  %call92 = call i64 @List.push(i64 %results88, i64 %idx91), !dbg !252
  %used93 = load i64, ptr %used, align 8, !dbg !253
  %best_idx94 = load i64, ptr %best_idx, align 8, !dbg !253
  %idx95 = call i64 @List.__index(i64 %used93, i64 %best_idx94), !dbg !253
  %count96 = load i64, ptr %count, align 8, !dbg !254
  %add97 = add i64 %count96, 1, !dbg !254
  store i64 %add97, ptr %count, align 8, !dbg !254
  br label %merge86, !dbg !254

merge86:                                          ; preds = %else85, %then84
  %ifval98 = phi i64 [ %max_results87, %then84 ], [ %add97, %else85 ], !dbg !254
  br label %while.cond38, !dbg !254
}

define ptr @ns_verify_status_name(i64 %0) !dbg !255 {
entry:
  %status = alloca i64, align 8, !dbg !248
  store i64 %0, ptr %status, align 8, !dbg !248
  %status1 = load i64, ptr %status, align 8, !dbg !248
  %eq = icmp eq i64 %status1, 0, !dbg !248
  %eq.i64 = zext i1 %eq to i64, !dbg !248
  %cond = trunc i64 %eq.i64 to i1, !dbg !248
  br i1 %cond, label %then, label %else, !dbg !248

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !256

else:                                             ; preds = %entry
  br label %merge, !dbg !256

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !256
  %eq3 = icmp eq i64 %status2, 1, !dbg !256
  %eq.i644 = zext i1 %eq3 to i64, !dbg !256
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !256
  br i1 %cond5, label %then6, label %else7, !dbg !256

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !257

else7:                                            ; preds = %merge
  br label %merge8, !dbg !257

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !257
  %eq10 = icmp eq i64 %status9, 2, !dbg !257
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !257
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !257
  br i1 %cond12, label %then13, label %else14, !dbg !257

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !258

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !258

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !258
  %eq17 = icmp eq i64 %status16, 3, !dbg !258
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !258
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !258
  br i1 %cond19, label %then20, label %else21, !dbg !258

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !259

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !259

merge22:                                          ; preds = %else21
  %status23 = load i64, ptr %status, align 8, !dbg !259
  %eq24 = icmp eq i64 %status23, 4, !dbg !259
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !259
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !259
  br i1 %cond26, label %then27, label %else28, !dbg !259

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !260

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !260

merge29:                                          ; preds = %else28
  %status30 = load i64, ptr %status, align 8, !dbg !260
  %eq31 = icmp eq i64 %status30, 5, !dbg !260
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !260
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !260
  br i1 %cond33, label %then34, label %else35, !dbg !260

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !261

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !261

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !262
}

define internal ptr @ns_claim_method_name(i64 %0) !dbg !263 {
entry:
  %method = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %method, align 8, !dbg !262
  %method1 = load i64, ptr %method, align 8, !dbg !262
  %eq = icmp eq i64 %method1, 0, !dbg !262
  %eq.i64 = zext i1 %eq to i64, !dbg !262
  %cond = trunc i64 %eq.i64 to i1, !dbg !262
  br i1 %cond, label %then, label %else, !dbg !262

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !264

else:                                             ; preds = %entry
  br label %merge, !dbg !264

merge:                                            ; preds = %else
  %method2 = load i64, ptr %method, align 8, !dbg !264
  %eq3 = icmp eq i64 %method2, 1, !dbg !264
  %eq.i644 = zext i1 %eq3 to i64, !dbg !264
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !264
  br i1 %cond5, label %then6, label %else7, !dbg !264

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !265

else7:                                            ; preds = %merge
  br label %merge8, !dbg !265

merge8:                                           ; preds = %else7
  %method9 = load i64, ptr %method, align 8, !dbg !265
  %eq10 = icmp eq i64 %method9, 2, !dbg !265
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !265
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !265
  br i1 %cond12, label %then13, label %else14, !dbg !265

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !266

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !266

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !267
}

define ptr @ns_validate_claim(ptr %0) !dbg !268 {
entry:
  %claim = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %claim, align 8, !dbg !267
  %claim1 = load ptr, ptr %claim, align 8, !dbg !267
  %v.i64 = ptrtoint ptr %claim1 to i64, !dbg !267
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !267
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !267
  %namespace = load i64, ptr %field, align 8, !dbg !267
  %call = call i64 @len(i64 %namespace), !dbg !267
  %eq = icmp eq i64 %call, 0, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %cond = trunc i64 %eq.i64 to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !271

else:                                             ; preds = %entry
  br label %merge, !dbg !271

merge:                                            ; preds = %else
  %claim2 = load ptr, ptr %claim, align 8, !dbg !272
  %v.i643 = ptrtoint ptr %claim2 to i64, !dbg !272
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !272
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !272
  %namespace6 = load i64, ptr %field5, align 8, !dbg !272
  %a.ptr = inttoptr i64 %namespace6 to ptr, !dbg !272
  %call7 = call ptr @ns_validate_name(ptr %a.ptr), !dbg !272
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !272
  %ns_err = alloca i64, align 8, !dbg !272
  store i64 %r.nat, ptr %ns_err, align 8, !dbg !272
    #dbg_declare(ptr %ns_err, !270, !DIExpression(), !273)
  %call8 = call i64 @len(i64 %r.nat), !dbg !272
  %gt = icmp sgt i64 %call8, 0, !dbg !272
  %gt.i64 = zext i1 %gt to i64, !dbg !272
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !272
  br i1 %cond9, label %then10, label %else11, !dbg !272

then10:                                           ; preds = %merge
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !274
  ret ptr %ret.ptr, !dbg !274

else11:                                           ; preds = %merge
  br label %merge12, !dbg !274

merge12:                                          ; preds = %else11
  %claim13 = load ptr, ptr %claim, align 8, !dbg !274
  %v.i6414 = ptrtoint ptr %claim13 to i64, !dbg !274
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !274
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !274
  %namespace17 = load i64, ptr %field16, align 8, !dbg !274
  %a.ptr18 = inttoptr i64 %namespace17 to ptr, !dbg !274
  %call19 = call i1 @ns_is_reserved(ptr %a.ptr18), !dbg !274
  %p.nat = zext i1 %call19 to i64, !dbg !274
  %cond20 = trunc i64 %p.nat to i1, !dbg !274
  br i1 %cond20, label %then21, label %else22, !dbg !274

then21:                                           ; preds = %merge12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !275

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !275

merge23:                                          ; preds = %else22
  %claim24 = load ptr, ptr %claim, align 8, !dbg !275
  %v.i6425 = ptrtoint ptr %claim24 to i64, !dbg !275
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !275
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !275
  %method = load i64, ptr %field27, align 8, !dbg !275
  %eq28 = icmp eq i64 %method, 0, !dbg !275
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !275
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !275
  br i1 %cond30, label %then31, label %else32, !dbg !275

then31:                                           ; preds = %merge23
  %claim34 = load ptr, ptr %claim, align 8, !dbg !275
  %v.i6435 = ptrtoint ptr %claim34 to i64, !dbg !275
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !275
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 3, !dbg !275
  %dns_txt = load i64, ptr %field37, align 8, !dbg !275
  %call38 = call i64 @len(i64 %dns_txt), !dbg !275
  %eq39 = icmp eq i64 %call38, 0, !dbg !275
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !275
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !275
  br i1 %cond41, label %then42, label %else43, !dbg !275

else32:                                           ; preds = %merge23
  br label %merge33, !dbg !276

merge33:                                          ; preds = %else32, %merge44
  %ifval = phi i64 [ 0, %merge44 ], [ 0, %else32 ], !dbg !276
  %claim45 = load ptr, ptr %claim, align 8, !dbg !276
  %v.i6446 = ptrtoint ptr %claim45 to i64, !dbg !276
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !276
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !276
  %method49 = load i64, ptr %field48, align 8, !dbg !276
  %eq50 = icmp eq i64 %method49, 1, !dbg !276
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !276
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !276
  br i1 %cond52, label %then53, label %else54, !dbg !276

then42:                                           ; preds = %then31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !276

else43:                                           ; preds = %then31
  br label %merge44, !dbg !276

merge44:                                          ; preds = %else43
  br label %merge33, !dbg !276

then53:                                           ; preds = %merge33
  %claim56 = load ptr, ptr %claim, align 8, !dbg !276
  %v.i6457 = ptrtoint ptr %claim56 to i64, !dbg !276
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !276
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 4, !dbg !276
  %scm_url = load i64, ptr %field59, align 8, !dbg !276
  %call60 = call i64 @len(i64 %scm_url), !dbg !276
  %eq61 = icmp eq i64 %call60, 0, !dbg !276
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !276
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !276
  br i1 %cond63, label %then64, label %else65, !dbg !276

else54:                                           ; preds = %merge33
  br label %merge55, !dbg !277

merge55:                                          ; preds = %else54, %merge66
  %ifval67 = phi i64 [ 0, %merge66 ], [ 0, %else54 ], !dbg !277
  %claim68 = load ptr, ptr %claim, align 8, !dbg !277
  %v.i6469 = ptrtoint ptr %claim68 to i64, !dbg !277
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !277
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !277
  %method72 = load i64, ptr %field71, align 8, !dbg !277
  %eq73 = icmp eq i64 %method72, 2, !dbg !277
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !277
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !277
  br i1 %cond75, label %then76, label %else77, !dbg !277

then64:                                           ; preds = %then53
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !277

else65:                                           ; preds = %then53
  br label %merge66, !dbg !277

merge66:                                          ; preds = %else65
  br label %merge55, !dbg !277

then76:                                           ; preds = %merge55
  %claim79 = load ptr, ptr %claim, align 8, !dbg !277
  %v.i6480 = ptrtoint ptr %claim79 to i64, !dbg !277
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !277
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 5, !dbg !277
  %org_name = load i64, ptr %field82, align 8, !dbg !277
  %call83 = call i64 @len(i64 %org_name), !dbg !277
  %eq84 = icmp eq i64 %call83, 0, !dbg !277
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !277
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !277
  br i1 %cond86, label %then87, label %else88, !dbg !277

else77:                                           ; preds = %merge55
  br label %merge78, !dbg !278

merge78:                                          ; preds = %else77, %merge89
  %ifval90 = phi i64 [ 0, %merge89 ], [ 0, %else77 ], !dbg !278
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !279

then87:                                           ; preds = %then76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !278

else88:                                           ; preds = %then76
  br label %merge89, !dbg !278

merge89:                                          ; preds = %else88
  br label %merge78, !dbg !278
}

define internal ptr @ns_escape_json(ptr %0) !dbg !280 {
entry:
  %s = alloca ptr, align 8, !dbg !279
  store ptr %0, ptr %s, align 8, !dbg !279
  %out = alloca ptr, align 8, !dbg !285
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !285
    #dbg_declare(ptr %out, !282, !DIExpression(), !286)
  %i = alloca i64, align 8, !dbg !287
  store i64 0, ptr %i, align 8, !dbg !287
    #dbg_declare(ptr %i, !283, !DIExpression(), !288)
  br label %while.cond, !dbg !289

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !289
  %s2 = load ptr, ptr %s, align 8, !dbg !289
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !289
  %call = call i64 @len(i64 %v.i64), !dbg !289
  %lt = icmp slt i64 %i1, %call, !dbg !289
  %lt.i64 = zext i1 %lt to i64, !dbg !289
  %cond = trunc i64 %lt.i64 to i1, !dbg !289
  br i1 %cond, label %while.body, label %while.end, !dbg !289

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !290
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !290
  %i5 = load i64, ptr %i, align 8, !dbg !290
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !290
  %b = alloca i64, align 8, !dbg !290
  store i64 %chr, ptr %b, align 8, !dbg !290
    #dbg_declare(ptr %b, !284, !DIExpression(), !291)
  %eq = icmp eq i64 %chr, 92, !dbg !290
  %eq.i64 = zext i1 %eq to i64, !dbg !290
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !290
  br i1 %cond6, label %then, label %else, !dbg !290

while.end:                                        ; preds = %while.cond
  %out54 = load ptr, ptr %out, align 8, !dbg !292
  %v.i6455 = ptrtoint ptr %out54 to i64, !dbg !292
  %ret.ptr = inttoptr i64 %v.i6455 to ptr, !dbg !292
  ret ptr %ret.ptr, !dbg !292

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !293
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !293
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !293
  store i64 %concat.i64, ptr %out, align 8, !dbg !293
  br label %merge, !dbg !293

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 10, !dbg !293
  %eq.i649 = zext i1 %eq8 to i64, !dbg !293
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !293
  br i1 %cond10, label %then11, label %else12, !dbg !293

merge:                                            ; preds = %merge13, %then
  %ifval52 = phi i64 [ %concat.i64, %then ], [ %ifval51, %merge13 ], !dbg !294
  %i53 = load i64, ptr %i, align 8, !dbg !295
  %add = add i64 %i53, 1, !dbg !295
  store i64 %add, ptr %i, align 8, !dbg !295
  br label %while.cond, !dbg !295

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !296
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !296
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !296
  store i64 %concat.i6416, ptr %out, align 8, !dbg !296
  br label %merge13, !dbg !296

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 13, !dbg !296
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !296
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !296
  br i1 %cond19, label %then20, label %else21, !dbg !296

merge13:                                          ; preds = %merge22, %then11
  %ifval51 = phi i64 [ %concat.i6416, %then11 ], [ %ifval50, %merge22 ], !dbg !294
  br label %merge, !dbg !294

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !297
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !297
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !297
  store i64 %concat.i6425, ptr %out, align 8, !dbg !297
  br label %merge22, !dbg !297

else21:                                           ; preds = %else12
  %eq26 = icmp eq i64 %chr, 9, !dbg !297
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !297
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !297
  br i1 %cond28, label %then29, label %else30, !dbg !297

merge22:                                          ; preds = %merge31, %then20
  %ifval50 = phi i64 [ %concat.i6425, %then20 ], [ %ifval49, %merge31 ], !dbg !294
  br label %merge13, !dbg !294

then29:                                           ; preds = %else21
  %out32 = load ptr, ptr %out, align 8, !dbg !298
  %concat33 = call ptr @__vela_string_concat(ptr %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !298
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !298
  store i64 %concat.i6434, ptr %out, align 8, !dbg !298
  br label %merge31, !dbg !298

else30:                                           ; preds = %else21
  %eq35 = icmp eq i64 %chr, 34, !dbg !298
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !298
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !298
  br i1 %cond37, label %then38, label %else39, !dbg !298

merge31:                                          ; preds = %merge40, %then29
  %ifval49 = phi i64 [ %concat.i6434, %then29 ], [ %ifval, %merge40 ], !dbg !294
  br label %merge22, !dbg !294

then38:                                           ; preds = %else30
  %out41 = load ptr, ptr %out, align 8, !dbg !299
  %concat42 = call ptr @__vela_string_concat(ptr %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !299
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !299
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !299
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !299
  store i64 %concat.i6445, ptr %out, align 8, !dbg !299
  br label %merge40, !dbg !299

else39:                                           ; preds = %else30
  %out46 = load ptr, ptr %out, align 8, !dbg !294
  %concat47 = call ptr @__vela_string_concat(ptr %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !294
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !294
  store i64 %concat.i6448, ptr %out, align 8, !dbg !294
  br label %merge40, !dbg !294

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %concat.i6445, %then38 ], [ %concat.i6448, %else39 ], !dbg !294
  br label %merge31, !dbg !294
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @ns_format_claim_text(ptr %0) !dbg !300 {
entry:
  %claim = alloca ptr, align 8, !dbg !292
  store ptr %0, ptr %claim, align 8, !dbg !292
  %claim1 = load ptr, ptr %claim, align 8, !dbg !308
  %v.i64 = ptrtoint ptr %claim1 to i64, !dbg !308
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !308
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !308
  %method = load i64, ptr %field, align 8, !dbg !308
  %call = call ptr @ns_claim_method_name(i64 %method), !dbg !308
  %r.nat = ptrtoint ptr %call to i64, !dbg !308
  %method_str = alloca i64, align 8, !dbg !308
  store i64 %r.nat, ptr %method_str, align 8, !dbg !308
    #dbg_declare(ptr %method_str, !302, !DIExpression(), !309)
  %verified_str = alloca ptr, align 8, !dbg !310
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !310
    #dbg_declare(ptr %verified_str, !303, !DIExpression(), !311)
  %claim2 = load ptr, ptr %claim, align 8, !dbg !310
  %v.i643 = ptrtoint ptr %claim2 to i64, !dbg !310
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !310
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !310
  %verified = load i64, ptr %field5, align 8, !dbg !310
  %cond = trunc i64 %verified to i1, !dbg !310
  br i1 %cond, label %then, label %else, !dbg !310

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !312
  br label %merge, !dbg !312

else:                                             ; preds = %entry
  br label %merge, !dbg !312

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !312
  %claim6 = load ptr, ptr %claim, align 8, !dbg !313
  %field7 = call i64 @NamespaceClaim.__field_get_namespace(ptr %claim6), !dbg !313
  %istr = call ptr @__vela_i64_to_string(i64 %field7), !dbg !313
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !313
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !313
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !313
  %line1 = alloca i64, align 8, !dbg !313
  store i64 %concat.i64, ptr %line1, align 8, !dbg !313
    #dbg_declare(ptr %line1, !304, !DIExpression(), !314)
  %concat8 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %r.nat), !dbg !315
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !315
  %line2 = alloca i64, align 8, !dbg !315
  store i64 %concat.i649, ptr %line2, align 8, !dbg !315
    #dbg_declare(ptr %line2, !305, !DIExpression(), !316)
  %verified_str10 = load ptr, ptr %verified_str, align 8, !dbg !317
  %concat11 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %verified_str10), !dbg !317
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !317
  %line3 = alloca i64, align 8, !dbg !317
  store i64 %concat.i6412, ptr %line3, align 8, !dbg !317
    #dbg_declare(ptr %line3, !306, !DIExpression(), !318)
  %detail = alloca ptr, align 8, !dbg !319
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %detail, align 8, !dbg !319
    #dbg_declare(ptr %detail, !307, !DIExpression(), !320)
  %claim13 = load ptr, ptr %claim, align 8, !dbg !319
  %v.i6414 = ptrtoint ptr %claim13 to i64, !dbg !319
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !319
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !319
  %method17 = load i64, ptr %field16, align 8, !dbg !319
  %eq = icmp eq i64 %method17, 0, !dbg !319
  %eq.i64 = zext i1 %eq to i64, !dbg !319
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !319
  br i1 %cond18, label %then19, label %else20, !dbg !319

then19:                                           ; preds = %merge
  %claim22 = load ptr, ptr %claim, align 8, !dbg !321
  %field23 = call i64 @NamespaceClaim.__field_get_dns_txt(ptr %claim22), !dbg !321
  %istr24 = call ptr @__vela_i64_to_string(i64 %field23), !dbg !321
  %istr.i6425 = ptrtoint ptr %istr24 to i64, !dbg !321
  %concat26 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %istr.i6425), !dbg !321
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !321
  store i64 %concat.i6427, ptr %detail, align 8, !dbg !321
  br label %merge21, !dbg !321

else20:                                           ; preds = %merge
  br label %merge21, !dbg !321

merge21:                                          ; preds = %else20, %then19
  %ifval28 = phi i64 [ %concat.i6427, %then19 ], [ 0, %else20 ], !dbg !321
  %claim29 = load ptr, ptr %claim, align 8, !dbg !321
  %v.i6430 = ptrtoint ptr %claim29 to i64, !dbg !321
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !321
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !321
  %method33 = load i64, ptr %field32, align 8, !dbg !321
  %eq34 = icmp eq i64 %method33, 1, !dbg !321
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !321
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !321
  br i1 %cond36, label %then37, label %else38, !dbg !321

then37:                                           ; preds = %merge21
  %claim40 = load ptr, ptr %claim, align 8, !dbg !322
  %field41 = call i64 @NamespaceClaim.__field_get_scm_url(ptr %claim40), !dbg !322
  %istr42 = call ptr @__vela_i64_to_string(i64 %field41), !dbg !322
  %istr.i6443 = ptrtoint ptr %istr42 to i64, !dbg !322
  %concat44 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %istr.i6443), !dbg !322
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !322
  store i64 %concat.i6445, ptr %detail, align 8, !dbg !322
  br label %merge39, !dbg !322

else38:                                           ; preds = %merge21
  br label %merge39, !dbg !322

merge39:                                          ; preds = %else38, %then37
  %ifval46 = phi i64 [ %concat.i6445, %then37 ], [ 0, %else38 ], !dbg !322
  %claim47 = load ptr, ptr %claim, align 8, !dbg !322
  %v.i6448 = ptrtoint ptr %claim47 to i64, !dbg !322
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !322
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !322
  %method51 = load i64, ptr %field50, align 8, !dbg !322
  %eq52 = icmp eq i64 %method51, 2, !dbg !322
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !322
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !322
  br i1 %cond54, label %then55, label %else56, !dbg !322

then55:                                           ; preds = %merge39
  %claim58 = load ptr, ptr %claim, align 8, !dbg !323
  %field59 = call i64 @NamespaceClaim.__field_get_org_name(ptr %claim58), !dbg !323
  %istr60 = call ptr @__vela_i64_to_string(i64 %field59), !dbg !323
  %istr.i6461 = ptrtoint ptr %istr60 to i64, !dbg !323
  %concat62 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 %istr.i6461), !dbg !323
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !323
  store i64 %concat.i6463, ptr %detail, align 8, !dbg !323
  br label %merge57, !dbg !323

else56:                                           ; preds = %merge39
  br label %merge57, !dbg !323

merge57:                                          ; preds = %else56, %then55
  %ifval64 = phi i64 [ %concat.i6463, %then55 ], [ 0, %else56 ], !dbg !323
  %claim65 = load ptr, ptr %claim, align 8, !dbg !323
  %v.i6466 = ptrtoint ptr %claim65 to i64, !dbg !323
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !323
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 7, !dbg !323
  %message = load i64, ptr %field68, align 8, !dbg !323
  %call69 = call i64 @len(i64 %message), !dbg !323
  %gt = icmp sgt i64 %call69, 0, !dbg !323
  %gt.i64 = zext i1 %gt to i64, !dbg !323
  %cond70 = trunc i64 %gt.i64 to i1, !dbg !323
  br i1 %cond70, label %then71, label %else72, !dbg !323

then71:                                           ; preds = %merge57
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !324
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 %concat.i649), !dbg !324
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !324
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !324
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 %concat.i6412), !dbg !324
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !324
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !324
  %detail84 = load ptr, ptr %detail, align 8, !dbg !324
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6483, ptr %detail84), !dbg !324
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !324
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !324
  %claim89 = load ptr, ptr %claim, align 8, !dbg !324
  %field90 = call i64 @NamespaceClaim.__field_get_message(ptr %claim89), !dbg !324
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 %field90), !dbg !324
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !324
  %ret.ptr = inttoptr i64 %concat.i6492 to ptr, !dbg !324
  ret ptr %ret.ptr, !dbg !324

else72:                                           ; preds = %merge57
  br label %merge73, !dbg !324

merge73:                                          ; preds = %else72
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !325
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !325
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 %concat.i649), !dbg !325
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !325
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !325
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !325
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 %concat.i6412), !dbg !325
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !325
  %concat101 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !325
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !325
  %detail103 = load ptr, ptr %detail, align 8, !dbg !325
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i64102, ptr %detail103), !dbg !325
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !325
  %ret.ptr106 = inttoptr i64 %concat.i64105 to ptr, !dbg !325
  ret ptr %ret.ptr106, !dbg !325
}

declare ptr @__vela_i64_to_string(i64)

define ptr @ns_format_claim_json(ptr %0) !dbg !326 {
entry:
  %claim = alloca ptr, align 8, !dbg !325
  store ptr %0, ptr %claim, align 8, !dbg !325
  %q = alloca i64, align 8, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !337
    #dbg_declare(ptr %q, !328, !DIExpression(), !338)
  %claim1 = load ptr, ptr %claim, align 8, !dbg !339
  %v.i64 = ptrtoint ptr %claim1 to i64, !dbg !339
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !339
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !339
  %namespace = load i64, ptr %field, align 8, !dbg !339
  %a.ptr = inttoptr i64 %namespace to ptr, !dbg !339
  %call = call ptr @ns_escape_json(ptr %a.ptr), !dbg !339
  %r.nat = ptrtoint ptr %call to i64, !dbg !339
  %esc_ns = alloca i64, align 8, !dbg !339
  store i64 %r.nat, ptr %esc_ns, align 8, !dbg !339
    #dbg_declare(ptr %esc_ns, !329, !DIExpression(), !340)
  %claim2 = load ptr, ptr %claim, align 8, !dbg !341
  %v.i643 = ptrtoint ptr %claim2 to i64, !dbg !341
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !341
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !341
  %method = load i64, ptr %field5, align 8, !dbg !341
  %call6 = call ptr @ns_claim_method_name(i64 %method), !dbg !341
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !341
  %method_str = alloca i64, align 8, !dbg !341
  store i64 %r.nat7, ptr %method_str, align 8, !dbg !341
    #dbg_declare(ptr %method_str, !330, !DIExpression(), !342)
  %verified_str = alloca ptr, align 8, !dbg !343
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !343
    #dbg_declare(ptr %verified_str, !331, !DIExpression(), !344)
  %claim8 = load ptr, ptr %claim, align 8, !dbg !343
  %v.i649 = ptrtoint ptr %claim8 to i64, !dbg !343
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !343
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !343
  %verified = load i64, ptr %field11, align 8, !dbg !343
  %cond = trunc i64 %verified to i1, !dbg !343
  br i1 %cond, label %then, label %else, !dbg !343

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %verified_str, align 8, !dbg !345
  br label %merge, !dbg !345

else:                                             ; preds = %entry
  br label %merge, !dbg !345

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !345
  %lb = alloca i64, align 8, !dbg !346
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !346
    #dbg_declare(ptr %lb, !332, !DIExpression(), !347)
  %rb = alloca i64, align 8, !dbg !348
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !348
    #dbg_declare(ptr %rb, !333, !DIExpression(), !349)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !350
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !350
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !350
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !350
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !350
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !350
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !350
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !350
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !350
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !350
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %r.nat), !dbg !350
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !350
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !350
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !350
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !350
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !350
  %line1 = alloca i64, align 8, !dbg !350
  store i64 %concat.i6425, ptr %line1, align 8, !dbg !350
    #dbg_declare(ptr %line1, !334, !DIExpression(), !351)
  %concat26 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !352
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !352
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !352
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !352
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !352
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !352
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !352
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !352
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !352
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !352
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %r.nat7), !dbg !352
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !352
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !352
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !352
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !352
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !352
  %line2 = alloca i64, align 8, !dbg !352
  store i64 %concat.i6441, ptr %line2, align 8, !dbg !352
    #dbg_declare(ptr %line2, !335, !DIExpression(), !353)
  %concat42 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !354
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !354
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !354
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !354
  %verified_str50 = load ptr, ptr %verified_str, align 8, !dbg !354
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6449, ptr %verified_str50), !dbg !354
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !354
  %line3 = alloca i64, align 8, !dbg !354
  store i64 %concat.i6452, ptr %line3, align 8, !dbg !354
    #dbg_declare(ptr %line3, !336, !DIExpression(), !355)
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %concat.i6441), !dbg !356
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !356
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 %concat.i6452), !dbg !356
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !356
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !356
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !356
  %ret.ptr = inttoptr i64 %concat.i6458 to ptr, !dbg !356
  ret ptr %ret.ptr, !dbg !356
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
!11 = !DILocation(line: 10, column: 28, scope: !2)
!12 = !DILocation(line: 11, column: 40, scope: !2)
!13 = !DILocation(line: 12, column: 5, scope: !2)
!14 = !DILocation(line: 12, scope: !2)
!15 = !DILocation(line: 13, column: 5, scope: !2)
!16 = !DILocation(line: 13, scope: !2)
!17 = !DILocation(line: 14, column: 5, scope: !2)
!18 = !DILocation(line: 15, column: 9, scope: !2)
!19 = !DILocation(line: 15, scope: !2)
!20 = !DILocation(line: 16, column: 9, scope: !2)
!21 = !DILocation(line: 16, scope: !2)
!22 = !DILocation(line: 17, column: 9, scope: !2)
!23 = !DILocation(line: 27, column: 5, scope: !2)
!24 = !DILocation(line: 22, column: 15, scope: !2)
!25 = !DILocation(line: 19, column: 20, scope: !2)
!26 = !DILocation(line: 20, column: 19, scope: !2)
!27 = !DILocation(line: 24, column: 17, scope: !2)
!28 = !DILocation(line: 25, column: 11, scope: !2)
!29 = distinct !DISubprogram(name: "is_lower", linkageName: "is_lower", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 31, column: 32, scope: !29)
!31 = !DILocation(line: 32, column: 5, scope: !29)
!32 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 36, column: 31, scope: !32)
!34 = !DILocation(line: 37, column: 5, scope: !32)
!35 = distinct !DISubprogram(name: "ns_is_ns_char", linkageName: "ns_is_ns_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 41, column: 22, scope: !35)
!37 = !DILocation(line: 42, column: 22, scope: !35)
!38 = !DILocation(line: 43, column: 18, scope: !35)
!39 = !DILocation(line: 44, column: 18, scope: !35)
!40 = !DILocation(line: 45, column: 5, scope: !35)
!41 = distinct !DISubprogram(name: "ns_min", linkageName: "ns_min", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 49, column: 16, scope: !41)
!43 = !DILocation(line: 50, column: 5, scope: !41)
!44 = distinct !DISubprogram(name: "ns_min3", linkageName: "ns_min3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 54, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "ns_create", linkageName: "ns_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 104, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "ns_create_claim", linkageName: "ns_create_claim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 115, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "ns_new_typosquat_result", linkageName: "ns_new_typosquat_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "suspect", scope: !50, file: !1, line: 128, type: !7)
!53 = !DILocation(line: 128, column: 5, scope: !50)
!54 = !DILocation(line: 128, scope: !50)
!55 = !DILocation(line: 129, column: 28, scope: !50)
!56 = !DILocation(line: 130, column: 5, scope: !50)
!57 = distinct !DISubprogram(name: "ns_is_reserved", linkageName: "ns_is_reserved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 141, column: 38, scope: !57)
!59 = !DILocation(line: 142, column: 26, scope: !57)
!60 = !DILocation(line: 143, column: 37, scope: !57)
!61 = !DILocation(line: 144, column: 25, scope: !57)
!62 = !DILocation(line: 145, column: 5, scope: !57)
!63 = distinct !DISubprogram(name: "ns_validate_name", linkageName: "ns_validate_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67, !68}
!65 = !DILocalVariable(name: "first_after", scope: !63, file: !1, line: 159, type: !7)
!66 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 165, type: !7)
!67 = !DILocalVariable(name: "b", scope: !63, file: !1, line: 167, type: !7)
!68 = !DILocalVariable(name: "last", scope: !63, file: !1, line: 174, type: !7)
!69 = !DILocation(line: 152, column: 26, scope: !63)
!70 = !DILocation(line: 153, column: 26, scope: !63)
!71 = !DILocation(line: 155, column: 24, scope: !63)
!72 = !DILocation(line: 156, column: 25, scope: !63)
!73 = !DILocation(line: 159, column: 5, scope: !63)
!74 = !DILocation(line: 159, scope: !63)
!75 = !DILocation(line: 162, column: 13, scope: !63)
!76 = !DILocation(line: 165, column: 5, scope: !63)
!77 = !DILocation(line: 165, scope: !63)
!78 = !DILocation(line: 166, column: 5, scope: !63)
!79 = !DILocation(line: 167, column: 9, scope: !63)
!80 = !DILocation(line: 167, scope: !63)
!81 = !DILocation(line: 174, column: 5, scope: !63)
!82 = !DILocation(line: 174, scope: !63)
!83 = !DILocation(line: 169, column: 13, scope: !63)
!84 = !DILocation(line: 171, column: 11, scope: !63)
!85 = !DILocation(line: 175, column: 21, scope: !63)
!86 = !DILocation(line: 176, column: 5, scope: !63)
!87 = distinct !DISubprogram(name: "ns_is_valid_pkg_name", linkageName: "ns_is_valid_pkg_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90}
!89 = !DILocalVariable(name: "i", scope: !87, file: !1, line: 185, type: !7)
!90 = !DILocalVariable(name: "b", scope: !87, file: !1, line: 187, type: !7)
!91 = !DILocation(line: 181, column: 26, scope: !87)
!92 = !DILocation(line: 182, column: 26, scope: !87)
!93 = !DILocation(line: 184, column: 32, scope: !87)
!94 = !DILocation(line: 185, column: 5, scope: !87)
!95 = !DILocation(line: 185, scope: !87)
!96 = !DILocation(line: 186, column: 5, scope: !87)
!97 = !DILocation(line: 187, column: 9, scope: !87)
!98 = !DILocation(line: 187, scope: !87)
!99 = !DILocation(line: 189, column: 11, scope: !87)
!100 = !DILocation(line: 188, column: 35, scope: !87)
!101 = !DILocation(line: 192, column: 37, scope: !87)
!102 = !DILocation(line: 193, column: 5, scope: !87)
!103 = distinct !DISubprogram(name: "ns_parse_qualified", linkageName: "ns_parse_qualified", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106, !107}
!105 = !DILocalVariable(name: "result", scope: !103, file: !1, line: 201, type: !7)
!106 = !DILocalVariable(name: "slash_pos", scope: !103, file: !1, line: 205, type: !7)
!107 = !DILocalVariable(name: "i", scope: !103, file: !1, line: 206, type: !7)
!108 = !DILocation(line: 201, column: 5, scope: !103)
!109 = !DILocation(line: 201, scope: !103)
!110 = !DILocation(line: 202, column: 31, scope: !103)
!111 = !DILocation(line: 203, column: 29, scope: !103)
!112 = !DILocation(line: 205, column: 5, scope: !103)
!113 = !DILocation(line: 205, scope: !103)
!114 = !DILocation(line: 206, column: 5, scope: !103)
!115 = !DILocation(line: 206, scope: !103)
!116 = !DILocation(line: 207, column: 5, scope: !103)
!117 = !DILocation(line: 212, column: 11, scope: !103)
!118 = !DILocation(line: 209, column: 23, scope: !103)
!119 = !DILocation(line: 210, column: 15, scope: !103)
!120 = !DILocation(line: 216, column: 21, scope: !103)
!121 = !DILocation(line: 217, column: 9, scope: !103)
!122 = !DILocation(line: 220, column: 17, scope: !103)
!123 = !DILocation(line: 221, column: 20, scope: !103)
!124 = !DILocation(line: 222, column: 5, scope: !103)
!125 = distinct !DISubprogram(name: "ns_edit_distance", linkageName: "ns_edit_distance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139}
!127 = !DILocalVariable(name: "a_len", scope: !125, file: !1, line: 228, type: !7)
!128 = !DILocalVariable(name: "b_len", scope: !125, file: !1, line: 229, type: !7)
!129 = !DILocalVariable(name: "prev", scope: !125, file: !1, line: 233, type: !7)
!130 = !DILocalVariable(name: "curr", scope: !125, file: !1, line: 234, type: !7)
!131 = !DILocalVariable(name: "idx", scope: !125, file: !1, line: 235, type: !7)
!132 = !DILocalVariable(name: "i", scope: !125, file: !1, line: 241, type: !7)
!133 = !DILocalVariable(name: "fill", scope: !125, file: !1, line: 245, type: !7)
!134 = !DILocalVariable(name: "j", scope: !125, file: !1, line: 250, type: !7)
!135 = !DILocalVariable(name: "cost", scope: !125, file: !1, line: 252, type: !7)
!136 = !DILocalVariable(name: "del", scope: !125, file: !1, line: 256, type: !7)
!137 = !DILocalVariable(name: "ins", scope: !125, file: !1, line: 257, type: !7)
!138 = !DILocalVariable(name: "sub", scope: !125, file: !1, line: 258, type: !7)
!139 = !DILocalVariable(name: "best", scope: !125, file: !1, line: 259, type: !7)
!140 = !DILocation(line: 228, column: 5, scope: !125)
!141 = !DILocation(line: 228, scope: !125)
!142 = !DILocation(line: 229, column: 5, scope: !125)
!143 = !DILocation(line: 229, scope: !125)
!144 = !DILocation(line: 230, column: 21, scope: !125)
!145 = !DILocation(line: 231, column: 21, scope: !125)
!146 = !DILocation(line: 233, column: 5, scope: !125)
!147 = !DILocation(line: 233, scope: !125)
!148 = !DILocation(line: 234, column: 5, scope: !125)
!149 = !DILocation(line: 234, scope: !125)
!150 = !DILocation(line: 235, column: 5, scope: !125)
!151 = !DILocation(line: 235, scope: !125)
!152 = !DILocation(line: 236, column: 5, scope: !125)
!153 = !DILocation(line: 239, column: 13, scope: !125)
!154 = !DILocation(line: 241, column: 5, scope: !125)
!155 = !DILocation(line: 241, scope: !125)
!156 = !DILocation(line: 242, column: 5, scope: !125)
!157 = !DILocation(line: 243, column: 14, scope: !125)
!158 = !DILocation(line: 245, column: 9, scope: !125)
!159 = !DILocation(line: 245, scope: !125)
!160 = !DILocation(line: 246, column: 9, scope: !125)
!161 = !DILocation(line: 267, column: 5, scope: !125)
!162 = !DILocation(line: 248, column: 18, scope: !125)
!163 = !DILocation(line: 250, column: 9, scope: !125)
!164 = !DILocation(line: 250, scope: !125)
!165 = !DILocation(line: 251, column: 9, scope: !125)
!166 = !DILocation(line: 252, column: 13, scope: !125)
!167 = !DILocation(line: 252, scope: !125)
!168 = !DILocation(line: 264, column: 14, scope: !125)
!169 = !DILocation(line: 265, column: 11, scope: !125)
!170 = !DILocation(line: 254, column: 22, scope: !125)
!171 = !DILocation(line: 256, column: 13, scope: !125)
!172 = !DILocation(line: 256, scope: !125)
!173 = !DILocation(line: 257, column: 13, scope: !125)
!174 = !DILocation(line: 257, scope: !125)
!175 = !DILocation(line: 258, column: 13, scope: !125)
!176 = !DILocation(line: 258, scope: !125)
!177 = !DILocation(line: 259, column: 13, scope: !125)
!178 = !DILocation(line: 259, scope: !125)
!179 = !DILocation(line: 260, column: 21, scope: !125)
!180 = !DILocation(line: 261, column: 15, scope: !125)
!181 = distinct !DISubprogram(name: "ns_check_typosquat", linkageName: "ns_check_typosquat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185, !186, !187}
!183 = !DILocalVariable(name: "best_dist", scope: !181, file: !1, line: 273, type: !7)
!184 = !DILocalVariable(name: "best_match", scope: !181, file: !1, line: 274, type: !7)
!185 = !DILocalVariable(name: "i", scope: !181, file: !1, line: 275, type: !7)
!186 = !DILocalVariable(name: "k", scope: !181, file: !1, line: 277, type: !7)
!187 = !DILocalVariable(name: "d", scope: !181, file: !1, line: 279, type: !7)
!188 = !DILocation(line: 273, column: 5, scope: !181)
!189 = !DILocation(line: 273, scope: !181)
!190 = !DILocation(line: 274, column: 5, scope: !181)
!191 = !DILocation(line: 274, scope: !181)
!192 = !DILocation(line: 275, column: 5, scope: !181)
!193 = !DILocation(line: 275, scope: !181)
!194 = !DILocation(line: 276, column: 5, scope: !181)
!195 = !DILocation(line: 277, column: 9, scope: !181)
!196 = !DILocation(line: 277, scope: !181)
!197 = !DILocation(line: 285, column: 11, scope: !181)
!198 = !DILocation(line: 279, column: 13, scope: !181)
!199 = !DILocation(line: 279, scope: !181)
!200 = !DILocation(line: 282, column: 28, scope: !181)
!201 = !DILocation(line: 281, column: 27, scope: !181)
!202 = !DILocation(line: 288, column: 9, scope: !181)
!203 = !DILocation(line: 290, column: 5, scope: !181)
!204 = distinct !DISubprogram(name: "ns_suggest_similar", linkageName: "ns_suggest_similar", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217}
!206 = !DILocalVariable(name: "results", scope: !204, file: !1, line: 295, type: !7)
!207 = !DILocalVariable(name: "dists", scope: !204, file: !1, line: 297, type: !7)
!208 = !DILocalVariable(name: "names", scope: !204, file: !1, line: 298, type: !7)
!209 = !DILocalVariable(name: "i", scope: !204, file: !1, line: 299, type: !7)
!210 = !DILocalVariable(name: "k", scope: !204, file: !1, line: 301, type: !7)
!211 = !DILocalVariable(name: "d", scope: !204, file: !1, line: 303, type: !7)
!212 = !DILocalVariable(name: "count", scope: !204, file: !1, line: 312, type: !7)
!213 = !DILocalVariable(name: "used", scope: !204, file: !1, line: 313, type: !7)
!214 = !DILocalVariable(name: "u", scope: !204, file: !1, line: 314, type: !7)
!215 = !DILocalVariable(name: "best_idx", scope: !204, file: !1, line: 320, type: !7)
!216 = !DILocalVariable(name: "best_d", scope: !204, file: !1, line: 321, type: !7)
!217 = !DILocalVariable(name: "si", scope: !204, file: !1, line: 322, type: !7)
!218 = !DILocation(line: 295, column: 5, scope: !204)
!219 = !DILocation(line: 295, scope: !204)
!220 = !DILocation(line: 297, column: 5, scope: !204)
!221 = !DILocation(line: 297, scope: !204)
!222 = !DILocation(line: 298, column: 5, scope: !204)
!223 = !DILocation(line: 298, scope: !204)
!224 = !DILocation(line: 299, column: 5, scope: !204)
!225 = !DILocation(line: 299, scope: !204)
!226 = !DILocation(line: 300, column: 5, scope: !204)
!227 = !DILocation(line: 301, column: 9, scope: !204)
!228 = !DILocation(line: 301, scope: !204)
!229 = !DILocation(line: 312, column: 5, scope: !204)
!230 = !DILocation(line: 312, scope: !204)
!231 = !DILocation(line: 313, column: 5, scope: !204)
!232 = !DILocation(line: 313, scope: !204)
!233 = !DILocation(line: 314, column: 5, scope: !204)
!234 = !DILocation(line: 314, scope: !204)
!235 = !DILocation(line: 315, column: 5, scope: !204)
!236 = !DILocation(line: 303, column: 13, scope: !204)
!237 = !DILocation(line: 303, scope: !204)
!238 = !DILocation(line: 309, column: 11, scope: !204)
!239 = !DILocation(line: 317, column: 11, scope: !204)
!240 = !DILocation(line: 319, column: 5, scope: !204)
!241 = !DILocation(line: 320, column: 9, scope: !204)
!242 = !DILocation(line: 320, scope: !204)
!243 = !DILocation(line: 321, column: 9, scope: !204)
!244 = !DILocation(line: 321, scope: !204)
!245 = !DILocation(line: 322, column: 9, scope: !204)
!246 = !DILocation(line: 322, scope: !204)
!247 = !DILocation(line: 323, column: 9, scope: !204)
!248 = !DILocation(line: 340, column: 5, scope: !204)
!249 = !DILocation(line: 330, column: 16, scope: !204)
!250 = !DILocation(line: 327, column: 30, scope: !204)
!251 = !DILocation(line: 326, column: 28, scope: !204)
!252 = !DILocation(line: 333, column: 19, scope: !204)
!253 = !DILocation(line: 336, column: 28, scope: !204)
!254 = !DILocation(line: 337, column: 19, scope: !204)
!255 = distinct !DISubprogram(name: "ns_verify_status_name", linkageName: "ns_verify_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!256 = !DILocation(line: 346, column: 41, scope: !255)
!257 = !DILocation(line: 347, column: 38, scope: !255)
!258 = !DILocation(line: 348, column: 43, scope: !255)
!259 = !DILocation(line: 349, column: 43, scope: !255)
!260 = !DILocation(line: 350, column: 43, scope: !255)
!261 = !DILocation(line: 351, column: 37, scope: !255)
!262 = !DILocation(line: 352, column: 5, scope: !255)
!263 = distinct !DISubprogram(name: "ns_claim_method_name", linkageName: "ns_claim_method_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!264 = !DILocation(line: 356, column: 33, scope: !263)
!265 = !DILocation(line: 357, column: 33, scope: !263)
!266 = !DILocation(line: 358, column: 33, scope: !263)
!267 = !DILocation(line: 359, column: 5, scope: !263)
!268 = distinct !DISubprogram(name: "ns_validate_claim", linkageName: "ns_validate_claim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270}
!270 = !DILocalVariable(name: "ns_err", scope: !268, file: !1, line: 367, type: !7)
!271 = !DILocation(line: 366, column: 37, scope: !268)
!272 = !DILocation(line: 367, column: 5, scope: !268)
!273 = !DILocation(line: 367, scope: !268)
!274 = !DILocation(line: 368, column: 27, scope: !268)
!275 = !DILocation(line: 369, column: 42, scope: !268)
!276 = !DILocation(line: 371, column: 39, scope: !268)
!277 = !DILocation(line: 374, column: 39, scope: !268)
!278 = !DILocation(line: 377, column: 40, scope: !268)
!279 = !DILocation(line: 379, column: 5, scope: !268)
!280 = distinct !DISubprogram(name: "ns_escape_json", linkageName: "ns_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !281)
!281 = !{!282, !283, !284}
!282 = !DILocalVariable(name: "out", scope: !280, file: !1, line: 385, type: !7)
!283 = !DILocalVariable(name: "i", scope: !280, file: !1, line: 386, type: !7)
!284 = !DILocalVariable(name: "b", scope: !280, file: !1, line: 388, type: !7)
!285 = !DILocation(line: 385, column: 5, scope: !280)
!286 = !DILocation(line: 385, scope: !280)
!287 = !DILocation(line: 386, column: 5, scope: !280)
!288 = !DILocation(line: 386, scope: !280)
!289 = !DILocation(line: 387, column: 5, scope: !280)
!290 = !DILocation(line: 388, column: 9, scope: !280)
!291 = !DILocation(line: 388, scope: !280)
!292 = !DILocation(line: 397, column: 5, scope: !280)
!293 = !DILocation(line: 389, column: 26, scope: !280)
!294 = !DILocation(line: 394, column: 20, scope: !280)
!295 = !DILocation(line: 395, column: 11, scope: !280)
!296 = !DILocation(line: 390, column: 31, scope: !280)
!297 = !DILocation(line: 391, column: 31, scope: !280)
!298 = !DILocation(line: 392, column: 30, scope: !280)
!299 = !DILocation(line: 393, column: 31, scope: !280)
!300 = distinct !DISubprogram(name: "ns_format_claim_text", linkageName: "ns_format_claim_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !301)
!301 = !{!302, !303, !304, !305, !306, !307}
!302 = !DILocalVariable(name: "method_str", scope: !300, file: !1, line: 401, type: !7)
!303 = !DILocalVariable(name: "verified_str", scope: !300, file: !1, line: 402, type: !7)
!304 = !DILocalVariable(name: "line1", scope: !300, file: !1, line: 404, type: !7)
!305 = !DILocalVariable(name: "line2", scope: !300, file: !1, line: 405, type: !7)
!306 = !DILocalVariable(name: "line3", scope: !300, file: !1, line: 406, type: !7)
!307 = !DILocalVariable(name: "detail", scope: !300, file: !1, line: 407, type: !7)
!308 = !DILocation(line: 401, column: 5, scope: !300)
!309 = !DILocation(line: 401, scope: !300)
!310 = !DILocation(line: 402, column: 5, scope: !300)
!311 = !DILocation(line: 402, scope: !300)
!312 = !DILocation(line: 403, column: 38, scope: !300)
!313 = !DILocation(line: 404, column: 5, scope: !300)
!314 = !DILocation(line: 404, scope: !300)
!315 = !DILocation(line: 405, column: 5, scope: !300)
!316 = !DILocation(line: 405, scope: !300)
!317 = !DILocation(line: 406, column: 5, scope: !300)
!318 = !DILocation(line: 406, scope: !300)
!319 = !DILocation(line: 407, column: 5, scope: !300)
!320 = !DILocation(line: 407, scope: !300)
!321 = !DILocation(line: 409, column: 16, scope: !300)
!322 = !DILocation(line: 412, column: 16, scope: !300)
!323 = !DILocation(line: 415, column: 16, scope: !300)
!324 = !DILocation(line: 418, column: 9, scope: !300)
!325 = !DILocation(line: 420, column: 5, scope: !300)
!326 = distinct !DISubprogram(name: "ns_format_claim_json", linkageName: "ns_format_claim_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !327)
!327 = !{!328, !329, !330, !331, !332, !333, !334, !335, !336}
!328 = !DILocalVariable(name: "q", scope: !326, file: !1, line: 424, type: !7)
!329 = !DILocalVariable(name: "esc_ns", scope: !326, file: !1, line: 427, type: !7)
!330 = !DILocalVariable(name: "method_str", scope: !326, file: !1, line: 428, type: !7)
!331 = !DILocalVariable(name: "verified_str", scope: !326, file: !1, line: 429, type: !7)
!332 = !DILocalVariable(name: "lb", scope: !326, file: !1, line: 431, type: !7)
!333 = !DILocalVariable(name: "rb", scope: !326, file: !1, line: 434, type: !7)
!334 = !DILocalVariable(name: "line1", scope: !326, file: !1, line: 437, type: !7)
!335 = !DILocalVariable(name: "line2", scope: !326, file: !1, line: 438, type: !7)
!336 = !DILocalVariable(name: "line3", scope: !326, file: !1, line: 439, type: !7)
!337 = !DILocation(line: 424, column: 5, scope: !326)
!338 = !DILocation(line: 424, scope: !326)
!339 = !DILocation(line: 427, column: 5, scope: !326)
!340 = !DILocation(line: 427, scope: !326)
!341 = !DILocation(line: 428, column: 5, scope: !326)
!342 = !DILocation(line: 428, scope: !326)
!343 = !DILocation(line: 429, column: 5, scope: !326)
!344 = !DILocation(line: 429, scope: !326)
!345 = !DILocation(line: 430, column: 38, scope: !326)
!346 = !DILocation(line: 431, column: 5, scope: !326)
!347 = !DILocation(line: 431, scope: !326)
!348 = !DILocation(line: 434, column: 5, scope: !326)
!349 = !DILocation(line: 434, scope: !326)
!350 = !DILocation(line: 437, column: 5, scope: !326)
!351 = !DILocation(line: 437, scope: !326)
!352 = !DILocation(line: 438, column: 5, scope: !326)
!353 = !DILocation(line: 438, scope: !326)
!354 = !DILocation(line: 439, column: 5, scope: !326)
!355 = !DILocation(line: 439, scope: !326)
!356 = !DILocation(line: 440, column: 5, scope: !326)
