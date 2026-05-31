; ModuleID = 'bootstrap/stage2/src/stdlib/http_client.vl'
source_filename = "bootstrap/stage2/src/stdlib/http_client.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"GET \00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" HTTP/1.1\0D\0A\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Host: \00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.7 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"User-Agent: vela-http/1\0D\0A\00" }>
@.vstr.8 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Connection: close\0D\0A\00" }>
@.vstr.9 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Accept: */*\0D\0A\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"HTTP\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.15 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"incomplete response\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"\0D\0A\0D\0A\00" }>
@.vstr.17 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"incomplete response\00" }>
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.19 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"malformed status line: no CRLF\00" }>
@.vstr.20 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"malformed status line: no CRLF before headers end\00" }>
@.vstr.21 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"malformed status line: \00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.25 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"content-length\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"content-type\00" }>
@.vstr.27 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"transfer-encoding\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"chunked\00" }>
@.vstr.29 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"http: chunked transfer encoding not supported\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"incomplete response\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"http: status \00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"localhost\00" }>
@.vstr.35 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"127.0.0.1\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"incomplete response\00" }>
@.vstr.38 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"http: peer closed before any response\00" }>
@.vstr.39 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"http: response read loop bound exceeded\00" }>
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"http: missing URL scheme: \00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"http\00" }>
@.vstr.43 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"http: unsupported scheme '\00" }>
@.vstr.44 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"': only plain http is supported (TLS/https deferred)\00" }>
@.vstr.45 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"http: missing host in URL: \00" }>
@.vstr.46 = internal constant <{ i64, [81 x i8] }> <{ i64 80, [81 x i8] c"http: cannot resolve host (only dotted IPv4 / 127.0.0.1 / localhost supported): \00" }>
@.vstr.47 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"http: connect failed to \00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.49 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"http: send failed for \00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @net_url_scheme(i64)

declare i64 @net_url_host(i64)

declare i64 @net_url_port(i64)

declare i64 @net_url_path(i64)

declare i64 @net_inaddr_loopback()

declare i64 @net_validate_ipv4(i64)

declare i64 @net_ipv4_to_u32(i64)

declare i64 @tcp_connect(i64, i64)

declare i64 @tcp_send_str(i64, i64)

declare i64 @tcp_recv_str(i64, i64)

declare i64 @tcp_close(i64)

declare i64 @tcp_close_now(i64)

define internal i64 @http_cat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @http_cat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define internal i64 @http_to_lower(i64 %0) !dbg !12 {
entry:
  %c = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %c, align 8, !dbg !11
  %c1 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %ge = icmp sge i64 %c1, 65, !dbg !11
  %ge.i64 = zext i1 %ge to i64, !dbg !11
  %cond = trunc i64 %ge.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %le = icmp sle i64 %c2, 90, !dbg !11
  %le.i64 = zext i1 %le to i64, !dbg !11
  %cond3 = trunc i64 %le.i64 to i1, !dbg !11
  br i1 %cond3, label %then4, label %else5, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !13
  %c8 = load i64, ptr %c, align 8, !dbg !14, !tbaa !6
  ret i64 %c8, !dbg !14

then4:                                            ; preds = %then
  %c7 = load i64, ptr %c, align 8, !dbg !13, !tbaa !6
  %add = add i64 %c7, 32, !dbg !13
  ret i64 %add, !dbg !13

else5:                                            ; preds = %then
  br label %merge6, !dbg !13

merge6:                                           ; preds = %else5
  br label %merge, !dbg !13
}

define internal i64 @http_eq_ascii_ci(i64 %0, i64 %1) !dbg !15 {
entry:
  %a = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %a, align 8, !dbg !14
  %b = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %b, align 8, !dbg !14
  %a1 = load i64, ptr %a, align 8, !dbg !14, !tbaa !6
  %call = call i64 @len(i64 %a1), !dbg !14
  %b2 = load i64, ptr %b, align 8, !dbg !14, !tbaa !6
  %call3 = call i64 @len(i64 %b2), !dbg !14
  %ne = icmp ne i64 %call, %call3, !dbg !14
  %ne.i64 = zext i1 %ne to i64, !dbg !14
  %cond = trunc i64 %ne.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 0, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !20
  store i64 0, ptr %i, align 8, !dbg !20, !tbaa !6
    #dbg_declare(ptr %i, !17, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %merge20, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !22, !tbaa !6
  %a5 = load i64, ptr %a, align 8, !dbg !22, !tbaa !6
  %call6 = call i64 @len(i64 %a5), !dbg !22
  %lt = icmp slt i64 %i4, %call6, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond7, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %a8 = load i64, ptr %a, align 8, !dbg !22, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !22, !tbaa !6
  %chr = call i64 @byte_at(i64 %a8, i64 %i9), !dbg !22
  %call10 = call i64 @http_to_lower(i64 %chr), !dbg !22
  %b11 = load i64, ptr %b, align 8, !dbg !22, !tbaa !6
  %i12 = load i64, ptr %i, align 8, !dbg !22, !tbaa !6
  %chr13 = call i64 @byte_at(i64 %b11, i64 %i12), !dbg !22
  %call14 = call i64 @http_to_lower(i64 %chr13), !dbg !22
  %ne15 = icmp ne i64 %call10, %call14, !dbg !22
  %ne.i6416 = zext i1 %ne15 to i64, !dbg !22
  %cond17 = trunc i64 %ne.i6416 to i1, !dbg !22
  br i1 %cond17, label %then18, label %else19, !dbg !22

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !23

then18:                                           ; preds = %while.body
  ret i64 0, !dbg !24

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !24

merge20:                                          ; preds = %else19
  %i21 = load i64, ptr %i, align 8, !dbg !25, !tbaa !6
  %add = add i64 %i21, 1, !dbg !25
  store i64 %add, ptr %i, align 8, !dbg !25, !tbaa !6
  br label %while.cond, !dbg !25
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @http_find_substring(i64 %0, i64 %1, i64 %2) !dbg !26 {
entry:
  %s = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %s, align 8, !dbg !23
  %needle = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %needle, align 8, !dbg !23
  %from = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %from, align 8, !dbg !23
  %needle1 = load i64, ptr %needle, align 8, !dbg !31, !tbaa !6
  %call = call i64 @len(i64 %needle1), !dbg !31
  %nlen = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %nlen, align 8, !dbg !31
    #dbg_declare(ptr %nlen, !28, !DIExpression(), !32)
  %eq = icmp eq i64 %call, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %from2 = load i64, ptr %from, align 8, !dbg !33, !tbaa !6
  ret i64 %from2, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !33, !tbaa !6
  %call4 = call i64 @len(i64 %s3), !dbg !33
  %lt = icmp slt i64 %call4, %call, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %cond5, label %then6, label %else7, !dbg !33

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !34

else7:                                            ; preds = %merge
  br label %merge8, !dbg !34

merge8:                                           ; preds = %else7
  %i = alloca i64, align 8, !dbg !35
  %from9 = load i64, ptr %from, align 8, !dbg !35, !tbaa !6
  store i64 %from9, ptr %i, align 8, !dbg !35, !tbaa !6
    #dbg_declare(ptr %i, !29, !DIExpression(), !36)
  %s10 = load i64, ptr %s, align 8, !dbg !37, !tbaa !6
  %call11 = call i64 @len(i64 %s10), !dbg !37
  %sub = sub i64 %call11, %call, !dbg !37
  %add = add i64 %sub, 1, !dbg !37
  %limit = alloca i64, align 8, !dbg !37
  store i64 %add, ptr %limit, align 8, !dbg !37
    #dbg_declare(ptr %limit, !30, !DIExpression(), !38)
  br label %while.cond, !dbg !39

while.cond:                                       ; preds = %merge25, %merge8
  %i12 = load i64, ptr %i, align 8, !dbg !39, !tbaa !6
  %lt13 = icmp slt i64 %i12, %add, !dbg !39
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !39
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !39
  br i1 %cond15, label %while.body, label %while.end, !dbg !39

while.body:                                       ; preds = %while.cond
  %s16 = load i64, ptr %s, align 8, !dbg !39, !tbaa !6
  %i17 = load i64, ptr %i, align 8, !dbg !39, !tbaa !6
  %i18 = load i64, ptr %i, align 8, !dbg !39, !tbaa !6
  %add19 = add i64 %i18, %call, !dbg !39
  %call20 = call i64 @slice(i64 %s16, i64 %i17, i64 %add19), !dbg !39
  %needle21 = load i64, ptr %needle, align 8, !dbg !39, !tbaa !6
  %streq = call i64 @str_eq(i64 %call20, i64 %needle21), !dbg !39
  %cond22 = trunc i64 %streq to i1, !dbg !39
  br i1 %cond22, label %then23, label %else24, !dbg !39

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !40

then23:                                           ; preds = %while.body
  %i26 = load i64, ptr %i, align 8, !dbg !41, !tbaa !6
  ret i64 %i26, !dbg !41

else24:                                           ; preds = %while.body
  br label %merge25, !dbg !41

merge25:                                          ; preds = %else24
  %i27 = load i64, ptr %i, align 8, !dbg !42, !tbaa !6
  %add28 = add i64 %i27, 1, !dbg !42
  store i64 %add28, ptr %i, align 8, !dbg !42, !tbaa !6
  br label %while.cond, !dbg !42
}

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @http_is_ws(i64 %0) !dbg !43 {
entry:
  %c = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %c, align 8, !dbg !40
  %c1 = load i64, ptr %c, align 8, !dbg !40, !tbaa !6
  %eq = icmp eq i64 %c1, 32, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 1, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !44, !tbaa !6
  %eq3 = icmp eq i64 %c2, 9, !dbg !44
  %eq.i644 = zext i1 %eq3 to i64, !dbg !44
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !44
  br i1 %cond5, label %then6, label %else7, !dbg !44

then6:                                            ; preds = %merge
  ret i64 1, !dbg !45

else7:                                            ; preds = %merge
  br label %merge8, !dbg !45

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !46
}

define internal i64 @http_trim(i64 %0) !dbg !47 {
entry:
  %s = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %s, align 8, !dbg !46
  %lo = alloca i64, align 8, !dbg !51
  store i64 0, ptr %lo, align 8, !dbg !51, !tbaa !6
    #dbg_declare(ptr %lo, !49, !DIExpression(), !52)
  %hi = alloca i64, align 8, !dbg !53
  %s1 = load i64, ptr %s, align 8, !dbg !53, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !53
  store i64 %call, ptr %hi, align 8, !dbg !53, !tbaa !6
    #dbg_declare(ptr %hi, !50, !DIExpression(), !54)
  br label %while.cond, !dbg !55

while.cond:                                       ; preds = %merge, %entry
  %lo2 = load i64, ptr %lo, align 8, !dbg !55, !tbaa !6
  %hi3 = load i64, ptr %hi, align 8, !dbg !55, !tbaa !6
  %lt = icmp slt i64 %lo2, %hi3, !dbg !55
  %lt.i64 = zext i1 %lt to i64, !dbg !55
  %cond = trunc i64 %lt.i64 to i1, !dbg !55
  br i1 %cond, label %while.body, label %while.end, !dbg !55

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !55, !tbaa !6
  %lo5 = load i64, ptr %lo, align 8, !dbg !55, !tbaa !6
  %chr = call i64 @byte_at(i64 %s4, i64 %lo5), !dbg !55
  %call6 = call i64 @http_is_ws(i64 %chr), !dbg !55
  %not.cmp = icmp eq i64 %call6, 0, !dbg !55
  %not = zext i1 %not.cmp to i64, !dbg !55
  %cond7 = trunc i64 %not to i1, !dbg !55
  br i1 %cond7, label %then, label %else, !dbg !55

while.end:                                        ; preds = %then, %while.cond
  br label %while.cond9, !dbg !56

then:                                             ; preds = %while.body
  br label %while.end, !dbg !57

else:                                             ; preds = %while.body
  br label %merge, !dbg !57

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !57
  %lo8 = load i64, ptr %lo, align 8, !dbg !58, !tbaa !6
  %add = add i64 %lo8, 1, !dbg !58
  store i64 %add, ptr %lo, align 8, !dbg !58, !tbaa !6
  br label %while.cond, !dbg !58

post.break:                                       ; No predecessors!
  br label %merge, !dbg !57

while.cond9:                                      ; preds = %merge24, %while.end
  %hi12 = load i64, ptr %hi, align 8, !dbg !56, !tbaa !6
  %lo13 = load i64, ptr %lo, align 8, !dbg !56, !tbaa !6
  %gt = icmp sgt i64 %hi12, %lo13, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !56
  br i1 %cond14, label %while.body10, label %while.end11, !dbg !56

while.body10:                                     ; preds = %while.cond9
  %s15 = load i64, ptr %s, align 8, !dbg !56, !tbaa !6
  %hi16 = load i64, ptr %hi, align 8, !dbg !56, !tbaa !6
  %sub = sub i64 %hi16, 1, !dbg !56
  %chr17 = call i64 @byte_at(i64 %s15, i64 %sub), !dbg !56
  %call18 = call i64 @http_is_ws(i64 %chr17), !dbg !56
  %not.cmp19 = icmp eq i64 %call18, 0, !dbg !56
  %not20 = zext i1 %not.cmp19 to i64, !dbg !56
  %cond21 = trunc i64 %not20 to i1, !dbg !56
  br i1 %cond21, label %then22, label %else23, !dbg !56

while.end11:                                      ; preds = %then22, %while.cond9
  %s29 = load i64, ptr %s, align 8, !dbg !59, !tbaa !6
  %lo30 = load i64, ptr %lo, align 8, !dbg !59, !tbaa !6
  %hi31 = load i64, ptr %hi, align 8, !dbg !59, !tbaa !6
  %call32 = call i64 @slice(i64 %s29, i64 %lo30, i64 %hi31), !dbg !59
  ret i64 %call32, !dbg !59

then22:                                           ; preds = %while.body10
  br label %while.end11, !dbg !60

else23:                                           ; preds = %while.body10
  br label %merge24, !dbg !60

merge24:                                          ; preds = %else23, %post.break25
  %ifval26 = phi i64 [ 0, %post.break25 ], [ 0, %else23 ], !dbg !60
  %hi27 = load i64, ptr %hi, align 8, !dbg !61, !tbaa !6
  %sub28 = sub i64 %hi27, 1, !dbg !61
  store i64 %sub28, ptr %hi, align 8, !dbg !61, !tbaa !6
  br label %while.cond9, !dbg !61

post.break25:                                     ; No predecessors!
  br label %merge24, !dbg !60
}

define internal i64 @http_parse_int_str(i64 %0) !dbg !62 {
entry:
  %s = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %s, align 8, !dbg !59
  %s1 = load i64, ptr %s, align 8, !dbg !59, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !59
  %eq = icmp eq i64 %call, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 -1, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %v = alloca i64, align 8, !dbg !68
  store i64 0, ptr %v, align 8, !dbg !68, !tbaa !6
    #dbg_declare(ptr %v, !64, !DIExpression(), !69)
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70, !tbaa !6
    #dbg_declare(ptr %i, !65, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge17, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !72, !tbaa !6
  %s3 = load i64, ptr %s, align 8, !dbg !72, !tbaa !6
  %call4 = call i64 @len(i64 %s3), !dbg !72
  %lt = icmp slt i64 %i2, %call4, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond5, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !73, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %chr = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !73
  %c = alloca i64, align 8, !dbg !73
  store i64 %chr, ptr %c, align 8, !dbg !73
    #dbg_declare(ptr %c, !66, !DIExpression(), !74)
  %lt8 = icmp slt i64 %chr, 48, !dbg !73
  %lt.i649 = zext i1 %lt8 to i64, !dbg !73
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !73
  br i1 %cond10, label %then11, label %else12, !dbg !73

while.end:                                        ; preds = %while.cond
  %v21 = load i64, ptr %v, align 8, !dbg !75, !tbaa !6
  ret i64 %v21, !dbg !75

then11:                                           ; preds = %while.body
  ret i64 -1, !dbg !76

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !76

merge13:                                          ; preds = %else12
  %gt = icmp sgt i64 %chr, 57, !dbg !76
  %gt.i64 = zext i1 %gt to i64, !dbg !76
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !76
  br i1 %cond14, label %then15, label %else16, !dbg !76

then15:                                           ; preds = %merge13
  ret i64 -1, !dbg !77

else16:                                           ; preds = %merge13
  br label %merge17, !dbg !77

merge17:                                          ; preds = %else16
  %v18 = load i64, ptr %v, align 8, !dbg !78, !tbaa !6
  %mul = mul i64 %v18, 10, !dbg !78
  %sub = sub i64 %chr, 48, !dbg !78
  %add = add i64 %mul, %sub, !dbg !78
  store i64 %add, ptr %v, align 8, !dbg !78, !tbaa !6
  %i19 = load i64, ptr %i, align 8, !dbg !79, !tbaa !6
  %add20 = add i64 %i19, 1, !dbg !79
  store i64 %add20, ptr %i, align 8, !dbg !79, !tbaa !6
  br label %while.cond, !dbg !79
}

define i64 @HttpResponse.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %ok = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %ok, !dbg !75
}

define i64 @HttpResponse.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @HttpResponse.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !75
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %error_msg, !dbg !75
}

define i64 @HttpResponse.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @HttpResponse.__field_get_status_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !75
  %status_code = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %status_code, !dbg !75
}

define i64 @HttpResponse.__field_set_status_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @HttpResponse.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !75
  %body = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %body, !dbg !75
}

define i64 @HttpResponse.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @HttpResponse.__field_get_content_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !75
  %content_type = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %content_type, !dbg !75
}

define i64 @HttpResponse.__field_set_content_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @HttpResponse.__field_get_content_length(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !75
  %content_length = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %content_length, !dbg !75
}

define i64 @HttpResponse.__field_set_content_length(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @HttpResponse.__field_get_needs_eof(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !75
  %needs_eof = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %needs_eof, !dbg !75
}

define i64 @HttpResponse.__field_set_needs_eof(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !75
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @http_response_ok(i64 %0) !dbg !80 {
entry:
  %r = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %r, align 8, !dbg !75
  %r1 = load i64, ptr %r, align 8, !dbg !81, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %ok = load i64, ptr %field, align 8, !dbg !81
  ret i64 %ok, !dbg !81
}

define i64 @http_response_error_msg(i64 %0) !dbg !82 {
entry:
  %r = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %r, align 8, !dbg !81
  %r1 = load i64, ptr %r, align 8, !dbg !83, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !83
  %error_msg = load i64, ptr %field, align 8, !dbg !83
  ret i64 %error_msg, !dbg !83
}

define i64 @http_response_status_code(i64 %0) !dbg !84 {
entry:
  %r = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %r, align 8, !dbg !83
  %r1 = load i64, ptr %r, align 8, !dbg !85, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %status_code = load i64, ptr %field, align 8, !dbg !85
  ret i64 %status_code, !dbg !85
}

define i64 @http_response_body(i64 %0) !dbg !86 {
entry:
  %r = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %r, align 8, !dbg !85
  %r1 = load i64, ptr %r, align 8, !dbg !87, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !87
  %body = load i64, ptr %field, align 8, !dbg !87
  ret i64 %body, !dbg !87
}

define i64 @http_response_content_type(i64 %0) !dbg !88 {
entry:
  %r = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %r, align 8, !dbg !87
  %r1 = load i64, ptr %r, align 8, !dbg !89, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !89
  %content_type = load i64, ptr %field, align 8, !dbg !89
  ret i64 %content_type, !dbg !89
}

define i64 @http_response_content_length(i64 %0) !dbg !90 {
entry:
  %r = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %r, align 8, !dbg !89
  %r1 = load i64, ptr %r, align 8, !dbg !91, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !91
  %content_length = load i64, ptr %field, align 8, !dbg !91
  ret i64 %content_length, !dbg !91
}

define i64 @http_response_needs_eof(i64 %0) !dbg !92 {
entry:
  %r = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %r, align 8, !dbg !91
  %r1 = load i64, ptr %r, align 8, !dbg !93, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !93
  %needs_eof = load i64, ptr %field, align 8, !dbg !93
  ret i64 %needs_eof, !dbg !93
}

define internal i64 @http_err(i64 %0) !dbg !94 {
entry:
  %msg = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %msg, align 8, !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !95
  store i64 0, ptr %field, align 8, !dbg !95
  %msg1 = load i64, ptr %msg, align 8, !dbg !95, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !95
  store i64 %msg1, ptr %field2, align 8, !dbg !95
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !95
  store i64 0, ptr %field3, align 8, !dbg !95
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !95
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !95
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !95
  store i64 -1, ptr %field6, align 8, !dbg !95
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !95
  store i64 0, ptr %field7, align 8, !dbg !95
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !95
  ret i64 %struct.i64, !dbg !95
}

declare noalias ptr @malloc(i32)

define i64 @http_make_get_request(i64 %0, i64 %1) !dbg !96 {
entry:
  %host = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %host, align 8, !dbg !95
  %path = alloca i64, align 8, !dbg !95
  store i64 %1, ptr %path, align 8, !dbg !95
  %p = alloca i64, align 8, !dbg !100
  %path1 = load i64, ptr %path, align 8, !dbg !100, !tbaa !6
  store i64 %path1, ptr %p, align 8, !dbg !100, !tbaa !6
    #dbg_declare(ptr %p, !98, !DIExpression(), !101)
  %p2 = load i64, ptr %p, align 8, !dbg !100, !tbaa !6
  %call = call i64 @len(i64 %p2), !dbg !100
  %eq = icmp eq i64 %call, 0, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %p, align 8, !dbg !102, !tbaa !6
  br label %merge, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !102
  %s = alloca i64, align 8, !dbg !103
  %p3 = load i64, ptr %p, align 8, !dbg !103, !tbaa !6
  %call4 = call i64 @http_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %p3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !103
  store i64 %call4, ptr %s, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %s, !99, !DIExpression(), !104)
  %s5 = load i64, ptr %s, align 8, !dbg !105, !tbaa !6
  %host6 = load i64, ptr %host, align 8, !dbg !105, !tbaa !6
  %call7 = call i64 @http_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %host6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !105
  %call8 = call i64 @http_cat(i64 %s5, i64 %call7), !dbg !105
  store i64 %call8, ptr %s, align 8, !dbg !105, !tbaa !6
  %s9 = load i64, ptr %s, align 8, !dbg !106, !tbaa !6
  %call10 = call i64 @http_cat(i64 %s9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !106
  store i64 %call10, ptr %s, align 8, !dbg !106, !tbaa !6
  %s11 = load i64, ptr %s, align 8, !dbg !107, !tbaa !6
  %call12 = call i64 @http_cat(i64 %s11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !107
  store i64 %call12, ptr %s, align 8, !dbg !107, !tbaa !6
  %s13 = load i64, ptr %s, align 8, !dbg !108, !tbaa !6
  %call14 = call i64 @http_cat(i64 %s13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !108
  store i64 %call14, ptr %s, align 8, !dbg !108, !tbaa !6
  %s15 = load i64, ptr %s, align 8, !dbg !109, !tbaa !6
  %call16 = call i64 @http_cat(i64 %s15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !109
  store i64 %call16, ptr %s, align 8, !dbg !109, !tbaa !6
  %s17 = load i64, ptr %s, align 8, !dbg !110, !tbaa !6
  ret i64 %s17, !dbg !110
}

define internal i64 @http_parse_status_line(i64 %0) !dbg !111 {
entry:
  %line = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %line, align 8, !dbg !110
  %line1 = load i64, ptr %line, align 8, !dbg !119, !tbaa !6
  %call = call i64 @http_find_substring(i64 %line1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 0), !dbg !119
  %slash = alloca i64, align 8, !dbg !119
  store i64 %call, ptr %slash, align 8, !dbg !119
    #dbg_declare(ptr %slash, !113, !DIExpression(), !120)
  %ne = icmp ne i64 %call, 4, !dbg !119
  %ne.i64 = zext i1 %ne to i64, !dbg !119
  %cond = trunc i64 %ne.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  ret i64 -1, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !121, !tbaa !6
  %call3 = call i64 @slice(i64 %line2, i64 0, i64 4), !dbg !121
  %streq = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !121
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !121
  %strne = zext i1 %strne.cmp to i64, !dbg !121
  %cond4 = trunc i64 %strne to i1, !dbg !121
  br i1 %cond4, label %then5, label %else6, !dbg !121

then5:                                            ; preds = %merge
  ret i64 -1, !dbg !122

else6:                                            ; preds = %merge
  br label %merge7, !dbg !122

merge7:                                           ; preds = %else6
  %line8 = load i64, ptr %line, align 8, !dbg !123, !tbaa !6
  %call9 = call i64 @http_find_substring(i64 %line8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 0), !dbg !123
  %sp1 = alloca i64, align 8, !dbg !123
  store i64 %call9, ptr %sp1, align 8, !dbg !123
    #dbg_declare(ptr %sp1, !114, !DIExpression(), !124)
  %lt = icmp slt i64 %call9, 0, !dbg !123
  %lt.i64 = zext i1 %lt to i64, !dbg !123
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !123
  br i1 %cond10, label %then11, label %else12, !dbg !123

then11:                                           ; preds = %merge7
  ret i64 -1, !dbg !125

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !125

merge13:                                          ; preds = %else12
  %lt14 = icmp slt i64 %call9, 8, !dbg !125
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !125
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !125
  br i1 %cond16, label %then17, label %else18, !dbg !125

then17:                                           ; preds = %merge13
  ret i64 -1, !dbg !126

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !126

merge19:                                          ; preds = %else18
  %add = add i64 %call9, 1, !dbg !127
  %after = alloca i64, align 8, !dbg !127
  store i64 %add, ptr %after, align 8, !dbg !127
    #dbg_declare(ptr %after, !115, !DIExpression(), !128)
  %line20 = load i64, ptr %line, align 8, !dbg !127, !tbaa !6
  %call21 = call i64 @len(i64 %line20), !dbg !127
  %ge = icmp sge i64 %add, %call21, !dbg !127
  %ge.i64 = zext i1 %ge to i64, !dbg !127
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !127
  br i1 %cond22, label %then23, label %else24, !dbg !127

then23:                                           ; preds = %merge19
  ret i64 -1, !dbg !129

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !129

merge25:                                          ; preds = %else24
  %sp2 = alloca i64, align 8, !dbg !130
  %line26 = load i64, ptr %line, align 8, !dbg !130, !tbaa !6
  %call27 = call i64 @http_find_substring(i64 %line26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %add), !dbg !130
  store i64 %call27, ptr %sp2, align 8, !dbg !130, !tbaa !6
    #dbg_declare(ptr %sp2, !116, !DIExpression(), !131)
  %sp228 = load i64, ptr %sp2, align 8, !dbg !130, !tbaa !6
  %lt29 = icmp slt i64 %sp228, 0, !dbg !130
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !130
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !130
  br i1 %cond31, label %then32, label %else33, !dbg !130

then32:                                           ; preds = %merge25
  %line35 = load i64, ptr %line, align 8, !dbg !132, !tbaa !6
  %call36 = call i64 @len(i64 %line35), !dbg !132
  store i64 %call36, ptr %sp2, align 8, !dbg !132, !tbaa !6
  br label %merge34, !dbg !132

else33:                                           ; preds = %merge25
  br label %merge34, !dbg !132

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ %call36, %then32 ], [ 0, %else33 ], !dbg !132
  %line37 = load i64, ptr %line, align 8, !dbg !133, !tbaa !6
  %sp238 = load i64, ptr %sp2, align 8, !dbg !133, !tbaa !6
  %call39 = call i64 @slice(i64 %line37, i64 %add, i64 %sp238), !dbg !133
  %code_str = alloca i64, align 8, !dbg !133
  store i64 %call39, ptr %code_str, align 8, !dbg !133
    #dbg_declare(ptr %code_str, !117, !DIExpression(), !134)
  %call40 = call i64 @len(i64 %call39), !dbg !133
  %ne41 = icmp ne i64 %call40, 3, !dbg !133
  %ne.i6442 = zext i1 %ne41 to i64, !dbg !133
  %cond43 = trunc i64 %ne.i6442 to i1, !dbg !133
  br i1 %cond43, label %then44, label %else45, !dbg !133

then44:                                           ; preds = %merge34
  ret i64 -1, !dbg !135

else45:                                           ; preds = %merge34
  br label %merge46, !dbg !135

merge46:                                          ; preds = %else45
  %call47 = call i64 @http_parse_int_str(i64 %call39), !dbg !136
  %code = alloca i64, align 8, !dbg !136
  store i64 %call47, ptr %code, align 8, !dbg !136
    #dbg_declare(ptr %code, !118, !DIExpression(), !137)
  %lt48 = icmp slt i64 %call47, 0, !dbg !136
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !136
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !136
  br i1 %cond50, label %then51, label %else52, !dbg !136

then51:                                           ; preds = %merge46
  ret i64 -1, !dbg !138

else52:                                           ; preds = %merge46
  br label %merge53, !dbg !138

merge53:                                          ; preds = %else52
  ret i64 %call47, !dbg !139
}

define i64 @http_parse_response(i64 %0) !dbg !140 {
entry:
  %buf = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %buf, align 8, !dbg !139
  %buf1 = load i64, ptr %buf, align 8, !dbg !139, !tbaa !6
  %call = call i64 @len(i64 %buf1), !dbg !139
  %eq = icmp eq i64 %call, 0, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  %call2 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !162
  ret i64 %call2, !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %buf3 = load i64, ptr %buf, align 8, !dbg !163, !tbaa !6
  %call4 = call i64 @http_find_substring(i64 %buf3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 0), !dbg !163
  %sep = alloca i64, align 8, !dbg !163
  store i64 %call4, ptr %sep, align 8, !dbg !163
    #dbg_declare(ptr %sep, !142, !DIExpression(), !164)
  %lt = icmp slt i64 %call4, 0, !dbg !163
  %lt.i64 = zext i1 %lt to i64, !dbg !163
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !163
  br i1 %cond5, label %then6, label %else7, !dbg !163

then6:                                            ; preds = %merge
  %call9 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !165
  ret i64 %call9, !dbg !165

else7:                                            ; preds = %merge
  br label %merge8, !dbg !165

merge8:                                           ; preds = %else7
  %buf10 = load i64, ptr %buf, align 8, !dbg !166, !tbaa !6
  %call11 = call i64 @http_find_substring(i64 %buf10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 0), !dbg !166
  %eol = alloca i64, align 8, !dbg !166
  store i64 %call11, ptr %eol, align 8, !dbg !166
    #dbg_declare(ptr %eol, !143, !DIExpression(), !167)
  %lt12 = icmp slt i64 %call11, 0, !dbg !166
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !166
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !166
  br i1 %cond14, label %then15, label %else16, !dbg !166

then15:                                           ; preds = %merge8
  %call18 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !168
  ret i64 %call18, !dbg !168

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !168

merge17:                                          ; preds = %else16
  %gt = icmp sgt i64 %call11, %call4, !dbg !168
  %gt.i64 = zext i1 %gt to i64, !dbg !168
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !168
  br i1 %cond19, label %then20, label %else21, !dbg !168

then20:                                           ; preds = %merge17
  %call23 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !169
  ret i64 %call23, !dbg !169

else21:                                           ; preds = %merge17
  br label %merge22, !dbg !169

merge22:                                          ; preds = %else21
  %buf24 = load i64, ptr %buf, align 8, !dbg !170, !tbaa !6
  %call25 = call i64 @slice(i64 %buf24, i64 0, i64 %call11), !dbg !170
  %status_line = alloca i64, align 8, !dbg !170
  store i64 %call25, ptr %status_line, align 8, !dbg !170
    #dbg_declare(ptr %status_line, !144, !DIExpression(), !171)
  %call26 = call i64 @http_parse_status_line(i64 %call25), !dbg !172
  %code = alloca i64, align 8, !dbg !172
  store i64 %call26, ptr %code, align 8, !dbg !172
    #dbg_declare(ptr %code, !145, !DIExpression(), !173)
  %lt27 = icmp slt i64 %call26, 0, !dbg !172
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !172
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !172
  br i1 %cond29, label %then30, label %else31, !dbg !172

then30:                                           ; preds = %merge22
  %call33 = call i64 @http_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call25), !dbg !174
  %call34 = call i64 @http_err(i64 %call33), !dbg !174
  ret i64 %call34, !dbg !174

else31:                                           ; preds = %merge22
  br label %merge32, !dbg !174

merge32:                                          ; preds = %else31
  %content_length = alloca i64, align 8, !dbg !175
  store i64 -1, ptr %content_length, align 8, !dbg !175, !tbaa !6
    #dbg_declare(ptr %content_length, !146, !DIExpression(), !176)
  %content_type = alloca i64, align 8, !dbg !177
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %content_type, align 8, !dbg !177, !tbaa !6
    #dbg_declare(ptr %content_type, !147, !DIExpression(), !178)
  %line_start = alloca i64, align 8, !dbg !179
  %add = add i64 %call11, 2, !dbg !179
  store i64 %add, ptr %line_start, align 8, !dbg !179, !tbaa !6
    #dbg_declare(ptr %line_start, !148, !DIExpression(), !180)
  br label %while.cond, !dbg !181

while.cond:                                       ; preds = %merge76, %then60, %merge32
  %line_start35 = load i64, ptr %line_start, align 8, !dbg !181, !tbaa !6
  %lt36 = icmp slt i64 %line_start35, %call4, !dbg !181
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !181
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !181
  br i1 %cond38, label %while.body, label %while.end, !dbg !181

while.body:                                       ; preds = %while.cond
  %line_end = alloca i64, align 8, !dbg !182
  %buf39 = load i64, ptr %buf, align 8, !dbg !182, !tbaa !6
  %line_start40 = load i64, ptr %line_start, align 8, !dbg !182, !tbaa !6
  %call41 = call i64 @http_find_substring(i64 %buf39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %line_start40), !dbg !182
  store i64 %call41, ptr %line_end, align 8, !dbg !182, !tbaa !6
    #dbg_declare(ptr %line_end, !149, !DIExpression(), !183)
  %line_end42 = load i64, ptr %line_end, align 8, !dbg !182, !tbaa !6
  %lt43 = icmp slt i64 %line_end42, 0, !dbg !182
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !182
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !182
  br i1 %cond45, label %then46, label %else47, !dbg !182

while.end:                                        ; preds = %while.cond
  %add116 = add i64 %call4, 4, !dbg !184
  %body_start = alloca i64, align 8, !dbg !184
  store i64 %add116, ptr %body_start, align 8, !dbg !184
    #dbg_declare(ptr %body_start, !155, !DIExpression(), !185)
  %body = alloca i64, align 8, !dbg !186
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %body, align 8, !dbg !186, !tbaa !6
    #dbg_declare(ptr %body, !156, !DIExpression(), !187)
  %final_len = alloca i64, align 8, !dbg !188
  %content_length117 = load i64, ptr %content_length, align 8, !dbg !188, !tbaa !6
  store i64 %content_length117, ptr %final_len, align 8, !dbg !188, !tbaa !6
    #dbg_declare(ptr %final_len, !157, !DIExpression(), !189)
  %needs_eof = alloca i64, align 8, !dbg !190
  store i64 0, ptr %needs_eof, align 8, !dbg !190, !tbaa !6
    #dbg_declare(ptr %needs_eof, !158, !DIExpression(), !191)
  %content_length118 = load i64, ptr %content_length, align 8, !dbg !190, !tbaa !6
  %ge119 = icmp sge i64 %content_length118, 0, !dbg !190
  %ge.i64120 = zext i1 %ge119 to i64, !dbg !190
  %cond121 = trunc i64 %ge.i64120 to i1, !dbg !190
  br i1 %cond121, label %then122, label %else123, !dbg !190

then46:                                           ; preds = %while.body
  store i64 %call4, ptr %line_end, align 8, !dbg !192, !tbaa !6
  br label %merge48, !dbg !192

else47:                                           ; preds = %while.body
  br label %merge48, !dbg !192

merge48:                                          ; preds = %else47, %then46
  %ifval = phi i64 [ %call4, %then46 ], [ 0, %else47 ], !dbg !192
  %line_end49 = load i64, ptr %line_end, align 8, !dbg !192, !tbaa !6
  %gt50 = icmp sgt i64 %line_end49, %call4, !dbg !192
  %gt.i6451 = zext i1 %gt50 to i64, !dbg !192
  %cond52 = trunc i64 %gt.i6451 to i1, !dbg !192
  br i1 %cond52, label %then53, label %else54, !dbg !192

then53:                                           ; preds = %merge48
  store i64 %call4, ptr %line_end, align 8, !dbg !193, !tbaa !6
  br label %merge55, !dbg !193

else54:                                           ; preds = %merge48
  br label %merge55, !dbg !193

merge55:                                          ; preds = %else54, %then53
  %ifval56 = phi i64 [ %call4, %then53 ], [ 0, %else54 ], !dbg !193
  %line_end57 = load i64, ptr %line_end, align 8, !dbg !193, !tbaa !6
  %line_start58 = load i64, ptr %line_start, align 8, !dbg !193, !tbaa !6
  %le = icmp sle i64 %line_end57, %line_start58, !dbg !193
  %le.i64 = zext i1 %le to i64, !dbg !193
  %cond59 = trunc i64 %le.i64 to i1, !dbg !193
  br i1 %cond59, label %then60, label %else61, !dbg !193

then60:                                           ; preds = %merge55
  %line_end63 = load i64, ptr %line_end, align 8, !dbg !194, !tbaa !6
  %add64 = add i64 %line_end63, 2, !dbg !194
  store i64 %add64, ptr %line_start, align 8, !dbg !194, !tbaa !6
  br label %while.cond, !dbg !195

else61:                                           ; preds = %merge55
  br label %merge62, !dbg !195

merge62:                                          ; preds = %else61, %post.cont
  %ifval65 = phi i64 [ 0, %post.cont ], [ 0, %else61 ], !dbg !195
  %buf66 = load i64, ptr %buf, align 8, !dbg !196, !tbaa !6
  %line_start67 = load i64, ptr %line_start, align 8, !dbg !196, !tbaa !6
  %line_end68 = load i64, ptr %line_end, align 8, !dbg !196, !tbaa !6
  %call69 = call i64 @slice(i64 %buf66, i64 %line_start67, i64 %line_end68), !dbg !196
  %header = alloca i64, align 8, !dbg !196
  store i64 %call69, ptr %header, align 8, !dbg !196
    #dbg_declare(ptr %header, !150, !DIExpression(), !197)
  %call70 = call i64 @http_find_substring(i64 %call69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 0), !dbg !198
  %colon = alloca i64, align 8, !dbg !198
  store i64 %call70, ptr %colon, align 8, !dbg !198
    #dbg_declare(ptr %colon, !151, !DIExpression(), !199)
  %gt71 = icmp sgt i64 %call70, 0, !dbg !198
  %gt.i6472 = zext i1 %gt71 to i64, !dbg !198
  %cond73 = trunc i64 %gt.i6472 to i1, !dbg !198
  br i1 %cond73, label %then74, label %else75, !dbg !198

post.cont:                                        ; No predecessors!
  br label %merge62, !dbg !195

then74:                                           ; preds = %merge62
  %call77 = call i64 @slice(i64 %call69, i64 0, i64 %call70), !dbg !200
  %call78 = call i64 @http_trim(i64 %call77), !dbg !200
  %key = alloca i64, align 8, !dbg !200
  store i64 %call78, ptr %key, align 8, !dbg !200
    #dbg_declare(ptr %key, !152, !DIExpression(), !201)
  %add79 = add i64 %call70, 1, !dbg !202
  %call80 = call i64 @len(i64 %call69), !dbg !202
  %call81 = call i64 @slice(i64 %call69, i64 %add79, i64 %call80), !dbg !202
  %call82 = call i64 @http_trim(i64 %call81), !dbg !202
  %val = alloca i64, align 8, !dbg !202
  store i64 %call82, ptr %val, align 8, !dbg !202
    #dbg_declare(ptr %val, !153, !DIExpression(), !203)
  %call83 = call i64 @http_eq_ascii_ci(i64 %call78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !202
  %cond84 = trunc i64 %call83 to i1, !dbg !202
  br i1 %cond84, label %then85, label %else86, !dbg !202

else75:                                           ; preds = %merge62
  br label %merge76, !dbg !204

merge76:                                          ; preds = %else75, %merge105
  %ifval113 = phi i64 [ %ifval112, %merge105 ], [ 0, %else75 ], !dbg !204
  %line_end114 = load i64, ptr %line_end, align 8, !dbg !205, !tbaa !6
  %add115 = add i64 %line_end114, 2, !dbg !205
  store i64 %add115, ptr %line_start, align 8, !dbg !205, !tbaa !6
  br label %while.cond, !dbg !205

then85:                                           ; preds = %then74
  %call88 = call i64 @http_parse_int_str(i64 %call82), !dbg !206
  %cl = alloca i64, align 8, !dbg !206
  store i64 %call88, ptr %cl, align 8, !dbg !206
    #dbg_declare(ptr %cl, !154, !DIExpression(), !207)
  %ge = icmp sge i64 %call88, 0, !dbg !206
  %ge.i64 = zext i1 %ge to i64, !dbg !206
  %cond89 = trunc i64 %ge.i64 to i1, !dbg !206
  br i1 %cond89, label %then90, label %else91, !dbg !206

else86:                                           ; preds = %then74
  br label %merge87, !dbg !208

merge87:                                          ; preds = %else86, %merge92
  %ifval94 = phi i64 [ %ifval93, %merge92 ], [ 0, %else86 ], !dbg !208
  %call95 = call i64 @http_eq_ascii_ci(i64 %call78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !208
  %cond96 = trunc i64 %call95 to i1, !dbg !208
  br i1 %cond96, label %then97, label %else98, !dbg !208

then90:                                           ; preds = %then85
  store i64 %call88, ptr %content_length, align 8, !dbg !208, !tbaa !6
  br label %merge92, !dbg !208

else91:                                           ; preds = %then85
  br label %merge92, !dbg !208

merge92:                                          ; preds = %else91, %then90
  %ifval93 = phi i64 [ %call88, %then90 ], [ 0, %else91 ], !dbg !208
  br label %merge87, !dbg !208

then97:                                           ; preds = %merge87
  store i64 %call82, ptr %content_type, align 8, !dbg !209, !tbaa !6
  br label %merge99, !dbg !209

else98:                                           ; preds = %merge87
  br label %merge99, !dbg !209

merge99:                                          ; preds = %else98, %then97
  %ifval100 = phi i64 [ %call82, %then97 ], [ 0, %else98 ], !dbg !209
  %call101 = call i64 @http_eq_ascii_ci(i64 %call78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !209
  %cond102 = trunc i64 %call101 to i1, !dbg !209
  br i1 %cond102, label %then103, label %else104, !dbg !209

then103:                                          ; preds = %merge99
  %call106 = call i64 @http_substr_ci_contains(i64 %call82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !209
  %cond107 = trunc i64 %call106 to i1, !dbg !209
  br i1 %cond107, label %then108, label %else109, !dbg !209

else104:                                          ; preds = %merge99
  br label %merge105, !dbg !204

merge105:                                         ; preds = %else104, %merge110
  %ifval112 = phi i64 [ 0, %merge110 ], [ 0, %else104 ], !dbg !204
  br label %merge76, !dbg !204

then108:                                          ; preds = %then103
  %call111 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !204
  ret i64 %call111, !dbg !204

else109:                                          ; preds = %then103
  br label %merge110, !dbg !204

merge110:                                         ; preds = %else109
  br label %merge105, !dbg !204

then122:                                          ; preds = %while.end
  %buf125 = load i64, ptr %buf, align 8, !dbg !210, !tbaa !6
  %call126 = call i64 @len(i64 %buf125), !dbg !210
  %sub = sub i64 %call126, %add116, !dbg !210
  %have = alloca i64, align 8, !dbg !210
  store i64 %sub, ptr %have, align 8, !dbg !210
    #dbg_declare(ptr %have, !159, !DIExpression(), !211)
  %content_length127 = load i64, ptr %content_length, align 8, !dbg !210, !tbaa !6
  %lt128 = icmp slt i64 %sub, %content_length127, !dbg !210
  %lt.i64129 = zext i1 %lt128 to i64, !dbg !210
  %cond130 = trunc i64 %lt.i64129 to i1, !dbg !210
  br i1 %cond130, label %then131, label %else132, !dbg !210

else123:                                          ; preds = %while.end
  %buf139 = load i64, ptr %buf, align 8, !dbg !212, !tbaa !6
  %call140 = call i64 @len(i64 %buf139), !dbg !212
  %lt141 = icmp slt i64 %add116, %call140, !dbg !212
  %lt.i64142 = zext i1 %lt141 to i64, !dbg !212
  %cond143 = trunc i64 %lt.i64142 to i1, !dbg !212
  br i1 %cond143, label %then144, label %else145, !dbg !212

merge124:                                         ; preds = %merge146, %merge133
  %ifval154 = phi i64 [ %call138, %merge133 ], [ 1, %merge146 ], !dbg !213
  %ok_flag = alloca i64, align 8, !dbg !214
  store i64 0, ptr %ok_flag, align 8, !dbg !214, !tbaa !6
    #dbg_declare(ptr %ok_flag, !160, !DIExpression(), !215)
  %ge155 = icmp sge i64 %call26, 200, !dbg !214
  %ge.i64156 = zext i1 %ge155 to i64, !dbg !214
  %cond157 = trunc i64 %ge.i64156 to i1, !dbg !214
  br i1 %cond157, label %then158, label %else159, !dbg !214

then131:                                          ; preds = %then122
  %call134 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !216
  ret i64 %call134, !dbg !216

else132:                                          ; preds = %then122
  br label %merge133, !dbg !216

merge133:                                         ; preds = %else132
  %buf135 = load i64, ptr %buf, align 8, !dbg !212, !tbaa !6
  %content_length136 = load i64, ptr %content_length, align 8, !dbg !212, !tbaa !6
  %add137 = add i64 %add116, %content_length136, !dbg !212
  %call138 = call i64 @slice(i64 %buf135, i64 %add116, i64 %add137), !dbg !212
  store i64 %call138, ptr %body, align 8, !dbg !212, !tbaa !6
  br label %merge124, !dbg !212

then144:                                          ; preds = %else123
  %buf147 = load i64, ptr %buf, align 8, !dbg !217, !tbaa !6
  %buf148 = load i64, ptr %buf, align 8, !dbg !217, !tbaa !6
  %call149 = call i64 @len(i64 %buf148), !dbg !217
  %call150 = call i64 @slice(i64 %buf147, i64 %add116, i64 %call149), !dbg !217
  store i64 %call150, ptr %body, align 8, !dbg !217, !tbaa !6
  br label %merge146, !dbg !217

else145:                                          ; preds = %else123
  br label %merge146, !dbg !217

merge146:                                         ; preds = %else145, %then144
  %ifval151 = phi i64 [ %call150, %then144 ], [ 0, %else145 ], !dbg !217
  %body152 = load i64, ptr %body, align 8, !dbg !218, !tbaa !6
  %call153 = call i64 @len(i64 %body152), !dbg !218
  store i64 %call153, ptr %final_len, align 8, !dbg !218, !tbaa !6
  store i64 1, ptr %needs_eof, align 8, !dbg !213, !tbaa !6
  br label %merge124, !dbg !213

then158:                                          ; preds = %merge124
  %le161 = icmp sle i64 %call26, 299, !dbg !214
  %le.i64162 = zext i1 %le161 to i64, !dbg !214
  %cond163 = trunc i64 %le.i64162 to i1, !dbg !214
  br i1 %cond163, label %then164, label %else165, !dbg !214

else159:                                          ; preds = %merge124
  br label %merge160, !dbg !219

merge160:                                         ; preds = %else159, %merge166
  %ifval168 = phi i64 [ %ifval167, %merge166 ], [ 0, %else159 ], !dbg !219
  %err_msg = alloca i64, align 8, !dbg !220
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %err_msg, align 8, !dbg !220, !tbaa !6
    #dbg_declare(ptr %err_msg, !161, !DIExpression(), !221)
  %ok_flag169 = load i64, ptr %ok_flag, align 8, !dbg !220, !tbaa !6
  %not.cmp = icmp eq i64 %ok_flag169, 0, !dbg !220
  %not = zext i1 %not.cmp to i64, !dbg !220
  %cond170 = trunc i64 %not to i1, !dbg !220
  br i1 %cond170, label %then171, label %else172, !dbg !220

then164:                                          ; preds = %then158
  store i64 1, ptr %ok_flag, align 8, !dbg !219, !tbaa !6
  br label %merge166, !dbg !219

else165:                                          ; preds = %then158
  br label %merge166, !dbg !219

merge166:                                         ; preds = %else165, %then164
  %ifval167 = phi i64 [ 1, %then164 ], [ 0, %else165 ], !dbg !219
  br label %merge160, !dbg !219

then171:                                          ; preds = %merge160
  %call174 = call i64 @__vela_i64_to_string(i64 %call26), !dbg !222
  %call175 = call i64 @http_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call174), !dbg !222
  store i64 %call175, ptr %err_msg, align 8, !dbg !222, !tbaa !6
  br label %merge173, !dbg !222

else172:                                          ; preds = %merge160
  br label %merge173, !dbg !222

merge173:                                         ; preds = %else172, %then171
  %ifval176 = phi i64 [ %call175, %then171 ], [ 0, %else172 ], !dbg !222
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %ok_flag177 = load i64, ptr %ok_flag, align 8, !dbg !223, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !223
  store i64 %ok_flag177, ptr %field, align 8, !dbg !223
  %err_msg178 = load i64, ptr %err_msg, align 8, !dbg !223, !tbaa !6
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !223
  store i64 %err_msg178, ptr %field179, align 8, !dbg !223
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !223
  store i64 %call26, ptr %field180, align 8, !dbg !223
  %body181 = load i64, ptr %body, align 8, !dbg !223, !tbaa !6
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !223
  store i64 %body181, ptr %field182, align 8, !dbg !223
  %content_type183 = load i64, ptr %content_type, align 8, !dbg !223, !tbaa !6
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !223
  store i64 %content_type183, ptr %field184, align 8, !dbg !223
  %final_len185 = load i64, ptr %final_len, align 8, !dbg !223, !tbaa !6
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !223
  store i64 %final_len185, ptr %field186, align 8, !dbg !223
  %needs_eof187 = load i64, ptr %needs_eof, align 8, !dbg !223, !tbaa !6
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !223
  store i64 %needs_eof187, ptr %field188, align 8, !dbg !223
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !223
  ret i64 %struct.i64, !dbg !223
}

define internal i64 @http_substr_ci_contains(i64 %0, i64 %1) !dbg !224 {
entry:
  %haystack = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %haystack, align 8, !dbg !223
  %needle = alloca i64, align 8, !dbg !223
  store i64 %1, ptr %needle, align 8, !dbg !223
  %needle1 = load i64, ptr %needle, align 8, !dbg !223, !tbaa !6
  %call = call i64 @len(i64 %needle1), !dbg !223
  %eq = icmp eq i64 %call, 0, !dbg !223
  %eq.i64 = zext i1 %eq to i64, !dbg !223
  %cond = trunc i64 %eq.i64 to i1, !dbg !223
  br i1 %cond, label %then, label %else, !dbg !223

then:                                             ; preds = %entry
  ret i64 1, !dbg !228

else:                                             ; preds = %entry
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !228, !tbaa !6
  %call3 = call i64 @len(i64 %haystack2), !dbg !228
  %needle4 = load i64, ptr %needle, align 8, !dbg !228, !tbaa !6
  %call5 = call i64 @len(i64 %needle4), !dbg !228
  %lt = icmp slt i64 %call3, %call5, !dbg !228
  %lt.i64 = zext i1 %lt to i64, !dbg !228
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !228
  br i1 %cond6, label %then7, label %else8, !dbg !228

then7:                                            ; preds = %merge
  ret i64 0, !dbg !229

else8:                                            ; preds = %merge
  br label %merge9, !dbg !229

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !230
  store i64 0, ptr %i, align 8, !dbg !230, !tbaa !6
    #dbg_declare(ptr %i, !226, !DIExpression(), !231)
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !232, !tbaa !6
  %call11 = call i64 @len(i64 %haystack10), !dbg !232
  %needle12 = load i64, ptr %needle, align 8, !dbg !232, !tbaa !6
  %call13 = call i64 @len(i64 %needle12), !dbg !232
  %sub = sub i64 %call11, %call13, !dbg !232
  %add = add i64 %sub, 1, !dbg !232
  %limit = alloca i64, align 8, !dbg !232
  store i64 %add, ptr %limit, align 8, !dbg !232
    #dbg_declare(ptr %limit, !227, !DIExpression(), !233)
  br label %while.cond, !dbg !234

while.cond:                                       ; preds = %merge30, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !234, !tbaa !6
  %lt15 = icmp slt i64 %i14, %add, !dbg !234
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !234
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !234
  br i1 %cond17, label %while.body, label %while.end, !dbg !234

while.body:                                       ; preds = %while.cond
  %haystack18 = load i64, ptr %haystack, align 8, !dbg !234, !tbaa !6
  %i19 = load i64, ptr %i, align 8, !dbg !234, !tbaa !6
  %i20 = load i64, ptr %i, align 8, !dbg !234, !tbaa !6
  %needle21 = load i64, ptr %needle, align 8, !dbg !234, !tbaa !6
  %call22 = call i64 @len(i64 %needle21), !dbg !234
  %add23 = add i64 %i20, %call22, !dbg !234
  %call24 = call i64 @slice(i64 %haystack18, i64 %i19, i64 %add23), !dbg !234
  %needle25 = load i64, ptr %needle, align 8, !dbg !234, !tbaa !6
  %call26 = call i64 @http_eq_ascii_ci(i64 %call24, i64 %needle25), !dbg !234
  %cond27 = trunc i64 %call26 to i1, !dbg !234
  br i1 %cond27, label %then28, label %else29, !dbg !234

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !235

then28:                                           ; preds = %while.body
  ret i64 1, !dbg !236

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !236

merge30:                                          ; preds = %else29
  %i31 = load i64, ptr %i, align 8, !dbg !237, !tbaa !6
  %add32 = add i64 %i31, 1, !dbg !237
  store i64 %add32, ptr %i, align 8, !dbg !237, !tbaa !6
  br label %while.cond, !dbg !237
}

define internal i64 @http_resolve_host(i64 %0) !dbg !238 {
entry:
  %host = alloca i64, align 8, !dbg !235
  store i64 %0, ptr %host, align 8, !dbg !235
  %host1 = load i64, ptr %host, align 8, !dbg !235, !tbaa !6
  %streq = call i64 @str_eq(i64 %host1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !235
  %cond = trunc i64 %streq to i1, !dbg !235
  br i1 %cond, label %then, label %else, !dbg !235

then:                                             ; preds = %entry
  %call = call i64 @net_inaddr_loopback(), !dbg !239
  ret i64 %call, !dbg !239

else:                                             ; preds = %entry
  br label %merge, !dbg !239

merge:                                            ; preds = %else
  %host2 = load i64, ptr %host, align 8, !dbg !239, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %host2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !239
  %cond4 = trunc i64 %streq3 to i1, !dbg !239
  br i1 %cond4, label %then5, label %else6, !dbg !239

then5:                                            ; preds = %merge
  %call8 = call i64 @net_inaddr_loopback(), !dbg !240
  ret i64 %call8, !dbg !240

else6:                                            ; preds = %merge
  br label %merge7, !dbg !240

merge7:                                           ; preds = %else6
  %host9 = load i64, ptr %host, align 8, !dbg !240, !tbaa !6
  %call10 = call i64 @net_validate_ipv4(i64 %host9), !dbg !240
  %cond11 = trunc i64 %call10 to i1, !dbg !240
  br i1 %cond11, label %then12, label %else13, !dbg !240

then12:                                           ; preds = %merge7
  %host15 = load i64, ptr %host, align 8, !dbg !241, !tbaa !6
  %call16 = call i64 @net_ipv4_to_u32(i64 %host15), !dbg !241
  ret i64 %call16, !dbg !241

else13:                                           ; preds = %merge7
  br label %merge14, !dbg !241

merge14:                                          ; preds = %else13
  ret i64 -1, !dbg !242
}

define internal i64 @http_send_all(i64 %0, i64 %1) !dbg !243 {
entry:
  %fd = alloca i64, align 8, !dbg !242
  store i64 %0, ptr %fd, align 8, !dbg !242
  %payload = alloca i64, align 8, !dbg !242
  store i64 %1, ptr %payload, align 8, !dbg !242
  %sent = alloca i64, align 8, !dbg !250
  store i64 0, ptr %sent, align 8, !dbg !250, !tbaa !6
    #dbg_declare(ptr %sent, !245, !DIExpression(), !251)
  %payload1 = load i64, ptr %payload, align 8, !dbg !252, !tbaa !6
  %call = call i64 @len(i64 %payload1), !dbg !252
  %total = alloca i64, align 8, !dbg !252
  store i64 %call, ptr %total, align 8, !dbg !252
    #dbg_declare(ptr %total, !246, !DIExpression(), !253)
  %attempts = alloca i64, align 8, !dbg !254
  store i64 0, ptr %attempts, align 8, !dbg !254, !tbaa !6
    #dbg_declare(ptr %attempts, !247, !DIExpression(), !255)
  br label %while.cond, !dbg !256

while.cond:                                       ; preds = %merge16, %entry
  %sent2 = load i64, ptr %sent, align 8, !dbg !256, !tbaa !6
  %lt = icmp slt i64 %sent2, %call, !dbg !256
  %lt.i64 = zext i1 %lt to i64, !dbg !256
  %cond = trunc i64 %lt.i64 to i1, !dbg !256
  br i1 %cond, label %while.body, label %while.end, !dbg !256

while.body:                                       ; preds = %while.cond
  %payload3 = load i64, ptr %payload, align 8, !dbg !257, !tbaa !6
  %sent4 = load i64, ptr %sent, align 8, !dbg !257, !tbaa !6
  %call5 = call i64 @slice(i64 %payload3, i64 %sent4, i64 %call), !dbg !257
  %remaining = alloca i64, align 8, !dbg !257
  store i64 %call5, ptr %remaining, align 8, !dbg !257
    #dbg_declare(ptr %remaining, !248, !DIExpression(), !258)
  %fd6 = load i64, ptr %fd, align 8, !dbg !259, !tbaa !6
  %call7 = call i64 @tcp_send_str(i64 %fd6, i64 %call5), !dbg !259
  %n = alloca i64, align 8, !dbg !259
  store i64 %call7, ptr %n, align 8, !dbg !259
    #dbg_declare(ptr %n, !249, !DIExpression(), !260)
  %le = icmp sle i64 %call7, 0, !dbg !259
  %le.i64 = zext i1 %le to i64, !dbg !259
  %cond8 = trunc i64 %le.i64 to i1, !dbg !259
  br i1 %cond8, label %then, label %else, !dbg !259

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !261

then:                                             ; preds = %while.body
  ret i64 0, !dbg !262

else:                                             ; preds = %while.body
  br label %merge, !dbg !262

merge:                                            ; preds = %else
  %sent9 = load i64, ptr %sent, align 8, !dbg !263, !tbaa !6
  %add = add i64 %sent9, %call7, !dbg !263
  store i64 %add, ptr %sent, align 8, !dbg !263, !tbaa !6
  %attempts10 = load i64, ptr %attempts, align 8, !dbg !264, !tbaa !6
  %add11 = add i64 %attempts10, 1, !dbg !264
  store i64 %add11, ptr %attempts, align 8, !dbg !264, !tbaa !6
  %attempts12 = load i64, ptr %attempts, align 8, !dbg !264, !tbaa !6
  %gt = icmp sgt i64 %attempts12, 65536, !dbg !264
  %gt.i64 = zext i1 %gt to i64, !dbg !264
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !264
  br i1 %cond13, label %then14, label %else15, !dbg !264

then14:                                           ; preds = %merge
  ret i64 0, !dbg !265

else15:                                           ; preds = %merge
  br label %merge16, !dbg !265

merge16:                                          ; preds = %else15
  br label %while.cond, !dbg !265
}

define internal i64 @http_drain(i64 %0) !dbg !266 {
entry:
  %fd = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %fd, align 8, !dbg !261
  %buf = alloca i64, align 8, !dbg !272
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !272, !tbaa !6
    #dbg_declare(ptr %buf, !268, !DIExpression(), !273)
  %loops = alloca i64, align 8, !dbg !274
  store i64 0, ptr %loops, align 8, !dbg !274, !tbaa !6
    #dbg_declare(ptr %loops, !269, !DIExpression(), !275)
  br label %while.cond, !dbg !276

while.cond:                                       ; preds = %merge38, %entry
  %loops1 = load i64, ptr %loops, align 8, !dbg !276, !tbaa !6
  %lt = icmp slt i64 %loops1, 65536, !dbg !276
  %lt.i64 = zext i1 %lt to i64, !dbg !276
  %cond = trunc i64 %lt.i64 to i1, !dbg !276
  br i1 %cond, label %while.body, label %while.end, !dbg !276

while.body:                                       ; preds = %while.cond
  %buf2 = load i64, ptr %buf, align 8, !dbg !277, !tbaa !6
  %call = call i64 @http_parse_response(i64 %buf2), !dbg !277
  %probe = alloca i64, align 8, !dbg !277
  store i64 %call, ptr %probe, align 8, !dbg !277
    #dbg_declare(ptr %probe, !270, !DIExpression(), !278)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !277
  %ok = load i64, ptr %field, align 8, !dbg !277
  %not.cmp = icmp eq i64 %ok, 0, !dbg !277
  %not = zext i1 %not.cmp to i64, !dbg !277
  %and.l = trunc i64 %not to i1, !dbg !277
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !277

while.end:                                        ; preds = %while.cond
  %call53 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !279
  ret i64 %call53, !dbg !279

and.rhs:                                          ; preds = %while.body
  %s.ptr3 = inttoptr i64 %call to ptr, !dbg !277
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !277
  %needs_eof = load i64, ptr %field4, align 8, !dbg !277
  %not.cmp5 = icmp eq i64 %needs_eof, 0, !dbg !277
  %not6 = zext i1 %not.cmp5 to i64, !dbg !277
  %and.r = trunc i64 %not6 to i1, !dbg !277
  br label %and.merge, !dbg !277

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %not6, %and.rhs ], !dbg !277
  %and.l7 = trunc i64 %and to i1, !dbg !277
  br i1 %and.l7, label %and.rhs8, label %and.merge9, !dbg !277

and.rhs8:                                         ; preds = %and.merge
  %s.ptr10 = inttoptr i64 %call to ptr, !dbg !277
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !277
  %error_msg = load i64, ptr %field11, align 8, !dbg !277
  %streq = call i64 @str_eq(i64 %error_msg, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !277
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !277
  %strne = zext i1 %strne.cmp to i64, !dbg !277
  %and.r12 = trunc i64 %strne to i1, !dbg !277
  br label %and.merge9, !dbg !277

and.merge9:                                       ; preds = %and.rhs8, %and.merge
  %and13 = phi i64 [ 0, %and.merge ], [ %strne, %and.rhs8 ], !dbg !277
  %cond14 = trunc i64 %and13 to i1, !dbg !277
  br i1 %cond14, label %then, label %else, !dbg !277

then:                                             ; preds = %and.merge9
  ret i64 %call, !dbg !280

else:                                             ; preds = %and.merge9
  br label %merge, !dbg !280

merge:                                            ; preds = %else
  %s.ptr15 = inttoptr i64 %call to ptr, !dbg !280
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !280
  %ok17 = load i64, ptr %field16, align 8, !dbg !280
  %and.l18 = trunc i64 %ok17 to i1, !dbg !280
  br i1 %and.l18, label %and.rhs19, label %and.merge20, !dbg !280

and.rhs19:                                        ; preds = %merge
  %s.ptr21 = inttoptr i64 %call to ptr, !dbg !280
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 6, !dbg !280
  %needs_eof23 = load i64, ptr %field22, align 8, !dbg !280
  %not.cmp24 = icmp eq i64 %needs_eof23, 0, !dbg !280
  %not25 = zext i1 %not.cmp24 to i64, !dbg !280
  %and.r26 = trunc i64 %not25 to i1, !dbg !280
  br label %and.merge20, !dbg !280

and.merge20:                                      ; preds = %and.rhs19, %merge
  %and27 = phi i64 [ 0, %merge ], [ %not25, %and.rhs19 ], !dbg !280
  %cond28 = trunc i64 %and27 to i1, !dbg !280
  br i1 %cond28, label %then29, label %else30, !dbg !280

then29:                                           ; preds = %and.merge20
  ret i64 %call, !dbg !281

else30:                                           ; preds = %and.merge20
  br label %merge31, !dbg !281

merge31:                                          ; preds = %else30
  %fd32 = load i64, ptr %fd, align 8, !dbg !282, !tbaa !6
  %call33 = call i64 @tcp_recv_str(i64 %fd32, i64 65536), !dbg !282
  %chunk = alloca i64, align 8, !dbg !282
  store i64 %call33, ptr %chunk, align 8, !dbg !282
    #dbg_declare(ptr %chunk, !271, !DIExpression(), !283)
  %call34 = call i64 @len(i64 %call33), !dbg !282
  %eq = icmp eq i64 %call34, 0, !dbg !282
  %eq.i64 = zext i1 %eq to i64, !dbg !282
  %cond35 = trunc i64 %eq.i64 to i1, !dbg !282
  br i1 %cond35, label %then36, label %else37, !dbg !282

then36:                                           ; preds = %merge31
  %buf39 = load i64, ptr %buf, align 8, !dbg !282, !tbaa !6
  %call40 = call i64 @len(i64 %buf39), !dbg !282
  %eq41 = icmp eq i64 %call40, 0, !dbg !282
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !282
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !282
  br i1 %cond43, label %then44, label %else45, !dbg !282

else37:                                           ; preds = %merge31
  br label %merge38, !dbg !284

merge38:                                          ; preds = %else37
  %buf50 = load i64, ptr %buf, align 8, !dbg !285, !tbaa !6
  %call51 = call i64 @http_cat(i64 %buf50, i64 %call33), !dbg !285
  store i64 %call51, ptr %buf, align 8, !dbg !285, !tbaa !6
  %loops52 = load i64, ptr %loops, align 8, !dbg !286, !tbaa !6
  %add = add i64 %loops52, 1, !dbg !286
  store i64 %add, ptr %loops, align 8, !dbg !286, !tbaa !6
  br label %while.cond, !dbg !286

then44:                                           ; preds = %then36
  %call47 = call i64 @http_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !287
  ret i64 %call47, !dbg !287

else45:                                           ; preds = %then36
  br label %merge46, !dbg !287

merge46:                                          ; preds = %else45
  %buf48 = load i64, ptr %buf, align 8, !dbg !284, !tbaa !6
  %call49 = call i64 @http_parse_response(i64 %buf48), !dbg !284
  ret i64 %call49, !dbg !284
}

define i64 @http_get(i64 %0) !dbg !288 {
entry:
  %url = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %url, align 8, !dbg !279
  %url1 = load i64, ptr %url, align 8, !dbg !298, !tbaa !6
  %call = call i64 @net_url_scheme(i64 %url1), !dbg !298
  %scheme = alloca i64, align 8, !dbg !298
  store i64 %call, ptr %scheme, align 8, !dbg !298
    #dbg_declare(ptr %scheme, !290, !DIExpression(), !299)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !298
  %cond = trunc i64 %streq to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %entry
  %url2 = load i64, ptr %url, align 8, !dbg !300, !tbaa !6
  %call3 = call i64 @http_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %url2), !dbg !300
  %call4 = call i64 @http_err(i64 %call3), !dbg !300
  ret i64 %call4, !dbg !300

else:                                             ; preds = %entry
  br label %merge, !dbg !300

merge:                                            ; preds = %else
  %streq5 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !300
  %strne.cmp = icmp eq i64 %streq5, 0, !dbg !300
  %strne = zext i1 %strne.cmp to i64, !dbg !300
  %cond6 = trunc i64 %strne to i1, !dbg !300
  br i1 %cond6, label %then7, label %else8, !dbg !300

then7:                                            ; preds = %merge
  %call10 = call i64 @http_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !301
  %call11 = call i64 @http_err(i64 %call10), !dbg !301
  ret i64 %call11, !dbg !301

else8:                                            ; preds = %merge
  br label %merge9, !dbg !301

merge9:                                           ; preds = %else8
  %url12 = load i64, ptr %url, align 8, !dbg !302, !tbaa !6
  %call13 = call i64 @net_url_host(i64 %url12), !dbg !302
  %host = alloca i64, align 8, !dbg !302
  store i64 %call13, ptr %host, align 8, !dbg !302
    #dbg_declare(ptr %host, !291, !DIExpression(), !303)
  %call14 = call i64 @len(i64 %call13), !dbg !302
  %eq = icmp eq i64 %call14, 0, !dbg !302
  %eq.i64 = zext i1 %eq to i64, !dbg !302
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !302
  br i1 %cond15, label %then16, label %else17, !dbg !302

then16:                                           ; preds = %merge9
  %url19 = load i64, ptr %url, align 8, !dbg !304, !tbaa !6
  %call20 = call i64 @http_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %url19), !dbg !304
  %call21 = call i64 @http_err(i64 %call20), !dbg !304
  ret i64 %call21, !dbg !304

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !304

merge18:                                          ; preds = %else17
  %port = alloca i64, align 8, !dbg !305
  %url22 = load i64, ptr %url, align 8, !dbg !305, !tbaa !6
  %call23 = call i64 @net_url_port(i64 %url22), !dbg !305
  store i64 %call23, ptr %port, align 8, !dbg !305, !tbaa !6
    #dbg_declare(ptr %port, !292, !DIExpression(), !306)
  %port24 = load i64, ptr %port, align 8, !dbg !305, !tbaa !6
  %le = icmp sle i64 %port24, 0, !dbg !305
  %le.i64 = zext i1 %le to i64, !dbg !305
  %cond25 = trunc i64 %le.i64 to i1, !dbg !305
  br i1 %cond25, label %then26, label %else27, !dbg !305

then26:                                           ; preds = %merge18
  store i64 80, ptr %port, align 8, !dbg !307, !tbaa !6
  br label %merge28, !dbg !307

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !307

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ 80, %then26 ], [ 0, %else27 ], !dbg !307
  %url29 = load i64, ptr %url, align 8, !dbg !308, !tbaa !6
  %call30 = call i64 @net_url_path(i64 %url29), !dbg !308
  %path = alloca i64, align 8, !dbg !308
  store i64 %call30, ptr %path, align 8, !dbg !308
    #dbg_declare(ptr %path, !293, !DIExpression(), !309)
  %call31 = call i64 @http_resolve_host(i64 %call13), !dbg !310
  %ip = alloca i64, align 8, !dbg !310
  store i64 %call31, ptr %ip, align 8, !dbg !310
    #dbg_declare(ptr %ip, !294, !DIExpression(), !311)
  %lt = icmp slt i64 %call31, 0, !dbg !310
  %lt.i64 = zext i1 %lt to i64, !dbg !310
  %cond32 = trunc i64 %lt.i64 to i1, !dbg !310
  br i1 %cond32, label %then33, label %else34, !dbg !310

then33:                                           ; preds = %merge28
  %call36 = call i64 @http_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [81 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %call13), !dbg !312
  %call37 = call i64 @http_err(i64 %call36), !dbg !312
  ret i64 %call37, !dbg !312

else34:                                           ; preds = %merge28
  br label %merge35, !dbg !312

merge35:                                          ; preds = %else34
  %port38 = load i64, ptr %port, align 8, !dbg !313, !tbaa !6
  %call39 = call i64 @tcp_connect(i64 %call31, i64 %port38), !dbg !313
  %fd = alloca i64, align 8, !dbg !313
  store i64 %call39, ptr %fd, align 8, !dbg !313
    #dbg_declare(ptr %fd, !295, !DIExpression(), !314)
  %le40 = icmp sle i64 %call39, 0, !dbg !313
  %le.i6441 = zext i1 %le40 to i64, !dbg !313
  %cond42 = trunc i64 %le.i6441 to i1, !dbg !313
  br i1 %cond42, label %then43, label %else44, !dbg !313

then43:                                           ; preds = %merge35
  %port46 = load i64, ptr %port, align 8, !dbg !315, !tbaa !6
  %call47 = call i64 @__vela_i64_to_string(i64 %port46), !dbg !315
  %call48 = call i64 @http_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %call47), !dbg !315
  %call49 = call i64 @http_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call13, i64 %call48), !dbg !315
  %call50 = call i64 @http_err(i64 %call49), !dbg !315
  ret i64 %call50, !dbg !315

else44:                                           ; preds = %merge35
  br label %merge45, !dbg !315

merge45:                                          ; preds = %else44
  %call51 = call i64 @http_make_get_request(i64 %call13, i64 %call30), !dbg !316
  %req = alloca i64, align 8, !dbg !316
  store i64 %call51, ptr %req, align 8, !dbg !316
    #dbg_declare(ptr %req, !296, !DIExpression(), !317)
  %call52 = call i64 @http_send_all(i64 %call39, i64 %call51), !dbg !316
  %not.cmp = icmp eq i64 %call52, 0, !dbg !316
  %not = zext i1 %not.cmp to i64, !dbg !316
  %cond53 = trunc i64 %not to i1, !dbg !316
  br i1 %cond53, label %then54, label %else55, !dbg !316

then54:                                           ; preds = %merge45
  %call57 = call i64 @tcp_close_now(i64 %call39), !dbg !316
  %url58 = load i64, ptr %url, align 8, !dbg !318, !tbaa !6
  %call59 = call i64 @http_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %url58), !dbg !318
  %call60 = call i64 @http_err(i64 %call59), !dbg !318
  ret i64 %call60, !dbg !318

else55:                                           ; preds = %merge45
  br label %merge56, !dbg !318

merge56:                                          ; preds = %else55
  %call61 = call i64 @http_drain(i64 %call39), !dbg !319
  %resp = alloca i64, align 8, !dbg !319
  store i64 %call61, ptr %resp, align 8, !dbg !319
    #dbg_declare(ptr %resp, !297, !DIExpression(), !320)
  %call62 = call i64 @tcp_close(i64 %call39), !dbg !319
  ret i64 %call61, !dbg !321
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/http_client.vl", directory: ".")
!2 = distinct !DISubprogram(name: "http_cat", linkageName: "http_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 58, column: 44, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "http_cat3", linkageName: "http_cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 60, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "http_to_lower", linkageName: "http_to_lower", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 65, column: 22, scope: !12)
!14 = !DILocation(line: 67, column: 5, scope: !12)
!15 = distinct !DISubprogram(name: "http_eq_ascii_ci", linkageName: "http_eq_ascii_ci", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "i", scope: !15, file: !1, line: 72, type: !18)
!18 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!19 = !DILocation(line: 71, column: 29, scope: !15)
!20 = !DILocation(line: 72, column: 5, scope: !15)
!21 = !DILocation(line: 72, scope: !15)
!22 = !DILocation(line: 73, column: 5, scope: !15)
!23 = !DILocation(line: 77, column: 5, scope: !15)
!24 = !DILocation(line: 74, column: 57, scope: !15)
!25 = !DILocation(line: 75, column: 11, scope: !15)
!26 = distinct !DISubprogram(name: "http_find_substring", linkageName: "http_find_substring", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29, !30}
!28 = !DILocalVariable(name: "nlen", scope: !26, file: !1, line: 81, type: !18)
!29 = !DILocalVariable(name: "i", scope: !26, file: !1, line: 84, type: !18)
!30 = !DILocalVariable(name: "limit", scope: !26, file: !1, line: 85, type: !18)
!31 = !DILocation(line: 81, column: 5, scope: !26)
!32 = !DILocation(line: 81, scope: !26)
!33 = !DILocation(line: 82, column: 20, scope: !26)
!34 = !DILocation(line: 83, column: 25, scope: !26)
!35 = !DILocation(line: 84, column: 5, scope: !26)
!36 = !DILocation(line: 84, scope: !26)
!37 = !DILocation(line: 85, column: 5, scope: !26)
!38 = !DILocation(line: 85, scope: !26)
!39 = !DILocation(line: 86, column: 5, scope: !26)
!40 = !DILocation(line: 90, column: 5, scope: !26)
!41 = !DILocation(line: 87, column: 45, scope: !26)
!42 = !DILocation(line: 88, column: 11, scope: !26)
!43 = distinct !DISubprogram(name: "http_is_ws", linkageName: "http_is_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 94, column: 18, scope: !43)
!45 = !DILocation(line: 95, column: 17, scope: !43)
!46 = !DILocation(line: 96, column: 5, scope: !43)
!47 = distinct !DISubprogram(name: "http_trim", linkageName: "http_trim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50}
!49 = !DILocalVariable(name: "lo", scope: !47, file: !1, line: 100, type: !18)
!50 = !DILocalVariable(name: "hi", scope: !47, file: !1, line: 101, type: !18)
!51 = !DILocation(line: 100, column: 5, scope: !47)
!52 = !DILocation(line: 100, scope: !47)
!53 = !DILocation(line: 101, column: 5, scope: !47)
!54 = !DILocation(line: 101, scope: !47)
!55 = !DILocation(line: 102, column: 5, scope: !47)
!56 = !DILocation(line: 106, column: 5, scope: !47)
!57 = !DILocation(line: 103, column: 36, scope: !47)
!58 = !DILocation(line: 104, column: 12, scope: !47)
!59 = !DILocation(line: 110, column: 5, scope: !47)
!60 = !DILocation(line: 107, column: 40, scope: !47)
!61 = !DILocation(line: 108, column: 12, scope: !47)
!62 = distinct !DISubprogram(name: "http_parse_int_str", linkageName: "http_parse_int_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66}
!64 = !DILocalVariable(name: "v", scope: !62, file: !1, line: 115, type: !18)
!65 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 116, type: !18)
!66 = !DILocalVariable(name: "c", scope: !62, file: !1, line: 118, type: !18)
!67 = !DILocation(line: 114, column: 23, scope: !62)
!68 = !DILocation(line: 115, column: 5, scope: !62)
!69 = !DILocation(line: 115, scope: !62)
!70 = !DILocation(line: 116, column: 5, scope: !62)
!71 = !DILocation(line: 116, scope: !62)
!72 = !DILocation(line: 117, column: 5, scope: !62)
!73 = !DILocation(line: 118, column: 9, scope: !62)
!74 = !DILocation(line: 118, scope: !62)
!75 = !DILocation(line: 124, column: 5, scope: !62)
!76 = !DILocation(line: 119, column: 21, scope: !62)
!77 = !DILocation(line: 120, column: 21, scope: !62)
!78 = !DILocation(line: 121, column: 11, scope: !62)
!79 = !DILocation(line: 122, column: 11, scope: !62)
!80 = distinct !DISubprogram(name: "http_response_ok", linkageName: "http_response_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 145, column: 50, scope: !80)
!82 = distinct !DISubprogram(name: "http_response_error_msg", linkageName: "http_response_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 146, column: 59, scope: !82)
!84 = distinct !DISubprogram(name: "http_response_status_code", linkageName: "http_response_status_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 147, column: 58, scope: !84)
!86 = distinct !DISubprogram(name: "http_response_body", linkageName: "http_response_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 148, column: 54, scope: !86)
!88 = distinct !DISubprogram(name: "http_response_content_type", linkageName: "http_response_content_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 149, column: 62, scope: !88)
!90 = distinct !DISubprogram(name: "http_response_content_length", linkageName: "http_response_content_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 150, column: 61, scope: !90)
!92 = distinct !DISubprogram(name: "http_response_needs_eof", linkageName: "http_response_needs_eof", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 151, column: 57, scope: !92)
!94 = distinct !DISubprogram(name: "http_err", linkageName: "http_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 154, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "http_make_get_request", linkageName: "http_make_get_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99}
!98 = !DILocalVariable(name: "p", scope: !96, file: !1, line: 170, type: !18)
!99 = !DILocalVariable(name: "s", scope: !96, file: !1, line: 172, type: !18)
!100 = !DILocation(line: 170, column: 5, scope: !96)
!101 = !DILocation(line: 170, scope: !96)
!102 = !DILocation(line: 171, column: 25, scope: !96)
!103 = !DILocation(line: 172, column: 5, scope: !96)
!104 = !DILocation(line: 172, scope: !96)
!105 = !DILocation(line: 173, column: 7, scope: !96)
!106 = !DILocation(line: 174, column: 7, scope: !96)
!107 = !DILocation(line: 175, column: 7, scope: !96)
!108 = !DILocation(line: 176, column: 7, scope: !96)
!109 = !DILocation(line: 177, column: 7, scope: !96)
!110 = !DILocation(line: 178, column: 5, scope: !96)
!111 = distinct !DISubprogram(name: "http_parse_status_line", linkageName: "http_parse_status_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115, !116, !117, !118}
!113 = !DILocalVariable(name: "slash", scope: !111, file: !1, line: 187, type: !18)
!114 = !DILocalVariable(name: "sp1", scope: !111, file: !1, line: 190, type: !18)
!115 = !DILocalVariable(name: "after", scope: !111, file: !1, line: 193, type: !18)
!116 = !DILocalVariable(name: "sp2", scope: !111, file: !1, line: 195, type: !18)
!117 = !DILocalVariable(name: "code_str", scope: !111, file: !1, line: 197, type: !18)
!118 = !DILocalVariable(name: "code", scope: !111, file: !1, line: 199, type: !18)
!119 = !DILocation(line: 187, column: 5, scope: !111)
!120 = !DILocation(line: 187, scope: !111)
!121 = !DILocation(line: 188, column: 21, scope: !111)
!122 = !DILocation(line: 189, column: 37, scope: !111)
!123 = !DILocation(line: 190, column: 5, scope: !111)
!124 = !DILocation(line: 190, scope: !111)
!125 = !DILocation(line: 191, column: 18, scope: !111)
!126 = !DILocation(line: 192, column: 18, scope: !111)
!127 = !DILocation(line: 193, column: 5, scope: !111)
!128 = !DILocation(line: 193, scope: !111)
!129 = !DILocation(line: 194, column: 30, scope: !111)
!130 = !DILocation(line: 195, column: 5, scope: !111)
!131 = !DILocation(line: 195, scope: !111)
!132 = !DILocation(line: 196, column: 22, scope: !111)
!133 = !DILocation(line: 197, column: 5, scope: !111)
!134 = !DILocation(line: 197, scope: !111)
!135 = !DILocation(line: 198, column: 30, scope: !111)
!136 = !DILocation(line: 199, column: 5, scope: !111)
!137 = !DILocation(line: 199, scope: !111)
!138 = !DILocation(line: 200, column: 19, scope: !111)
!139 = !DILocation(line: 201, column: 5, scope: !111)
!140 = distinct !DISubprogram(name: "http_parse_response", linkageName: "http_parse_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161}
!142 = !DILocalVariable(name: "sep", scope: !140, file: !1, line: 208, type: !18)
!143 = !DILocalVariable(name: "eol", scope: !140, file: !1, line: 213, type: !18)
!144 = !DILocalVariable(name: "status_line", scope: !140, file: !1, line: 220, type: !18)
!145 = !DILocalVariable(name: "code", scope: !140, file: !1, line: 221, type: !18)
!146 = !DILocalVariable(name: "content_length", scope: !140, file: !1, line: 227, type: !18)
!147 = !DILocalVariable(name: "content_type", scope: !140, file: !1, line: 228, type: !18)
!148 = !DILocalVariable(name: "line_start", scope: !140, file: !1, line: 229, type: !18)
!149 = !DILocalVariable(name: "line_end", scope: !140, file: !1, line: 231, type: !18)
!150 = !DILocalVariable(name: "header", scope: !140, file: !1, line: 238, type: !18)
!151 = !DILocalVariable(name: "colon", scope: !140, file: !1, line: 239, type: !18)
!152 = !DILocalVariable(name: "key", scope: !140, file: !1, line: 241, type: !18)
!153 = !DILocalVariable(name: "val", scope: !140, file: !1, line: 242, type: !18)
!154 = !DILocalVariable(name: "cl", scope: !140, file: !1, line: 244, type: !18)
!155 = !DILocalVariable(name: "body_start", scope: !140, file: !1, line: 260, type: !18)
!156 = !DILocalVariable(name: "body", scope: !140, file: !1, line: 261, type: !18)
!157 = !DILocalVariable(name: "final_len", scope: !140, file: !1, line: 262, type: !18)
!158 = !DILocalVariable(name: "needs_eof", scope: !140, file: !1, line: 263, type: !18)
!159 = !DILocalVariable(name: "have", scope: !140, file: !1, line: 265, type: !18)
!160 = !DILocalVariable(name: "ok_flag", scope: !140, file: !1, line: 281, type: !18)
!161 = !DILocalVariable(name: "err_msg", scope: !140, file: !1, line: 285, type: !18)
!162 = !DILocation(line: 206, column: 9, scope: !140)
!163 = !DILocation(line: 208, column: 5, scope: !140)
!164 = !DILocation(line: 208, scope: !140)
!165 = !DILocation(line: 210, column: 9, scope: !140)
!166 = !DILocation(line: 213, column: 5, scope: !140)
!167 = !DILocation(line: 213, scope: !140)
!168 = !DILocation(line: 215, column: 9, scope: !140)
!169 = !DILocation(line: 218, column: 9, scope: !140)
!170 = !DILocation(line: 220, column: 5, scope: !140)
!171 = !DILocation(line: 220, scope: !140)
!172 = !DILocation(line: 221, column: 5, scope: !140)
!173 = !DILocation(line: 221, scope: !140)
!174 = !DILocation(line: 223, column: 9, scope: !140)
!175 = !DILocation(line: 227, column: 5, scope: !140)
!176 = !DILocation(line: 227, scope: !140)
!177 = !DILocation(line: 228, column: 5, scope: !140)
!178 = !DILocation(line: 228, scope: !140)
!179 = !DILocation(line: 229, column: 5, scope: !140)
!180 = !DILocation(line: 229, scope: !140)
!181 = !DILocation(line: 230, column: 5, scope: !140)
!182 = !DILocation(line: 231, column: 9, scope: !140)
!183 = !DILocation(line: 231, scope: !140)
!184 = !DILocation(line: 260, column: 5, scope: !140)
!185 = !DILocation(line: 260, scope: !140)
!186 = !DILocation(line: 261, column: 5, scope: !140)
!187 = !DILocation(line: 261, scope: !140)
!188 = !DILocation(line: 262, column: 5, scope: !140)
!189 = !DILocation(line: 262, scope: !140)
!190 = !DILocation(line: 263, column: 5, scope: !140)
!191 = !DILocation(line: 263, scope: !140)
!192 = !DILocation(line: 232, column: 36, scope: !140)
!193 = !DILocation(line: 233, column: 38, scope: !140)
!194 = !DILocation(line: 235, column: 24, scope: !140)
!195 = !DILocation(line: 236, column: 13, scope: !140)
!196 = !DILocation(line: 238, column: 9, scope: !140)
!197 = !DILocation(line: 238, scope: !140)
!198 = !DILocation(line: 239, column: 9, scope: !140)
!199 = !DILocation(line: 239, scope: !140)
!200 = !DILocation(line: 241, column: 13, scope: !140)
!201 = !DILocation(line: 241, scope: !140)
!202 = !DILocation(line: 242, column: 13, scope: !140)
!203 = !DILocation(line: 242, scope: !140)
!204 = !DILocation(line: 253, column: 21, scope: !140)
!205 = !DILocation(line: 257, column: 20, scope: !140)
!206 = !DILocation(line: 244, column: 17, scope: !140)
!207 = !DILocation(line: 244, scope: !140)
!208 = !DILocation(line: 245, column: 45, scope: !140)
!209 = !DILocation(line: 248, column: 30, scope: !140)
!210 = !DILocation(line: 265, column: 9, scope: !140)
!211 = !DILocation(line: 265, scope: !140)
!212 = !DILocation(line: 269, column: 14, scope: !140)
!213 = !DILocation(line: 278, column: 19, scope: !140)
!214 = !DILocation(line: 281, column: 5, scope: !140)
!215 = !DILocation(line: 281, scope: !140)
!216 = !DILocation(line: 267, column: 13, scope: !140)
!217 = !DILocation(line: 275, column: 18, scope: !140)
!218 = !DILocation(line: 277, column: 19, scope: !140)
!219 = !DILocation(line: 283, column: 34, scope: !140)
!220 = !DILocation(line: 285, column: 5, scope: !140)
!221 = !DILocation(line: 285, scope: !140)
!222 = !DILocation(line: 287, column: 17, scope: !140)
!223 = !DILocation(line: 289, column: 5, scope: !140)
!224 = distinct !DISubprogram(name: "http_substr_ci_contains", linkageName: "http_substr_ci_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226, !227}
!226 = !DILocalVariable(name: "i", scope: !224, file: !1, line: 305, type: !18)
!227 = !DILocalVariable(name: "limit", scope: !224, file: !1, line: 306, type: !18)
!228 = !DILocation(line: 303, column: 28, scope: !224)
!229 = !DILocation(line: 304, column: 40, scope: !224)
!230 = !DILocation(line: 305, column: 5, scope: !224)
!231 = !DILocation(line: 305, scope: !224)
!232 = !DILocation(line: 306, column: 5, scope: !224)
!233 = !DILocation(line: 306, scope: !224)
!234 = !DILocation(line: 307, column: 5, scope: !224)
!235 = !DILocation(line: 313, column: 5, scope: !224)
!236 = !DILocation(line: 309, column: 13, scope: !224)
!237 = !DILocation(line: 311, column: 11, scope: !224)
!238 = distinct !DISubprogram(name: "http_resolve_host", linkageName: "http_resolve_host", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!239 = !DILocation(line: 322, column: 30, scope: !238)
!240 = !DILocation(line: 323, column: 30, scope: !238)
!241 = !DILocation(line: 324, column: 34, scope: !238)
!242 = !DILocation(line: 325, column: 5, scope: !238)
!243 = distinct !DISubprogram(name: "http_send_all", linkageName: "http_send_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !244)
!244 = !{!245, !246, !247, !248, !249}
!245 = !DILocalVariable(name: "sent", scope: !243, file: !1, line: 333, type: !18)
!246 = !DILocalVariable(name: "total", scope: !243, file: !1, line: 334, type: !18)
!247 = !DILocalVariable(name: "attempts", scope: !243, file: !1, line: 335, type: !18)
!248 = !DILocalVariable(name: "remaining", scope: !243, file: !1, line: 337, type: !18)
!249 = !DILocalVariable(name: "n", scope: !243, file: !1, line: 338, type: !18)
!250 = !DILocation(line: 333, column: 5, scope: !243)
!251 = !DILocation(line: 333, scope: !243)
!252 = !DILocation(line: 334, column: 5, scope: !243)
!253 = !DILocation(line: 334, scope: !243)
!254 = !DILocation(line: 335, column: 5, scope: !243)
!255 = !DILocation(line: 335, scope: !243)
!256 = !DILocation(line: 336, column: 5, scope: !243)
!257 = !DILocation(line: 337, column: 9, scope: !243)
!258 = !DILocation(line: 337, scope: !243)
!259 = !DILocation(line: 338, column: 9, scope: !243)
!260 = !DILocation(line: 338, scope: !243)
!261 = !DILocation(line: 344, column: 5, scope: !243)
!262 = !DILocation(line: 339, column: 21, scope: !243)
!263 = !DILocation(line: 340, column: 14, scope: !243)
!264 = !DILocation(line: 341, column: 18, scope: !243)
!265 = !DILocation(line: 342, column: 31, scope: !243)
!266 = distinct !DISubprogram(name: "http_drain", linkageName: "http_drain", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !267)
!267 = !{!268, !269, !270, !271}
!268 = !DILocalVariable(name: "buf", scope: !266, file: !1, line: 364, type: !18)
!269 = !DILocalVariable(name: "loops", scope: !266, file: !1, line: 365, type: !18)
!270 = !DILocalVariable(name: "probe", scope: !266, file: !1, line: 367, type: !18)
!271 = !DILocalVariable(name: "chunk", scope: !266, file: !1, line: 378, type: !18)
!272 = !DILocation(line: 364, column: 5, scope: !266)
!273 = !DILocation(line: 364, scope: !266)
!274 = !DILocation(line: 365, column: 5, scope: !266)
!275 = !DILocation(line: 365, scope: !266)
!276 = !DILocation(line: 366, column: 5, scope: !266)
!277 = !DILocation(line: 367, column: 9, scope: !266)
!278 = !DILocation(line: 367, scope: !266)
!279 = !DILocation(line: 390, column: 5, scope: !266)
!280 = !DILocation(line: 370, column: 13, scope: !266)
!281 = !DILocation(line: 374, column: 13, scope: !266)
!282 = !DILocation(line: 378, column: 9, scope: !266)
!283 = !DILocation(line: 378, scope: !266)
!284 = !DILocation(line: 385, column: 13, scope: !266)
!285 = !DILocation(line: 387, column: 13, scope: !266)
!286 = !DILocation(line: 388, column: 15, scope: !266)
!287 = !DILocation(line: 383, column: 17, scope: !266)
!288 = distinct !DISubprogram(name: "http_get", linkageName: "http_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !289)
!289 = !{!290, !291, !292, !293, !294, !295, !296, !297}
!290 = !DILocalVariable(name: "scheme", scope: !288, file: !1, line: 394, type: !18)
!291 = !DILocalVariable(name: "host", scope: !288, file: !1, line: 401, type: !18)
!292 = !DILocalVariable(name: "port", scope: !288, file: !1, line: 405, type: !18)
!293 = !DILocalVariable(name: "path", scope: !288, file: !1, line: 407, type: !18)
!294 = !DILocalVariable(name: "ip", scope: !288, file: !1, line: 409, type: !18)
!295 = !DILocalVariable(name: "fd", scope: !288, file: !1, line: 413, type: !18)
!296 = !DILocalVariable(name: "req", scope: !288, file: !1, line: 417, type: !18)
!297 = !DILocalVariable(name: "resp", scope: !288, file: !1, line: 422, type: !18)
!298 = !DILocation(line: 394, column: 5, scope: !288)
!299 = !DILocation(line: 394, scope: !288)
!300 = !DILocation(line: 396, column: 9, scope: !288)
!301 = !DILocation(line: 399, column: 9, scope: !288)
!302 = !DILocation(line: 401, column: 5, scope: !288)
!303 = !DILocation(line: 401, scope: !288)
!304 = !DILocation(line: 403, column: 9, scope: !288)
!305 = !DILocation(line: 405, column: 5, scope: !288)
!306 = !DILocation(line: 405, scope: !288)
!307 = !DILocation(line: 406, column: 25, scope: !288)
!308 = !DILocation(line: 407, column: 5, scope: !288)
!309 = !DILocation(line: 407, scope: !288)
!310 = !DILocation(line: 409, column: 5, scope: !288)
!311 = !DILocation(line: 409, scope: !288)
!312 = !DILocation(line: 411, column: 9, scope: !288)
!313 = !DILocation(line: 413, column: 5, scope: !288)
!314 = !DILocation(line: 413, scope: !288)
!315 = !DILocation(line: 415, column: 9, scope: !288)
!316 = !DILocation(line: 417, column: 5, scope: !288)
!317 = !DILocation(line: 417, scope: !288)
!318 = !DILocation(line: 420, column: 9, scope: !288)
!319 = !DILocation(line: 422, column: 5, scope: !288)
!320 = !DILocation(line: 422, scope: !288)
!321 = !DILocation(line: 424, column: 5, scope: !288)
