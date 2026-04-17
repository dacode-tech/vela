; ModuleID = 'bootstrap/stage2/src/tools/net_test.vl'
source_filename = "bootstrap/stage2/src/tools/net_test.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@ntest_pass_count = global i64 0
@ntest_fail_count = global i64 0
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"  PASS: \00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"  FAIL: \00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" - \00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"got '\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"' want '\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"got \00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" want \00" }>
@.vstr.12 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"expected true\00" }>
@.vstr.13 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"expected false\00" }>
@.vstr.14 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"--- Address Tests ---\00" }>
@.vstr.15 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"ipv4 valid 192.168.1.1\00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"192.168.1.1\00" }>
@.vstr.17 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"ipv4 valid 0.0.0.0\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"0.0.0.0\00" }>
@.vstr.19 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"ipv4 valid 255.255.255.255\00" }>
@.vstr.20 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"255.255.255.255\00" }>
@.vstr.21 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"ipv4 invalid 256.1.1.1\00" }>
@.vstr.22 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"256.1.1.1\00" }>
@.vstr.23 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"ipv4 invalid 1.2.3\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"1.2.3\00" }>
@.vstr.25 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"ipv4 invalid empty\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"ipv4 invalid abc\00" }>
@.vstr.28 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"abc.def.ghi.jkl\00" }>
@.vstr.29 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"ipv4_to_u32 0.0.0.0\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"0.0.0.0\00" }>
@.vstr.31 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"ipv4_to_u32 0.0.0.1\00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"0.0.0.1\00" }>
@.vstr.33 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"ipv4_to_u32 127.0.0.1\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"127.0.0.1\00" }>
@.vstr.35 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"u32_to_ipv4 0\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"0.0.0.0\00" }>
@.vstr.37 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"u32_to_ipv4 loopback\00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"127.0.0.1\00" }>
@.vstr.39 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"url scheme http\00" }>
@.vstr.40 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"http://example.com\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"http\00" }>
@.vstr.42 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"url scheme https\00" }>
@.vstr.43 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"https://example.com\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"https\00" }>
@.vstr.45 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"url scheme none\00" }>
@.vstr.46 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"example.com\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"url host\00" }>
@.vstr.49 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"http://example.com/path\00" }>
@.vstr.50 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"example.com\00" }>
@.vstr.51 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"url host port\00" }>
@.vstr.52 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"http://example.com:8080/p\00" }>
@.vstr.53 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"example.com\00" }>
@.vstr.54 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"url port explicit\00" }>
@.vstr.55 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"http://example.com:8080/p\00" }>
@.vstr.56 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"url port default http\00" }>
@.vstr.57 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"http://example.com\00" }>
@.vstr.58 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"url port default https\00" }>
@.vstr.59 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"https://example.com\00" }>
@.vstr.60 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"url path\00" }>
@.vstr.61 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"http://example.com/api/v1\00" }>
@.vstr.62 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"/api/v1\00" }>
@.vstr.63 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"url path none\00" }>
@.vstr.64 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"http://example.com\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.66 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"default port http\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"http\00" }>
@.vstr.68 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"default port ssh\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ssh\00" }>
@.vstr.70 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"is_loopback 127.0.0.1\00" }>
@.vstr.71 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"127.0.0.1\00" }>
@.vstr.72 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"is_loopback 192.168.1.1\00" }>
@.vstr.73 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"192.168.1.1\00" }>
@.vstr.74 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"is_private 10.0.0.1\00" }>
@.vstr.75 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"10.0.0.1\00" }>
@.vstr.76 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"is_private 192.168.0.1\00" }>
@.vstr.77 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"192.168.0.1\00" }>
@.vstr.78 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"is_private 8.8.8.8\00" }>
@.vstr.79 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"8.8.8.8\00" }>
@.vstr.80 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"is_valid_port 80\00" }>
@.vstr.81 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"is_valid_port 0\00" }>
@.vstr.82 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"is_valid_port 70000\00" }>
@.vstr.83 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"url encode simple\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"hello\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"hello\00" }>
@.vstr.86 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"url encode space\00" }>
@.vstr.87 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"hello world\00" }>
@.vstr.88 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"hello%20world\00" }>
@.vstr.89 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"url decode simple\00" }>
@.vstr.90 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"hello\00" }>
@.vstr.91 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"hello\00" }>
@.vstr.92 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"url decode space\00" }>
@.vstr.93 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"hello%20world\00" }>
@.vstr.94 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"hello world\00" }>
@.vstr.95 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"url decode plus\00" }>
@.vstr.96 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"hello+world\00" }>
@.vstr.97 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"hello world\00" }>
@.vstr.98 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"--- TCP Echo Test ---\00" }>
@.vstr.99 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"tcp_echo pipe\00" }>
@.vstr.100 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"pipe_create failed\00" }>
@.vstr.101 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"tcp_echo fork\00" }>
@.vstr.102 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fork failed\00" }>
@.vstr.103 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"tcp_echo port\00" }>
@.vstr.104 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"failed to read port\00" }>
@.vstr.105 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"hello tcp\00" }>
@.vstr.106 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"tcp echo response\00" }>
@.vstr.107 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"hello tcp\00" }>
@.vstr.108 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"tcp echo server exit\00" }>
@.vstr.109 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"--- TCP Multi-Message Test ---\00" }>
@.vstr.110 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp_multi pipe\00" }>
@.vstr.111 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"pipe_create failed\00" }>
@.vstr.112 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp_multi fork\00" }>
@.vstr.113 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fork failed\00" }>
@.vstr.114 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp_multi port\00" }>
@.vstr.115 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"failed to read port\00" }>
@.vstr.116 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"msg1\00" }>
@.vstr.117 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp multi msg1\00" }>
@.vstr.118 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"msg1\00" }>
@.vstr.119 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"msg2\00" }>
@.vstr.120 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp multi msg2\00" }>
@.vstr.121 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"msg2\00" }>
@.vstr.122 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"msg3\00" }>
@.vstr.123 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp multi msg3\00" }>
@.vstr.124 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"msg3\00" }>
@.vstr.125 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"tcp multi server exit\00" }>
@.vstr.126 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"--- TCP Large Payload Test ---\00" }>
@.vstr.127 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp_large pipe\00" }>
@.vstr.128 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"pipe_create failed\00" }>
@.vstr.129 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"tcp_large fork\00" }>
@.vstr.130 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fork failed\00" }>
@.vstr.131 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.132 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.133 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"tcp large response len\00" }>
@.vstr.134 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"tcp large server exit\00" }>
@.vstr.135 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"--- UDP Basic Test ---\00" }>
@.vstr.136 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"udp_basic pipe\00" }>
@.vstr.137 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"pipe_create failed\00" }>
@.vstr.138 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"udp_basic fork\00" }>
@.vstr.139 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fork failed\00" }>
@.vstr.140 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"udp_basic port\00" }>
@.vstr.141 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"failed to read server port\00" }>
@.vstr.142 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"udp_basic client bind\00" }>
@.vstr.143 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"bind failed\00" }>
@.vstr.144 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"hello udp\00" }>
@.vstr.145 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"udp send\00" }>
@.vstr.146 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"udp send\00" }>
@.vstr.147 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"send failed\00" }>
@.vstr.148 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"udp server exit\00" }>
@.vstr.149 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"--- Socket Error Tests ---\00" }>
@.vstr.150 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"connect refused\00" }>
@.vstr.151 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"connect refused\00" }>
@.vstr.152 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected failure on port 1\00" }>
@.vstr.153 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"close bad fd\00" }>
@.vstr.154 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"close bad fd\00" }>
@.vstr.155 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"expected error\00" }>
@.vstr.156 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"=== Vela Network Tests ===\00" }>
@.vstr.157 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.158 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Results: \00" }>
@.vstr.159 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" passed, \00" }>
@.vstr.160 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" failed\00" }>
@.vstr.161 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"FAIL\00" }>
@.vstr.162 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PASS\00" }>

declare void @println(ptr)

declare void @print(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @__vela_page_alloc(i64)

declare ptr @fmt_newline_str()

declare i64 @tcp_listen_loopback(i64)

declare i64 @tcp_accept(i64)

declare i64 @tcp_get_port(i64)

declare i64 @tcp_connect_loopback(i64)

declare i64 @tcp_send_str(i64, ptr)

declare ptr @tcp_recv_str(i64, i64)

declare i64 @tcp_close_now(i64)

declare i64 @tcp_echo_once(i64)

declare ptr @tcp_echo_client(i64, ptr)

declare i64 @udp_bind_loopback(i64)

declare i64 @udp_get_port(i64)

declare i64 @udp_send_str(i64, ptr, i64, i64)

declare ptr @udp_recv_str(i64, i64)

declare i64 @udp_close(i64)

declare i1 @net_validate_ipv4(ptr)

declare i64 @net_ipv4_to_u32(ptr)

declare ptr @net_u32_to_ipv4(i64)

declare ptr @net_url_scheme(ptr)

declare ptr @net_url_host(ptr)

declare i64 @net_url_port(ptr)

declare ptr @net_url_path(ptr)

declare ptr @net_url_encode(ptr)

declare ptr @net_url_decode(ptr)

declare i64 @net_default_port(ptr)

declare i1 @net_is_loopback(ptr)

declare i1 @net_is_private(ptr)

declare i1 @net_is_valid_port(i64)

declare i64 @net_inaddr_loopback()

declare i64 @net_send(i64, i64, i64)

declare i64 @net_recv(i64, i64, i64)

declare i64 @net_close(i64)

declare i64 @net_shutdown(i64, i64)

declare i64 @net_fork()

declare i64 @net_waitpid(i64)

declare i64 @net_pipe_create()

declare i64 @net_write_fd(i64, i64, i64)

declare i64 @net_read_fd(i64, i64, i64)

declare void @net_sleep_ms(i64)

declare void @net_exit(i64)

declare void @tcp_store_byte_at(i64, i64)

declare ptr @tcp_ptr_to_string(i64)

define internal ptr @ntest_scat(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @ntest_i64_to_str(i64 %0) !dbg !6 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !15
  %val2 = load i64, ptr %val, align 8, !dbg !15
  store i64 %val2, ptr %n, align 8, !dbg !15
    #dbg_declare(ptr %n, !8, !DIExpression(), !16)
  %n3 = load i64, ptr %n, align 8, !dbg !15
  %lt = icmp slt i64 %n3, 0, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond4, label %then5, label %else6, !dbg !15

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !17
  %sub = sub i64 0, %n8, !dbg !17
  store i64 %sub, ptr %n, align 8, !dbg !17
  br label %merge7, !dbg !17

else6:                                            ; preds = %merge
  br label %merge7, !dbg !17

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !17
  %digits = alloca i64, align 8, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !18
    #dbg_declare(ptr %digits, !10, !DIExpression(), !19)
  %buf = alloca ptr, align 8, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !20
    #dbg_declare(ptr %buf, !11, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !22
  %gt = icmp sgt i64 %n9, 0, !dbg !22
  %gt.i64 = zext i1 %gt to i64, !dbg !22
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !22
  br i1 %cond10, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !23
  %rem = srem i64 %n11, 10, !dbg !23
  %d = alloca i64, align 8, !dbg !23
  store i64 %rem, ptr %d, align 8, !dbg !23
    #dbg_declare(ptr %d, !12, !DIExpression(), !24)
  %add = add i64 %rem, 1, !dbg !25
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !25
  %r.nat = ptrtoint ptr %call to i64, !dbg !25
  %ch = alloca i64, align 8, !dbg !25
  store i64 %r.nat, ptr %ch, align 8, !dbg !25
    #dbg_declare(ptr %ch, !13, !DIExpression(), !26)
  %buf12 = load ptr, ptr %buf, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %buf12 to i64, !dbg !27
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !27
  %a.ptr13 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %call14 = call ptr @ntest_scat(ptr %a.ptr, ptr %a.ptr13), !dbg !27
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !27
  store i64 %r.nat15, ptr %buf, align 8, !dbg !27
  %n16 = load i64, ptr %n, align 8, !dbg !28
  %div = sdiv i64 %n16, 10, !dbg !28
  store i64 %div, ptr %n, align 8, !dbg !28
  br label %while.cond, !dbg !28

while.end:                                        ; preds = %while.cond
  %val17 = load i64, ptr %val, align 8, !dbg !28
  %lt18 = icmp slt i64 %val17, 0, !dbg !28
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !28
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !28
  br i1 %cond20, label %then21, label %else22, !dbg !28

then21:                                           ; preds = %while.end
  %buf24 = load ptr, ptr %buf, align 8, !dbg !29
  %v.i6425 = ptrtoint ptr %buf24 to i64, !dbg !29
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !29
  %call27 = call ptr @ntest_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr26), !dbg !29
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !29
  store i64 %r.nat28, ptr %buf, align 8, !dbg !29
  br label %merge23, !dbg !29

else22:                                           ; preds = %while.end
  br label %merge23, !dbg !29

merge23:                                          ; preds = %else22, %then21
  %ifval29 = phi i64 [ %r.nat28, %then21 ], [ 0, %else22 ], !dbg !29
  %buf30 = load ptr, ptr %buf, align 8, !dbg !30
  %v.i6431 = ptrtoint ptr %buf30 to i64, !dbg !30
  %ret.ptr = inttoptr i64 %v.i6431 to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

declare ptr @slice(ptr, i64, i64)

define internal void @ntest_ok(ptr %0) !dbg !31 {
entry:
  %name = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %name, align 8, !dbg !30
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !30
  %name1 = load ptr, ptr %name, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !30
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !30
  call void @println(ptr %a.ptr), !dbg !30
  %ntest_pass_count = load i64, ptr @ntest_pass_count, align 8, !dbg !32
  %add = add i64 %ntest_pass_count, 1, !dbg !32
  store i64 %add, ptr @ntest_pass_count, align 8, !dbg !32
  ret void, !dbg !32
}

define internal void @ntest_fail(ptr %0, ptr %1) !dbg !33 {
entry:
  %name = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %name, align 8, !dbg !32
  %detail = alloca ptr, align 8, !dbg !32
  store ptr %1, ptr %detail, align 8, !dbg !32
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !32
  %name1 = load ptr, ptr %name, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !32
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  call void @print(ptr %a.ptr), !dbg !32
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !32
  %detail2 = load ptr, ptr %detail, align 8, !dbg !32
  %v.i643 = ptrtoint ptr %detail2 to i64, !dbg !32
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !32
  call void @println(ptr %a.ptr4), !dbg !32
  %ntest_fail_count = load i64, ptr @ntest_fail_count, align 8, !dbg !34
  %add = add i64 %ntest_fail_count, 1, !dbg !34
  store i64 %add, ptr @ntest_fail_count, align 8, !dbg !34
  ret void, !dbg !34
}

define internal void @ntest_assert_eq_str(ptr %0, ptr %1, ptr %2) !dbg !35 {
entry:
  %name = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %name, align 8, !dbg !34
  %got = alloca ptr, align 8, !dbg !34
  store ptr %1, ptr %got, align 8, !dbg !34
  %want = alloca ptr, align 8, !dbg !34
  store ptr %2, ptr %want, align 8, !dbg !34
  %got1 = load ptr, ptr %got, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %got1 to i64, !dbg !34
  %want2 = load ptr, ptr %want, align 8, !dbg !34
  %v.i643 = ptrtoint ptr %want2 to i64, !dbg !34
  %streq = call i64 @str_eq(i64 %v.i64, i64 %v.i643), !dbg !34
  %cond = trunc i64 %streq to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  %name4 = load ptr, ptr %name, align 8, !dbg !34
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !34
  %a.ptr = inttoptr i64 %v.i645 to ptr, !dbg !34
  call void @ntest_ok(ptr %a.ptr), !dbg !34
  br label %merge, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !34
  %got6 = load ptr, ptr %got, align 8, !dbg !34
  %v.i647 = ptrtoint ptr %got6 to i64, !dbg !34
  %want8 = load ptr, ptr %want, align 8, !dbg !34
  %v.i649 = ptrtoint ptr %want8 to i64, !dbg !34
  %streq10 = call i64 @str_eq(i64 %v.i647, i64 %v.i649), !dbg !34
  %strne.cmp = icmp eq i64 %streq10, 0, !dbg !34
  %strne = zext i1 %strne.cmp to i64, !dbg !34
  %cond11 = trunc i64 %strne to i1, !dbg !34
  br i1 %cond11, label %then12, label %else13, !dbg !34

then12:                                           ; preds = %merge
  %msg = alloca ptr, align 8, !dbg !38
  %got15 = load ptr, ptr %got, align 8, !dbg !38
  %v.i6416 = ptrtoint ptr %got15 to i64, !dbg !38
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !38
  %call = call ptr @ntest_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), ptr %a.ptr17), !dbg !38
  %r.nat = ptrtoint ptr %call to i64, !dbg !38
  store i64 %r.nat, ptr %msg, align 8, !dbg !38
    #dbg_declare(ptr %msg, !37, !DIExpression(), !39)
  %msg18 = load ptr, ptr %msg, align 8, !dbg !40
  %v.i6419 = ptrtoint ptr %msg18 to i64, !dbg !40
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !40
  %call21 = call ptr @ntest_scat(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !40
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !40
  store i64 %r.nat22, ptr %msg, align 8, !dbg !40
  %msg23 = load ptr, ptr %msg, align 8, !dbg !41
  %v.i6424 = ptrtoint ptr %msg23 to i64, !dbg !41
  %want25 = load ptr, ptr %want, align 8, !dbg !41
  %v.i6426 = ptrtoint ptr %want25 to i64, !dbg !41
  %a.ptr27 = inttoptr i64 %v.i6424 to ptr, !dbg !41
  %a.ptr28 = inttoptr i64 %v.i6426 to ptr, !dbg !41
  %call29 = call ptr @ntest_scat(ptr %a.ptr27, ptr %a.ptr28), !dbg !41
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !41
  store i64 %r.nat30, ptr %msg, align 8, !dbg !41
  %msg31 = load ptr, ptr %msg, align 8, !dbg !42
  %v.i6432 = ptrtoint ptr %msg31 to i64, !dbg !42
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !42
  %call34 = call ptr @ntest_scat(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !42
  store i64 %r.nat35, ptr %msg, align 8, !dbg !42
  %name36 = load ptr, ptr %name, align 8, !dbg !42
  %v.i6437 = ptrtoint ptr %name36 to i64, !dbg !42
  %msg38 = load ptr, ptr %msg, align 8, !dbg !42
  %v.i6439 = ptrtoint ptr %msg38 to i64, !dbg !42
  %a.ptr40 = inttoptr i64 %v.i6437 to ptr, !dbg !42
  %a.ptr41 = inttoptr i64 %v.i6439 to ptr, !dbg !42
  call void @ntest_fail(ptr %a.ptr40, ptr %a.ptr41), !dbg !42
  br label %merge14, !dbg !42

else13:                                           ; preds = %merge
  br label %merge14, !dbg !42

merge14:                                          ; preds = %else13, %then12
  %ifval42 = phi i64 [ 0, %then12 ], [ 0, %else13 ], !dbg !42
  ret void, !dbg !42
}

declare i64 @str_eq(ptr, ptr)

define internal void @ntest_assert_eq_i64(ptr %0, i64 %1, i64 %2) !dbg !43 {
entry:
  %name = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %name, align 8, !dbg !42
  %got = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %got, align 8, !dbg !42
  %want = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %want, align 8, !dbg !42
  %got1 = load i64, ptr %got, align 8, !dbg !42
  %want2 = load i64, ptr %want, align 8, !dbg !42
  %eq = icmp eq i64 %got1, %want2, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  %name3 = load ptr, ptr %name, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !42
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  call void @ntest_ok(ptr %a.ptr), !dbg !42
  br label %merge, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !42
  %got4 = load i64, ptr %got, align 8, !dbg !42
  %want5 = load i64, ptr %want, align 8, !dbg !42
  %ne = icmp ne i64 %got4, %want5, !dbg !42
  %ne.i64 = zext i1 %ne to i64, !dbg !42
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !42
  br i1 %cond6, label %then7, label %else8, !dbg !42

then7:                                            ; preds = %merge
  %msg = alloca ptr, align 8, !dbg !46
  %got10 = load i64, ptr %got, align 8, !dbg !46
  %call = call ptr @ntest_i64_to_str(i64 %got10), !dbg !46
  %r.nat = ptrtoint ptr %call to i64, !dbg !46
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !46
  %call12 = call ptr @ntest_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), ptr %a.ptr11), !dbg !46
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !46
  store i64 %r.nat13, ptr %msg, align 8, !dbg !46
    #dbg_declare(ptr %msg, !45, !DIExpression(), !47)
  %msg14 = load ptr, ptr %msg, align 8, !dbg !48
  %v.i6415 = ptrtoint ptr %msg14 to i64, !dbg !48
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !48
  %call17 = call ptr @ntest_scat(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !48
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !48
  store i64 %r.nat18, ptr %msg, align 8, !dbg !48
  %msg19 = load ptr, ptr %msg, align 8, !dbg !49
  %v.i6420 = ptrtoint ptr %msg19 to i64, !dbg !49
  %want21 = load i64, ptr %want, align 8, !dbg !49
  %call22 = call ptr @ntest_i64_to_str(i64 %want21), !dbg !49
  %r.nat23 = ptrtoint ptr %call22 to i64, !dbg !49
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !49
  %a.ptr25 = inttoptr i64 %r.nat23 to ptr, !dbg !49
  %call26 = call ptr @ntest_scat(ptr %a.ptr24, ptr %a.ptr25), !dbg !49
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !49
  store i64 %r.nat27, ptr %msg, align 8, !dbg !49
  %name28 = load ptr, ptr %name, align 8, !dbg !49
  %v.i6429 = ptrtoint ptr %name28 to i64, !dbg !49
  %msg30 = load ptr, ptr %msg, align 8, !dbg !49
  %v.i6431 = ptrtoint ptr %msg30 to i64, !dbg !49
  %a.ptr32 = inttoptr i64 %v.i6429 to ptr, !dbg !49
  %a.ptr33 = inttoptr i64 %v.i6431 to ptr, !dbg !49
  call void @ntest_fail(ptr %a.ptr32, ptr %a.ptr33), !dbg !49
  br label %merge9, !dbg !49

else8:                                            ; preds = %merge
  br label %merge9, !dbg !49

merge9:                                           ; preds = %else8, %then7
  %ifval34 = phi i64 [ 0, %then7 ], [ 0, %else8 ], !dbg !49
  ret void, !dbg !49
}

define internal void @ntest_assert_true(ptr %0, i1 %1) !dbg !50 {
entry:
  %name = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %name, align 8, !dbg !49
  %val = alloca i64, align 8, !dbg !49
  %p.nat = zext i1 %1 to i64, !dbg !49
  store i64 %p.nat, ptr %val, align 8, !dbg !49
  %val1 = load i64, ptr %val, align 8, !dbg !49
  %cond = trunc i64 %val1 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %name2 = load ptr, ptr %name, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !49
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  call void @ntest_ok(ptr %a.ptr), !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !49
  %val3 = load i64, ptr %val, align 8, !dbg !49
  %eq = icmp eq i64 %val3, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond4, label %then5, label %else6, !dbg !49

then5:                                            ; preds = %merge
  %name8 = load ptr, ptr %name, align 8, !dbg !49
  %v.i649 = ptrtoint ptr %name8 to i64, !dbg !49
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !49
  call void @ntest_fail(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !49
  br label %merge7, !dbg !49

else6:                                            ; preds = %merge
  br label %merge7, !dbg !49

merge7:                                           ; preds = %else6, %then5
  %ifval11 = phi i64 [ 0, %then5 ], [ 0, %else6 ], !dbg !49
  ret void, !dbg !49
}

define internal void @ntest_assert_false(ptr %0, i1 %1) !dbg !51 {
entry:
  %name = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %name, align 8, !dbg !49
  %val = alloca i64, align 8, !dbg !49
  %p.nat = zext i1 %1 to i64, !dbg !49
  store i64 %p.nat, ptr %val, align 8, !dbg !49
  %val1 = load i64, ptr %val, align 8, !dbg !49
  %eq = icmp eq i64 %val1, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %name2 = load ptr, ptr %name, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !49
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  call void @ntest_ok(ptr %a.ptr), !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !49
  %val3 = load i64, ptr %val, align 8, !dbg !49
  %cond4 = trunc i64 %val3 to i1, !dbg !49
  br i1 %cond4, label %then5, label %else6, !dbg !49

then5:                                            ; preds = %merge
  %name8 = load ptr, ptr %name, align 8, !dbg !49
  %v.i649 = ptrtoint ptr %name8 to i64, !dbg !49
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !49
  call void @ntest_fail(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !49
  br label %merge7, !dbg !49

else6:                                            ; preds = %merge
  br label %merge7, !dbg !49

merge7:                                           ; preds = %else6, %then5
  %ifval11 = phi i64 [ 0, %then5 ], [ 0, %else6 ], !dbg !49
  ret void, !dbg !49
}

define internal void @ntest_addr_tests() !dbg !52 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call = call i1 @net_validate_ipv4(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat = zext i1 %call to i64, !dbg !49
  %a.i1 = trunc i64 %p.nat to i1, !dbg !49
  call void @ntest_assert_true(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), i1 %a.i1), !dbg !49
  %call1 = call i1 @net_validate_ipv4(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat2 = zext i1 %call1 to i64, !dbg !49
  %a.i13 = trunc i64 %p.nat2 to i1, !dbg !49
  call void @ntest_assert_true(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), i1 %a.i13), !dbg !49
  %call4 = call i1 @net_validate_ipv4(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat5 = zext i1 %call4 to i64, !dbg !49
  %a.i16 = trunc i64 %p.nat5 to i1, !dbg !49
  call void @ntest_assert_true(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), i1 %a.i16), !dbg !49
  %call7 = call i1 @net_validate_ipv4(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat8 = zext i1 %call7 to i64, !dbg !49
  %a.i19 = trunc i64 %p.nat8 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), i1 %a.i19), !dbg !49
  %call10 = call i1 @net_validate_ipv4(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat11 = zext i1 %call10 to i64, !dbg !49
  %a.i112 = trunc i64 %p.nat11 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), i1 %a.i112), !dbg !49
  %call13 = call i1 @net_validate_ipv4(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat14 = zext i1 %call13 to i64, !dbg !49
  %a.i115 = trunc i64 %p.nat14 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), i1 %a.i115), !dbg !49
  %call16 = call i1 @net_validate_ipv4(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat17 = zext i1 %call16 to i64, !dbg !49
  %a.i118 = trunc i64 %p.nat17 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), i1 %a.i118), !dbg !49
  %call19 = call i64 @net_ipv4_to_u32(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i64 %call19, i64 0), !dbg !49
  %call20 = call i64 @net_ipv4_to_u32(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), i64 %call20, i64 1), !dbg !49
  %call21 = call i64 @net_ipv4_to_u32(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), i64 %call21, i64 2130706433), !dbg !49
  %call22 = call ptr @net_u32_to_ipv4(i64 0), !dbg !49
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !49
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call23 = call ptr @net_u32_to_ipv4(i64 2130706433), !dbg !49
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !49
  %a.ptr25 = inttoptr i64 %r.nat24 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call26 = call ptr @net_url_scheme(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !49
  %a.ptr28 = inttoptr i64 %r.nat27 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call29 = call ptr @net_url_scheme(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !49
  %a.ptr31 = inttoptr i64 %r.nat30 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call32 = call ptr @net_url_scheme(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !49
  %a.ptr34 = inttoptr i64 %r.nat33 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call35 = call ptr @net_url_host(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !49
  %a.ptr37 = inttoptr i64 %r.nat36 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call38 = call ptr @net_url_host(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !49
  %a.ptr40 = inttoptr i64 %r.nat39 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call41 = call i64 @net_url_port(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), i64 %call41, i64 8080), !dbg !49
  %call42 = call i64 @net_url_port(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), i64 %call42, i64 80), !dbg !49
  %call43 = call i64 @net_url_port(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), i64 %call43, i64 443), !dbg !49
  %call44 = call ptr @net_url_path(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !49
  %a.ptr46 = inttoptr i64 %r.nat45 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call47 = call ptr @net_url_path(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !49
  %a.ptr49 = inttoptr i64 %r.nat48 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call50 = call i64 @net_default_port(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), i64 %call50, i64 80), !dbg !49
  %call51 = call i64 @net_default_port(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !49
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), i64 %call51, i64 22), !dbg !49
  %call52 = call i1 @net_is_loopback(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat53 = zext i1 %call52 to i64, !dbg !49
  %a.i154 = trunc i64 %p.nat53 to i1, !dbg !49
  call void @ntest_assert_true(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), i1 %a.i154), !dbg !49
  %call55 = call i1 @net_is_loopback(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat56 = zext i1 %call55 to i64, !dbg !49
  %a.i157 = trunc i64 %p.nat56 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), i1 %a.i157), !dbg !49
  %call58 = call i1 @net_is_private(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat59 = zext i1 %call58 to i64, !dbg !49
  %a.i160 = trunc i64 %p.nat59 to i1, !dbg !49
  call void @ntest_assert_true(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), i1 %a.i160), !dbg !49
  %call61 = call i1 @net_is_private(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat62 = zext i1 %call61 to i64, !dbg !49
  %a.i163 = trunc i64 %p.nat62 to i1, !dbg !49
  call void @ntest_assert_true(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), i1 %a.i163), !dbg !49
  %call64 = call i1 @net_is_private(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %p.nat65 = zext i1 %call64 to i64, !dbg !49
  %a.i166 = trunc i64 %p.nat65 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), i1 %a.i166), !dbg !49
  %call67 = call i1 @net_is_valid_port(i64 80), !dbg !49
  %p.nat68 = zext i1 %call67 to i64, !dbg !49
  %a.i169 = trunc i64 %p.nat68 to i1, !dbg !49
  call void @ntest_assert_true(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i1 %a.i169), !dbg !49
  %call70 = call i1 @net_is_valid_port(i64 0), !dbg !49
  %p.nat71 = zext i1 %call70 to i64, !dbg !49
  %a.i172 = trunc i64 %p.nat71 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), i1 %a.i172), !dbg !49
  %call73 = call i1 @net_is_valid_port(i64 70000), !dbg !49
  %p.nat74 = zext i1 %call73 to i64, !dbg !49
  %a.i175 = trunc i64 %p.nat74 to i1, !dbg !49
  call void @ntest_assert_false(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), i1 %a.i175), !dbg !49
  %call76 = call ptr @net_url_encode(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !49
  %a.ptr78 = inttoptr i64 %r.nat77 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call79 = call ptr @net_url_encode(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !49
  %a.ptr81 = inttoptr i64 %r.nat80 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), ptr %a.ptr81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call82 = call ptr @net_url_decode(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat83 = ptrtoint ptr %call82 to i64, !dbg !49
  %a.ptr84 = inttoptr i64 %r.nat83 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), ptr %a.ptr84, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call85 = call ptr @net_url_decode(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !49
  %a.ptr87 = inttoptr i64 %r.nat86 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), ptr %a.ptr87, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %call88 = call ptr @net_url_decode(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !49
  %a.ptr90 = inttoptr i64 %r.nat89 to ptr, !dbg !49
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), ptr %a.ptr90, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !49
  ret void, !dbg !49
}

define internal void @ntest_write_port(i64 %0, i64 %1) !dbg !53 {
entry:
  %write_fd = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %write_fd, align 8, !dbg !49
  %port = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %port, align 8, !dbg !49
  %port1 = load i64, ptr %port, align 8, !dbg !56
  %call = call ptr @ntest_i64_to_str(i64 %port1), !dbg !56
  %r.nat = ptrtoint ptr %call to i64, !dbg !56
  %port_str = alloca i64, align 8, !dbg !56
  store i64 %r.nat, ptr %port_str, align 8, !dbg !56
    #dbg_declare(ptr %port_str, !55, !DIExpression(), !57)
  %write_fd2 = load i64, ptr %write_fd, align 8, !dbg !56
  %call3 = call i64 @len(i64 %r.nat), !dbg !56
  %call4 = call i64 @net_write_fd(i64 %write_fd2, i64 %r.nat, i64 %call3), !dbg !56
  %write_fd5 = load i64, ptr %write_fd, align 8, !dbg !56
  %call6 = call i64 @net_close(i64 %write_fd5), !dbg !56
  ret void, !dbg !56
}

declare i64 @len(ptr)

define internal i64 @ntest_read_port(i64 %0) !dbg !58 {
entry:
  %read_fd = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %read_fd, align 8, !dbg !56
  %call = call i64 @__vela_page_alloc(i64 32), !dbg !66
  %buf = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %buf, align 8, !dbg !66
    #dbg_declare(ptr %buf, !60, !DIExpression(), !67)
  %eq = icmp eq i64 %call, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 -1, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %read_fd1 = load i64, ptr %read_fd, align 8, !dbg !69
  %call2 = call i64 @net_read_fd(i64 %read_fd1, i64 %call, i64 31), !dbg !69
  %n = alloca i64, align 8, !dbg !69
  store i64 %call2, ptr %n, align 8, !dbg !69
    #dbg_declare(ptr %n, !61, !DIExpression(), !70)
  %read_fd3 = load i64, ptr %read_fd, align 8, !dbg !69
  %call4 = call i64 @net_close(i64 %read_fd3), !dbg !69
  %le = icmp sle i64 %call2, 0, !dbg !69
  %le.i64 = zext i1 %le to i64, !dbg !69
  %cond5 = trunc i64 %le.i64 to i1, !dbg !69
  br i1 %cond5, label %then6, label %else7, !dbg !69

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !71

else7:                                            ; preds = %merge
  br label %merge8, !dbg !71

merge8:                                           ; preds = %else7
  %add = add i64 %call, %call2, !dbg !71
  call void @tcp_store_byte_at(i64 %add, i64 0), !dbg !71
  %call9 = call ptr @tcp_ptr_to_string(i64 %call), !dbg !72
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !72
  %port_str = alloca i64, align 8, !dbg !72
  store i64 %r.nat, ptr %port_str, align 8, !dbg !72
    #dbg_declare(ptr %port_str, !62, !DIExpression(), !73)
  %result = alloca i64, align 8, !dbg !74
  store i64 0, ptr %result, align 8, !dbg !74
    #dbg_declare(ptr %result, !63, !DIExpression(), !75)
  %i = alloca i64, align 8, !dbg !76
  store i64 0, ptr %i, align 8, !dbg !76
    #dbg_declare(ptr %i, !64, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %merge16, %merge8
  %i10 = load i64, ptr %i, align 8, !dbg !78
  %lt = icmp slt i64 %i10, %call2, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond11, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %i12 = load i64, ptr %i, align 8, !dbg !79
  %chr = call i64 @byte_at(i64 %r.nat, i64 %i12), !dbg !79
  %c = alloca i64, align 8, !dbg !79
  store i64 %chr, ptr %c, align 8, !dbg !79
    #dbg_declare(ptr %c, !65, !DIExpression(), !80)
  %ge = icmp sge i64 %chr, 48, !dbg !79
  %ge.i64 = zext i1 %ge to i64, !dbg !79
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !79
  br i1 %cond13, label %then14, label %else15, !dbg !79

while.end:                                        ; preds = %while.cond
  %result28 = load i64, ptr %result, align 8, !dbg !81
  ret i64 %result28, !dbg !81

then14:                                           ; preds = %while.body
  %le17 = icmp sle i64 %chr, 57, !dbg !79
  %le.i6418 = zext i1 %le17 to i64, !dbg !79
  %cond19 = trunc i64 %le.i6418 to i1, !dbg !79
  br i1 %cond19, label %then20, label %else21, !dbg !79

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !82

merge16:                                          ; preds = %else15, %merge22
  %ifval25 = phi i64 [ %ifval, %merge22 ], [ 0, %else15 ], !dbg !82
  %i26 = load i64, ptr %i, align 8, !dbg !83
  %add27 = add i64 %i26, 1, !dbg !83
  store i64 %add27, ptr %i, align 8, !dbg !83
  br label %while.cond, !dbg !83

then20:                                           ; preds = %then14
  %result23 = load i64, ptr %result, align 8, !dbg !82
  %mul = mul i64 %result23, 10, !dbg !82
  %sub = sub i64 %chr, 48, !dbg !82
  %add24 = add i64 %mul, %sub, !dbg !82
  store i64 %add24, ptr %result, align 8, !dbg !82
  br label %merge22, !dbg !82

else21:                                           ; preds = %then14
  br label %merge22, !dbg !82

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %add24, %then20 ], [ 0, %else21 ], !dbg !82
  br label %merge16, !dbg !82
}

declare i64 @byte_at(ptr, i64)

define internal void @ntest_tcp_echo() !dbg !84 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !81
  %call = call i64 @net_pipe_create(), !dbg !95
  %pipe_packed = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %pipe_packed, align 8, !dbg !95
    #dbg_declare(ptr %pipe_packed, !86, !DIExpression(), !96)
  %lt = icmp slt i64 %call, 0, !dbg !95
  %lt.i64 = zext i1 %lt to i64, !dbg !95
  %cond = trunc i64 %lt.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !95
  ret void, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 4294967296, !dbg !98
  %read_fd = alloca i64, align 8, !dbg !98
  store i64 %div, ptr %read_fd, align 8, !dbg !98
    #dbg_declare(ptr %read_fd, !87, !DIExpression(), !99)
  %rem = srem i64 %call, 4294967296, !dbg !100
  %write_fd = alloca i64, align 8, !dbg !100
  store i64 %rem, ptr %write_fd, align 8, !dbg !100
    #dbg_declare(ptr %write_fd, !88, !DIExpression(), !101)
  %call1 = call i64 @net_fork(), !dbg !102
  %pid = alloca i64, align 8, !dbg !102
  store i64 %call1, ptr %pid, align 8, !dbg !102
    #dbg_declare(ptr %pid, !89, !DIExpression(), !103)
  %lt2 = icmp slt i64 %call1, 0, !dbg !102
  %lt.i643 = zext i1 %lt2 to i64, !dbg !102
  %cond4 = trunc i64 %lt.i643 to i1, !dbg !102
  br i1 %cond4, label %then5, label %else6, !dbg !102

then5:                                            ; preds = %merge
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr)), !dbg !102
  ret void, !dbg !104

else6:                                            ; preds = %merge
  br label %merge7, !dbg !104

merge7:                                           ; preds = %else6
  %eq = icmp eq i64 %call1, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond8, label %then9, label %else10, !dbg !104

then9:                                            ; preds = %merge7
  %call12 = call i64 @net_close(i64 %div), !dbg !104
  %call13 = call i64 @tcp_listen_loopback(i64 0), !dbg !105
  %server = alloca i64, align 8, !dbg !105
  store i64 %call13, ptr %server, align 8, !dbg !105
    #dbg_declare(ptr %server, !90, !DIExpression(), !106)
  %lt14 = icmp slt i64 %call13, 0, !dbg !105
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !105
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !105
  br i1 %cond16, label %then17, label %else18, !dbg !105

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !107

merge11:                                          ; preds = %else10, %merge19
  %ifval23 = phi i64 [ 0, %merge19 ], [ 0, %else10 ], !dbg !107
  %call24 = call i64 @net_close(i64 %rem), !dbg !107
  %call25 = call i64 @ntest_read_port(i64 %div), !dbg !108
  %port26 = alloca i64, align 8, !dbg !108
  store i64 %call25, ptr %port26, align 8, !dbg !108
    #dbg_declare(ptr %port26, !92, !DIExpression(), !109)
  %le = icmp sle i64 %call25, 0, !dbg !108
  %le.i64 = zext i1 %le to i64, !dbg !108
  %cond27 = trunc i64 %le.i64 to i1, !dbg !108
  br i1 %cond27, label %then28, label %else29, !dbg !108

then17:                                           ; preds = %then9
  call void @ntest_write_port(i64 %rem, i64 0), !dbg !105
  call void @net_exit(i64 1), !dbg !105
  br label %merge19, !dbg !105

else18:                                           ; preds = %then9
  br label %merge19, !dbg !105

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 0, %then17 ], [ 0, %else18 ], !dbg !105
  %call20 = call i64 @tcp_get_port(i64 %call13), !dbg !107
  %port = alloca i64, align 8, !dbg !107
  store i64 %call20, ptr %port, align 8, !dbg !107
    #dbg_declare(ptr %port, !91, !DIExpression(), !110)
  call void @ntest_write_port(i64 %rem, i64 %call20), !dbg !107
  %call21 = call i64 @tcp_echo_once(i64 %call13), !dbg !107
  %call22 = call i64 @tcp_close_now(i64 %call13), !dbg !107
  call void @net_exit(i64 0), !dbg !107
  br label %merge11, !dbg !107

then28:                                           ; preds = %merge11
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr)), !dbg !108
  %call31 = call i64 @net_waitpid(i64 %call1), !dbg !108
  ret void, !dbg !111

else29:                                           ; preds = %merge11
  br label %merge30, !dbg !111

merge30:                                          ; preds = %else29
  call void @net_sleep_ms(i64 50), !dbg !111
  %call32 = call ptr @tcp_echo_client(i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr)), !dbg !112
  %r.nat = ptrtoint ptr %call32 to i64, !dbg !112
  %response = alloca i64, align 8, !dbg !112
  store i64 %r.nat, ptr %response, align 8, !dbg !112
    #dbg_declare(ptr %response, !93, !DIExpression(), !113)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !112
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr)), !dbg !112
  %call33 = call i64 @net_waitpid(i64 %call1), !dbg !114
  %status = alloca i64, align 8, !dbg !114
  store i64 %call33, ptr %status, align 8, !dbg !114
    #dbg_declare(ptr %status, !94, !DIExpression(), !115)
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr), i64 %call33, i64 0), !dbg !114
  ret void, !dbg !114
}

define internal void @ntest_tcp_multi() !dbg !116 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %call = call i64 @net_pipe_create(), !dbg !129
  %pipe_packed = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %pipe_packed, align 8, !dbg !129
    #dbg_declare(ptr %pipe_packed, !118, !DIExpression(), !130)
  %lt = icmp slt i64 %call, 0, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %cond = trunc i64 %lt.i64 to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

then:                                             ; preds = %entry
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr)), !dbg !129
  ret void, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 4294967296, !dbg !132
  %read_fd = alloca i64, align 8, !dbg !132
  store i64 %div, ptr %read_fd, align 8, !dbg !132
    #dbg_declare(ptr %read_fd, !119, !DIExpression(), !133)
  %rem = srem i64 %call, 4294967296, !dbg !134
  %write_fd = alloca i64, align 8, !dbg !134
  store i64 %rem, ptr %write_fd, align 8, !dbg !134
    #dbg_declare(ptr %write_fd, !120, !DIExpression(), !135)
  %call1 = call i64 @net_fork(), !dbg !136
  %pid = alloca i64, align 8, !dbg !136
  store i64 %call1, ptr %pid, align 8, !dbg !136
    #dbg_declare(ptr %pid, !121, !DIExpression(), !137)
  %lt2 = icmp slt i64 %call1, 0, !dbg !136
  %lt.i643 = zext i1 %lt2 to i64, !dbg !136
  %cond4 = trunc i64 %lt.i643 to i1, !dbg !136
  br i1 %cond4, label %then5, label %else6, !dbg !136

then5:                                            ; preds = %merge
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr)), !dbg !136
  ret void, !dbg !138

else6:                                            ; preds = %merge
  br label %merge7, !dbg !138

merge7:                                           ; preds = %else6
  %eq = icmp eq i64 %call1, 0, !dbg !138
  %eq.i64 = zext i1 %eq to i64, !dbg !138
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !138
  br i1 %cond8, label %then9, label %else10, !dbg !138

then9:                                            ; preds = %merge7
  %call12 = call i64 @net_close(i64 %div), !dbg !138
  %call13 = call i64 @tcp_listen_loopback(i64 0), !dbg !139
  %server = alloca i64, align 8, !dbg !139
  store i64 %call13, ptr %server, align 8, !dbg !139
    #dbg_declare(ptr %server, !122, !DIExpression(), !140)
  %lt14 = icmp slt i64 %call13, 0, !dbg !139
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !139
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !139
  br i1 %cond16, label %then17, label %else18, !dbg !139

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !141

merge11:                                          ; preds = %else10, %merge19
  %ifval25 = phi i64 [ 0, %merge19 ], [ 0, %else10 ], !dbg !141
  %call26 = call i64 @net_close(i64 %rem), !dbg !141
  %call27 = call i64 @ntest_read_port(i64 %div), !dbg !142
  %port28 = alloca i64, align 8, !dbg !142
  store i64 %call27, ptr %port28, align 8, !dbg !142
    #dbg_declare(ptr %port28, !124, !DIExpression(), !143)
  %le = icmp sle i64 %call27, 0, !dbg !142
  %le.i64 = zext i1 %le to i64, !dbg !142
  %cond29 = trunc i64 %le.i64 to i1, !dbg !142
  br i1 %cond29, label %then30, label %else31, !dbg !142

then17:                                           ; preds = %then9
  call void @ntest_write_port(i64 %rem, i64 0), !dbg !139
  call void @net_exit(i64 1), !dbg !139
  br label %merge19, !dbg !139

else18:                                           ; preds = %then9
  br label %merge19, !dbg !139

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 0, %then17 ], [ 0, %else18 ], !dbg !139
  %call20 = call i64 @tcp_get_port(i64 %call13), !dbg !141
  %port = alloca i64, align 8, !dbg !141
  store i64 %call20, ptr %port, align 8, !dbg !141
    #dbg_declare(ptr %port, !123, !DIExpression(), !144)
  call void @ntest_write_port(i64 %rem, i64 %call20), !dbg !141
  %call21 = call i64 @tcp_echo_once(i64 %call13), !dbg !141
  %call22 = call i64 @tcp_echo_once(i64 %call13), !dbg !141
  %call23 = call i64 @tcp_echo_once(i64 %call13), !dbg !141
  %call24 = call i64 @tcp_close_now(i64 %call13), !dbg !141
  call void @net_exit(i64 0), !dbg !141
  br label %merge11, !dbg !141

then30:                                           ; preds = %merge11
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr)), !dbg !142
  %call33 = call i64 @net_waitpid(i64 %call1), !dbg !142
  ret void, !dbg !145

else31:                                           ; preds = %merge11
  br label %merge32, !dbg !145

merge32:                                          ; preds = %else31
  call void @net_sleep_ms(i64 50), !dbg !145
  %call34 = call ptr @tcp_echo_client(i64 %call27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !146
  %r1 = alloca i64, align 8, !dbg !146
  store i64 %r.nat, ptr %r1, align 8, !dbg !146
    #dbg_declare(ptr %r1, !125, !DIExpression(), !147)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !146
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call35 = call ptr @tcp_echo_client(i64 %call27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr)), !dbg !148
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !148
  %r2 = alloca i64, align 8, !dbg !148
  store i64 %r.nat36, ptr %r2, align 8, !dbg !148
    #dbg_declare(ptr %r2, !126, !DIExpression(), !149)
  %a.ptr37 = inttoptr i64 %r.nat36 to ptr, !dbg !148
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr), ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr)), !dbg !148
  %call38 = call ptr @tcp_echo_client(i64 %call27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr)), !dbg !150
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !150
  %r3 = alloca i64, align 8, !dbg !150
  store i64 %r.nat39, ptr %r3, align 8, !dbg !150
    #dbg_declare(ptr %r3, !127, !DIExpression(), !151)
  %a.ptr40 = inttoptr i64 %r.nat39 to ptr, !dbg !150
  call void @ntest_assert_eq_str(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr), ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64) to ptr)), !dbg !150
  %call41 = call i64 @net_waitpid(i64 %call1), !dbg !152
  %status = alloca i64, align 8, !dbg !152
  store i64 %call41, ptr %status, align 8, !dbg !152
    #dbg_declare(ptr %status, !128, !DIExpression(), !153)
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64) to ptr), i64 %call41, i64 0), !dbg !152
  ret void, !dbg !152
}

define internal void @ntest_tcp_large() !dbg !154 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr)), !dbg !152
  %call = call i64 @net_pipe_create(), !dbg !166
  %pipe_packed = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %pipe_packed, align 8, !dbg !166
    #dbg_declare(ptr %pipe_packed, !156, !DIExpression(), !167)
  %lt = icmp slt i64 %call, 0, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond, label %then, label %else, !dbg !166

then:                                             ; preds = %entry
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64) to ptr)), !dbg !166
  ret void, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 4294967296, !dbg !169
  %read_fd = alloca i64, align 8, !dbg !169
  store i64 %div, ptr %read_fd, align 8, !dbg !169
    #dbg_declare(ptr %read_fd, !157, !DIExpression(), !170)
  %rem = srem i64 %call, 4294967296, !dbg !171
  %write_fd = alloca i64, align 8, !dbg !171
  store i64 %rem, ptr %write_fd, align 8, !dbg !171
    #dbg_declare(ptr %write_fd, !158, !DIExpression(), !172)
  %call1 = call i64 @net_fork(), !dbg !173
  %pid = alloca i64, align 8, !dbg !173
  store i64 %call1, ptr %pid, align 8, !dbg !173
    #dbg_declare(ptr %pid, !159, !DIExpression(), !174)
  %lt2 = icmp slt i64 %call1, 0, !dbg !173
  %lt.i643 = zext i1 %lt2 to i64, !dbg !173
  %cond4 = trunc i64 %lt.i643 to i1, !dbg !173
  br i1 %cond4, label %then5, label %else6, !dbg !173

then5:                                            ; preds = %merge
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64) to ptr)), !dbg !173
  ret void, !dbg !175

else6:                                            ; preds = %merge
  br label %merge7, !dbg !175

merge7:                                           ; preds = %else6
  %eq = icmp eq i64 %call1, 0, !dbg !175
  %eq.i64 = zext i1 %eq to i64, !dbg !175
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !175
  br i1 %cond8, label %then9, label %else10, !dbg !175

then9:                                            ; preds = %merge7
  %call12 = call i64 @net_close(i64 %div), !dbg !175
  %call13 = call i64 @tcp_listen_loopback(i64 0), !dbg !176
  %server = alloca i64, align 8, !dbg !176
  store i64 %call13, ptr %server, align 8, !dbg !176
    #dbg_declare(ptr %server, !160, !DIExpression(), !177)
  %lt14 = icmp slt i64 %call13, 0, !dbg !176
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !176
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !176
  br i1 %cond16, label %then17, label %else18, !dbg !176

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !176

merge11:                                          ; preds = %else10, %merge19
  %ifval23 = phi i64 [ 0, %merge19 ], [ 0, %else10 ], !dbg !176
  %call24 = call i64 @net_close(i64 %rem), !dbg !176
  %call25 = call i64 @ntest_read_port(i64 %div), !dbg !178
  %port = alloca i64, align 8, !dbg !178
  store i64 %call25, ptr %port, align 8, !dbg !178
    #dbg_declare(ptr %port, !161, !DIExpression(), !179)
  call void @net_sleep_ms(i64 50), !dbg !178
  %big_msg = alloca ptr, align 8, !dbg !180
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64), ptr %big_msg, align 8, !dbg !180
    #dbg_declare(ptr %big_msg, !162, !DIExpression(), !181)
  %i = alloca i64, align 8, !dbg !182
  store i64 0, ptr %i, align 8, !dbg !182
    #dbg_declare(ptr %i, !163, !DIExpression(), !183)
  br label %while.cond, !dbg !184

then17:                                           ; preds = %then9
  call void @ntest_write_port(i64 %rem, i64 0), !dbg !176
  call void @net_exit(i64 1), !dbg !176
  br label %merge19, !dbg !176

else18:                                           ; preds = %then9
  br label %merge19, !dbg !176

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 0, %then17 ], [ 0, %else18 ], !dbg !176
  %call20 = call i64 @tcp_get_port(i64 %call13), !dbg !176
  call void @ntest_write_port(i64 %rem, i64 %call20), !dbg !176
  %call21 = call i64 @tcp_echo_once(i64 %call13), !dbg !176
  %call22 = call i64 @tcp_close_now(i64 %call13), !dbg !176
  call void @net_exit(i64 0), !dbg !176
  br label %merge11, !dbg !176

while.cond:                                       ; preds = %while.body, %merge11
  %i26 = load i64, ptr %i, align 8, !dbg !184
  %lt27 = icmp slt i64 %i26, 100, !dbg !184
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !184
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !184
  br i1 %cond29, label %while.body, label %while.end, !dbg !184

while.body:                                       ; preds = %while.cond
  %big_msg30 = load ptr, ptr %big_msg, align 8, !dbg !185
  %v.i64 = ptrtoint ptr %big_msg30 to i64, !dbg !185
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !185
  %call31 = call ptr @ntest_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %r.nat = ptrtoint ptr %call31 to i64, !dbg !185
  store i64 %r.nat, ptr %big_msg, align 8, !dbg !185
  %i32 = load i64, ptr %i, align 8, !dbg !186
  %add = add i64 %i32, 1, !dbg !186
  store i64 %add, ptr %i, align 8, !dbg !186
  br label %while.cond, !dbg !186

while.end:                                        ; preds = %while.cond
  %big_msg33 = load ptr, ptr %big_msg, align 8, !dbg !187
  %v.i6434 = ptrtoint ptr %big_msg33 to i64, !dbg !187
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !187
  %call36 = call ptr @tcp_echo_client(i64 %call25, ptr %a.ptr35), !dbg !187
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !187
  %response = alloca i64, align 8, !dbg !187
  store i64 %r.nat37, ptr %response, align 8, !dbg !187
    #dbg_declare(ptr %response, !164, !DIExpression(), !188)
  %call38 = call i64 @len(i64 %r.nat37), !dbg !187
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64) to ptr), i64 %call38, i64 1000), !dbg !187
  %call39 = call i64 @net_waitpid(i64 %call1), !dbg !189
  %status = alloca i64, align 8, !dbg !189
  store i64 %call39, ptr %status, align 8, !dbg !189
    #dbg_declare(ptr %status, !165, !DIExpression(), !190)
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64) to ptr), i64 %call39, i64 0), !dbg !189
  ret void, !dbg !189
}

define internal void @ntest_udp_basic() !dbg !191 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64) to ptr)), !dbg !189
  %call = call i64 @net_pipe_create(), !dbg !204
  %pipe_packed = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %pipe_packed, align 8, !dbg !204
    #dbg_declare(ptr %pipe_packed, !193, !DIExpression(), !205)
  %lt = icmp slt i64 %call, 0, !dbg !204
  %lt.i64 = zext i1 %lt to i64, !dbg !204
  %cond = trunc i64 %lt.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64) to ptr)), !dbg !204
  ret void, !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 4294967296, !dbg !207
  %read_fd = alloca i64, align 8, !dbg !207
  store i64 %div, ptr %read_fd, align 8, !dbg !207
    #dbg_declare(ptr %read_fd, !194, !DIExpression(), !208)
  %rem = srem i64 %call, 4294967296, !dbg !209
  %write_fd = alloca i64, align 8, !dbg !209
  store i64 %rem, ptr %write_fd, align 8, !dbg !209
    #dbg_declare(ptr %write_fd, !195, !DIExpression(), !210)
  %call1 = call i64 @net_fork(), !dbg !211
  %pid = alloca i64, align 8, !dbg !211
  store i64 %call1, ptr %pid, align 8, !dbg !211
    #dbg_declare(ptr %pid, !196, !DIExpression(), !212)
  %lt2 = icmp slt i64 %call1, 0, !dbg !211
  %lt.i643 = zext i1 %lt2 to i64, !dbg !211
  %cond4 = trunc i64 %lt.i643 to i1, !dbg !211
  br i1 %cond4, label %then5, label %else6, !dbg !211

then5:                                            ; preds = %merge
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr)), !dbg !211
  ret void, !dbg !213

else6:                                            ; preds = %merge
  br label %merge7, !dbg !213

merge7:                                           ; preds = %else6
  %eq = icmp eq i64 %call1, 0, !dbg !213
  %eq.i64 = zext i1 %eq to i64, !dbg !213
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !213
  br i1 %cond8, label %then9, label %else10, !dbg !213

then9:                                            ; preds = %merge7
  %call12 = call i64 @net_close(i64 %div), !dbg !213
  %call13 = call i64 @udp_bind_loopback(i64 0), !dbg !214
  %srv = alloca i64, align 8, !dbg !214
  store i64 %call13, ptr %srv, align 8, !dbg !214
    #dbg_declare(ptr %srv, !197, !DIExpression(), !215)
  %lt14 = icmp slt i64 %call13, 0, !dbg !214
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !214
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !214
  br i1 %cond16, label %then17, label %else18, !dbg !214

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !216

merge11:                                          ; preds = %else10, %merge26
  %ifval29 = phi i64 [ 0, %merge26 ], [ 0, %else10 ], !dbg !216
  %call30 = call i64 @net_close(i64 %rem), !dbg !216
  %call31 = call i64 @ntest_read_port(i64 %div), !dbg !217
  %srv_port32 = alloca i64, align 8, !dbg !217
  store i64 %call31, ptr %srv_port32, align 8, !dbg !217
    #dbg_declare(ptr %srv_port32, !200, !DIExpression(), !218)
  %le = icmp sle i64 %call31, 0, !dbg !217
  %le.i64 = zext i1 %le to i64, !dbg !217
  %cond33 = trunc i64 %le.i64 to i1, !dbg !217
  br i1 %cond33, label %then34, label %else35, !dbg !217

then17:                                           ; preds = %then9
  call void @ntest_write_port(i64 %rem, i64 0), !dbg !214
  call void @net_exit(i64 1), !dbg !214
  br label %merge19, !dbg !214

else18:                                           ; preds = %then9
  br label %merge19, !dbg !214

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 0, %then17 ], [ 0, %else18 ], !dbg !214
  %call20 = call i64 @udp_get_port(i64 %call13), !dbg !219
  %srv_port = alloca i64, align 8, !dbg !219
  store i64 %call20, ptr %srv_port, align 8, !dbg !219
    #dbg_declare(ptr %srv_port, !198, !DIExpression(), !220)
  call void @ntest_write_port(i64 %rem, i64 %call20), !dbg !219
  %call21 = call ptr @udp_recv_str(i64 %call13, i64 4096), !dbg !216
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !216
  %msg = alloca i64, align 8, !dbg !216
  store i64 %r.nat, ptr %msg, align 8, !dbg !216
    #dbg_declare(ptr %msg, !199, !DIExpression(), !221)
  %call22 = call i64 @len(i64 %r.nat), !dbg !216
  %gt = icmp sgt i64 %call22, 0, !dbg !216
  %gt.i64 = zext i1 %gt to i64, !dbg !216
  %cond23 = trunc i64 %gt.i64 to i1, !dbg !216
  br i1 %cond23, label %then24, label %else25, !dbg !216

then24:                                           ; preds = %merge19
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !216
  call void @print(ptr %a.ptr), !dbg !216
  br label %merge26, !dbg !216

else25:                                           ; preds = %merge19
  br label %merge26, !dbg !216

merge26:                                          ; preds = %else25, %then24
  %ifval27 = phi i64 [ 0, %then24 ], [ 0, %else25 ], !dbg !216
  %call28 = call i64 @udp_close(i64 %call13), !dbg !216
  call void @net_exit(i64 0), !dbg !216
  br label %merge11, !dbg !216

then34:                                           ; preds = %merge11
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64) to ptr)), !dbg !217
  %call37 = call i64 @net_waitpid(i64 %call1), !dbg !217
  ret void, !dbg !222

else35:                                           ; preds = %merge11
  br label %merge36, !dbg !222

merge36:                                          ; preds = %else35
  call void @net_sleep_ms(i64 50), !dbg !222
  %call38 = call i64 @udp_bind_loopback(i64 0), !dbg !223
  %client_fd = alloca i64, align 8, !dbg !223
  store i64 %call38, ptr %client_fd, align 8, !dbg !223
    #dbg_declare(ptr %client_fd, !201, !DIExpression(), !224)
  %lt39 = icmp slt i64 %call38, 0, !dbg !223
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !223
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !223
  br i1 %cond41, label %then42, label %else43, !dbg !223

then42:                                           ; preds = %merge36
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64) to ptr)), !dbg !223
  %call45 = call i64 @net_waitpid(i64 %call1), !dbg !223
  ret void, !dbg !225

else43:                                           ; preds = %merge36
  br label %merge44, !dbg !225

merge44:                                          ; preds = %else43
  %call46 = call i64 @net_inaddr_loopback(), !dbg !226
  %call47 = call i64 @udp_send_str(i64 %call38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64) to ptr), i64 %call46, i64 %call31), !dbg !226
  %sent = alloca i64, align 8, !dbg !226
  store i64 %call47, ptr %sent, align 8, !dbg !226
    #dbg_declare(ptr %sent, !202, !DIExpression(), !227)
  %gt48 = icmp sgt i64 %call47, 0, !dbg !226
  %gt.i6449 = zext i1 %gt48 to i64, !dbg !226
  %cond50 = trunc i64 %gt.i6449 to i1, !dbg !226
  br i1 %cond50, label %then51, label %else52, !dbg !226

then51:                                           ; preds = %merge44
  call void @ntest_ok(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64) to ptr)), !dbg !226
  br label %merge53, !dbg !226

else52:                                           ; preds = %merge44
  br label %merge53, !dbg !226

merge53:                                          ; preds = %else52, %then51
  %ifval54 = phi i64 [ 0, %then51 ], [ 0, %else52 ], !dbg !226
  %le55 = icmp sle i64 %call47, 0, !dbg !226
  %le.i6456 = zext i1 %le55 to i64, !dbg !226
  %cond57 = trunc i64 %le.i6456 to i1, !dbg !226
  br i1 %cond57, label %then58, label %else59, !dbg !226

then58:                                           ; preds = %merge53
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64) to ptr)), !dbg !226
  br label %merge60, !dbg !226

else59:                                           ; preds = %merge53
  br label %merge60, !dbg !226

merge60:                                          ; preds = %else59, %then58
  %ifval61 = phi i64 [ 0, %then58 ], [ 0, %else59 ], !dbg !226
  %call62 = call i64 @udp_close(i64 %call38), !dbg !226
  %call63 = call i64 @net_waitpid(i64 %call1), !dbg !228
  %status = alloca i64, align 8, !dbg !228
  store i64 %call63, ptr %status, align 8, !dbg !228
    #dbg_declare(ptr %status, !203, !DIExpression(), !229)
  call void @ntest_assert_eq_i64(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64) to ptr), i64 %call63, i64 0), !dbg !228
  ret void, !dbg !228
}

define internal void @ntest_socket_errors() !dbg !230 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %call = call i64 @tcp_connect_loopback(i64 1), !dbg !234
  %fd = alloca i64, align 8, !dbg !234
  store i64 %call, ptr %fd, align 8, !dbg !234
    #dbg_declare(ptr %fd, !232, !DIExpression(), !235)
  %lt = icmp slt i64 %call, 0, !dbg !234
  %lt.i64 = zext i1 %lt to i64, !dbg !234
  %cond = trunc i64 %lt.i64 to i1, !dbg !234
  br i1 %cond, label %then, label %else, !dbg !234

then:                                             ; preds = %entry
  call void @ntest_ok(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64) to ptr)), !dbg !234
  br label %merge, !dbg !234

else:                                             ; preds = %entry
  br label %merge, !dbg !234

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !234
  %ge = icmp sge i64 %call, 0, !dbg !234
  %ge.i64 = zext i1 %ge to i64, !dbg !234
  %cond1 = trunc i64 %ge.i64 to i1, !dbg !234
  br i1 %cond1, label %then2, label %else3, !dbg !234

then2:                                            ; preds = %merge
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64) to ptr)), !dbg !234
  %call5 = call i64 @tcp_close_now(i64 %call), !dbg !234
  br label %merge4, !dbg !234

else3:                                            ; preds = %merge
  br label %merge4, !dbg !234

merge4:                                           ; preds = %else3, %then2
  %ifval6 = phi i64 [ %call5, %then2 ], [ 0, %else3 ], !dbg !234
  %call7 = call i64 @net_close(i64 999999), !dbg !236
  %r = alloca i64, align 8, !dbg !236
  store i64 %call7, ptr %r, align 8, !dbg !236
    #dbg_declare(ptr %r, !233, !DIExpression(), !237)
  %lt8 = icmp slt i64 %call7, 0, !dbg !236
  %lt.i649 = zext i1 %lt8 to i64, !dbg !236
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !236
  br i1 %cond10, label %then11, label %else12, !dbg !236

then11:                                           ; preds = %merge4
  call void @ntest_ok(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64) to ptr)), !dbg !236
  br label %merge13, !dbg !236

else12:                                           ; preds = %merge4
  br label %merge13, !dbg !236

merge13:                                          ; preds = %else12, %then11
  %ifval14 = phi i64 [ 0, %then11 ], [ 0, %else12 ], !dbg !236
  %ge15 = icmp sge i64 %call7, 0, !dbg !236
  %ge.i6416 = zext i1 %ge15 to i64, !dbg !236
  %cond17 = trunc i64 %ge.i6416 to i1, !dbg !236
  br i1 %cond17, label %then18, label %else19, !dbg !236

then18:                                           ; preds = %merge13
  call void @ntest_fail(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64) to ptr)), !dbg !236
  br label %merge20, !dbg !236

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !236

merge20:                                          ; preds = %else19, %then18
  %ifval21 = phi i64 [ 0, %then18 ], [ 0, %else19 ], !dbg !236
  ret void, !dbg !236
}

define void @run_net_test(i64 %0) !dbg !238 {
entry:
  %argc = alloca i64, align 8, !dbg !236
  store i64 %0, ptr %argc, align 8, !dbg !236
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64) to ptr)), !dbg !236
  call void @ntest_addr_tests(), !dbg !236
  call void @ntest_socket_errors(), !dbg !236
  call void @ntest_tcp_echo(), !dbg !236
  call void @ntest_tcp_multi(), !dbg !236
  call void @ntest_tcp_large(), !dbg !236
  call void @ntest_udp_basic(), !dbg !236
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64) to ptr)), !dbg !236
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %ntest_pass_count = load i64, ptr @ntest_pass_count, align 8, !dbg !236
  %call = call ptr @ntest_i64_to_str(i64 %ntest_pass_count), !dbg !236
  %r.nat = ptrtoint ptr %call to i64, !dbg !236
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !236
  call void @print(ptr %a.ptr), !dbg !236
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %ntest_fail_count = load i64, ptr @ntest_fail_count, align 8, !dbg !236
  %call1 = call ptr @ntest_i64_to_str(i64 %ntest_fail_count), !dbg !236
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !236
  %a.ptr3 = inttoptr i64 %r.nat2 to ptr, !dbg !236
  call void @print(ptr %a.ptr3), !dbg !236
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %ntest_fail_count4 = load i64, ptr @ntest_fail_count, align 8, !dbg !236
  %gt = icmp sgt i64 %ntest_fail_count4, 0, !dbg !236
  %gt.i64 = zext i1 %gt to i64, !dbg !236
  %cond = trunc i64 %gt.i64 to i1, !dbg !236
  br i1 %cond, label %then, label %else, !dbg !236

then:                                             ; preds = %entry
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64) to ptr)), !dbg !236
  br label %merge, !dbg !236

else:                                             ; preds = %entry
  br label %merge, !dbg !236

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !236
  %ntest_fail_count5 = load i64, ptr @ntest_fail_count, align 8, !dbg !236
  %eq = icmp eq i64 %ntest_fail_count5, 0, !dbg !236
  %eq.i64 = zext i1 %eq to i64, !dbg !236
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !236
  br i1 %cond6, label %then7, label %else8, !dbg !236

then7:                                            ; preds = %merge
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64) to ptr)), !dbg !236
  br label %merge9, !dbg !236

else8:                                            ; preds = %merge
  br label %merge9, !dbg !236

merge9:                                           ; preds = %else8, %then7
  %ifval10 = phi i64 [ 0, %then7 ], [ 0, %else8 ], !dbg !236
  ret void, !dbg !236
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/net_test.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ntest_scat", linkageName: "ntest_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 65, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "ntest_i64_to_str", linkageName: "ntest_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13}
!8 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 70, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "digits", scope: !6, file: !1, line: 72, type: !9)
!11 = !DILocalVariable(name: "buf", scope: !6, file: !1, line: 73, type: !9)
!12 = !DILocalVariable(name: "d", scope: !6, file: !1, line: 75, type: !9)
!13 = !DILocalVariable(name: "ch", scope: !6, file: !1, line: 76, type: !9)
!14 = !DILocation(line: 69, column: 19, scope: !6)
!15 = !DILocation(line: 70, column: 5, scope: !6)
!16 = !DILocation(line: 70, scope: !6)
!17 = !DILocation(line: 71, column: 18, scope: !6)
!18 = !DILocation(line: 72, column: 5, scope: !6)
!19 = !DILocation(line: 72, scope: !6)
!20 = !DILocation(line: 73, column: 5, scope: !6)
!21 = !DILocation(line: 73, scope: !6)
!22 = !DILocation(line: 74, column: 5, scope: !6)
!23 = !DILocation(line: 75, column: 9, scope: !6)
!24 = !DILocation(line: 75, scope: !6)
!25 = !DILocation(line: 76, column: 9, scope: !6)
!26 = !DILocation(line: 76, scope: !6)
!27 = !DILocation(line: 77, column: 13, scope: !6)
!28 = !DILocation(line: 78, column: 11, scope: !6)
!29 = !DILocation(line: 80, column: 22, scope: !6)
!30 = !DILocation(line: 81, column: 5, scope: !6)
!31 = distinct !DISubprogram(name: "ntest_ok", linkageName: "ntest_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 92, column: 22, scope: !31)
!33 = distinct !DISubprogram(name: "ntest_fail", linkageName: "ntest_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 100, column: 22, scope: !33)
!35 = distinct !DISubprogram(name: "ntest_assert_eq_str", linkageName: "ntest_assert_eq_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "msg", scope: !35, file: !1, line: 108, type: !9)
!38 = !DILocation(line: 108, column: 9, scope: !35)
!39 = !DILocation(line: 108, scope: !35)
!40 = !DILocation(line: 109, column: 13, scope: !35)
!41 = !DILocation(line: 110, column: 13, scope: !35)
!42 = !DILocation(line: 111, column: 13, scope: !35)
!43 = distinct !DISubprogram(name: "ntest_assert_eq_i64", linkageName: "ntest_assert_eq_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "msg", scope: !43, file: !1, line: 121, type: !9)
!46 = !DILocation(line: 121, column: 9, scope: !43)
!47 = !DILocation(line: 121, scope: !43)
!48 = !DILocation(line: 122, column: 13, scope: !43)
!49 = !DILocation(line: 123, column: 13, scope: !43)
!50 = distinct !DISubprogram(name: "ntest_assert_true", linkageName: "ntest_assert_true", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = distinct !DISubprogram(name: "ntest_assert_false", linkageName: "ntest_assert_false", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = distinct !DISubprogram(name: "ntest_addr_tests", linkageName: "ntest_addr_tests", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = distinct !DISubprogram(name: "ntest_write_port", linkageName: "ntest_write_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "port_str", scope: !53, file: !1, line: 203, type: !9)
!56 = !DILocation(line: 203, column: 5, scope: !53)
!57 = !DILocation(line: 203, scope: !53)
!58 = distinct !DISubprogram(name: "ntest_read_port", linkageName: "ntest_read_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61, !62, !63, !64, !65}
!60 = !DILocalVariable(name: "buf", scope: !58, file: !1, line: 210, type: !9)
!61 = !DILocalVariable(name: "n", scope: !58, file: !1, line: 212, type: !9)
!62 = !DILocalVariable(name: "port_str", scope: !58, file: !1, line: 216, type: !9)
!63 = !DILocalVariable(name: "result", scope: !58, file: !1, line: 218, type: !9)
!64 = !DILocalVariable(name: "i", scope: !58, file: !1, line: 219, type: !9)
!65 = !DILocalVariable(name: "c", scope: !58, file: !1, line: 221, type: !9)
!66 = !DILocation(line: 210, column: 5, scope: !58)
!67 = !DILocation(line: 210, scope: !58)
!68 = !DILocation(line: 211, column: 19, scope: !58)
!69 = !DILocation(line: 212, column: 5, scope: !58)
!70 = !DILocation(line: 212, scope: !58)
!71 = !DILocation(line: 214, column: 17, scope: !58)
!72 = !DILocation(line: 216, column: 5, scope: !58)
!73 = !DILocation(line: 216, scope: !58)
!74 = !DILocation(line: 218, column: 5, scope: !58)
!75 = !DILocation(line: 218, scope: !58)
!76 = !DILocation(line: 219, column: 5, scope: !58)
!77 = !DILocation(line: 219, scope: !58)
!78 = !DILocation(line: 220, column: 5, scope: !58)
!79 = !DILocation(line: 221, column: 9, scope: !58)
!80 = !DILocation(line: 221, scope: !58)
!81 = !DILocation(line: 229, column: 5, scope: !58)
!82 = !DILocation(line: 224, column: 24, scope: !58)
!83 = !DILocation(line: 227, column: 11, scope: !58)
!84 = distinct !DISubprogram(name: "ntest_tcp_echo", linkageName: "ntest_tcp_echo", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89, !90, !91, !92, !93, !94}
!86 = !DILocalVariable(name: "pipe_packed", scope: !84, file: !1, line: 238, type: !9)
!87 = !DILocalVariable(name: "read_fd", scope: !84, file: !1, line: 244, type: !9)
!88 = !DILocalVariable(name: "write_fd", scope: !84, file: !1, line: 245, type: !9)
!89 = !DILocalVariable(name: "pid", scope: !84, file: !1, line: 247, type: !9)
!90 = !DILocalVariable(name: "server", scope: !84, file: !1, line: 256, type: !9)
!91 = !DILocalVariable(name: "port", scope: !84, file: !1, line: 261, type: !9)
!92 = !DILocalVariable(name: "port", scope: !84, file: !1, line: 272, type: !9)
!93 = !DILocalVariable(name: "response", scope: !84, file: !1, line: 282, type: !9)
!94 = !DILocalVariable(name: "status", scope: !84, file: !1, line: 285, type: !9)
!95 = !DILocation(line: 238, column: 5, scope: !84)
!96 = !DILocation(line: 238, scope: !84)
!97 = !DILocation(line: 241, column: 9, scope: !84)
!98 = !DILocation(line: 244, column: 5, scope: !84)
!99 = !DILocation(line: 244, scope: !84)
!100 = !DILocation(line: 245, column: 5, scope: !84)
!101 = !DILocation(line: 245, scope: !84)
!102 = !DILocation(line: 247, column: 5, scope: !84)
!103 = !DILocation(line: 247, scope: !84)
!104 = !DILocation(line: 250, column: 9, scope: !84)
!105 = !DILocation(line: 256, column: 9, scope: !84)
!106 = !DILocation(line: 256, scope: !84)
!107 = !DILocation(line: 261, column: 9, scope: !84)
!108 = !DILocation(line: 272, column: 5, scope: !84)
!109 = !DILocation(line: 272, scope: !84)
!110 = !DILocation(line: 261, scope: !84)
!111 = !DILocation(line: 276, column: 9, scope: !84)
!112 = !DILocation(line: 282, column: 5, scope: !84)
!113 = !DILocation(line: 282, scope: !84)
!114 = !DILocation(line: 285, column: 5, scope: !84)
!115 = !DILocation(line: 285, scope: !84)
!116 = distinct !DISubprogram(name: "ntest_tcp_multi", linkageName: "ntest_tcp_multi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128}
!118 = !DILocalVariable(name: "pipe_packed", scope: !116, file: !1, line: 294, type: !9)
!119 = !DILocalVariable(name: "read_fd", scope: !116, file: !1, line: 299, type: !9)
!120 = !DILocalVariable(name: "write_fd", scope: !116, file: !1, line: 300, type: !9)
!121 = !DILocalVariable(name: "pid", scope: !116, file: !1, line: 302, type: !9)
!122 = !DILocalVariable(name: "server", scope: !116, file: !1, line: 311, type: !9)
!123 = !DILocalVariable(name: "port", scope: !116, file: !1, line: 316, type: !9)
!124 = !DILocalVariable(name: "port", scope: !116, file: !1, line: 328, type: !9)
!125 = !DILocalVariable(name: "r1", scope: !116, file: !1, line: 337, type: !9)
!126 = !DILocalVariable(name: "r2", scope: !116, file: !1, line: 340, type: !9)
!127 = !DILocalVariable(name: "r3", scope: !116, file: !1, line: 343, type: !9)
!128 = !DILocalVariable(name: "status", scope: !116, file: !1, line: 346, type: !9)
!129 = !DILocation(line: 294, column: 5, scope: !116)
!130 = !DILocation(line: 294, scope: !116)
!131 = !DILocation(line: 297, column: 9, scope: !116)
!132 = !DILocation(line: 299, column: 5, scope: !116)
!133 = !DILocation(line: 299, scope: !116)
!134 = !DILocation(line: 300, column: 5, scope: !116)
!135 = !DILocation(line: 300, scope: !116)
!136 = !DILocation(line: 302, column: 5, scope: !116)
!137 = !DILocation(line: 302, scope: !116)
!138 = !DILocation(line: 305, column: 9, scope: !116)
!139 = !DILocation(line: 311, column: 9, scope: !116)
!140 = !DILocation(line: 311, scope: !116)
!141 = !DILocation(line: 316, column: 9, scope: !116)
!142 = !DILocation(line: 328, column: 5, scope: !116)
!143 = !DILocation(line: 328, scope: !116)
!144 = !DILocation(line: 316, scope: !116)
!145 = !DILocation(line: 332, column: 9, scope: !116)
!146 = !DILocation(line: 337, column: 5, scope: !116)
!147 = !DILocation(line: 337, scope: !116)
!148 = !DILocation(line: 340, column: 5, scope: !116)
!149 = !DILocation(line: 340, scope: !116)
!150 = !DILocation(line: 343, column: 5, scope: !116)
!151 = !DILocation(line: 343, scope: !116)
!152 = !DILocation(line: 346, column: 5, scope: !116)
!153 = !DILocation(line: 346, scope: !116)
!154 = distinct !DISubprogram(name: "ntest_tcp_large", linkageName: "ntest_tcp_large", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156, !157, !158, !159, !160, !161, !162, !163, !164, !165}
!156 = !DILocalVariable(name: "pipe_packed", scope: !154, file: !1, line: 355, type: !9)
!157 = !DILocalVariable(name: "read_fd", scope: !154, file: !1, line: 360, type: !9)
!158 = !DILocalVariable(name: "write_fd", scope: !154, file: !1, line: 361, type: !9)
!159 = !DILocalVariable(name: "pid", scope: !154, file: !1, line: 363, type: !9)
!160 = !DILocalVariable(name: "server", scope: !154, file: !1, line: 371, type: !9)
!161 = !DILocalVariable(name: "port", scope: !154, file: !1, line: 383, type: !9)
!162 = !DILocalVariable(name: "big_msg", scope: !154, file: !1, line: 387, type: !9)
!163 = !DILocalVariable(name: "i", scope: !154, file: !1, line: 388, type: !9)
!164 = !DILocalVariable(name: "response", scope: !154, file: !1, line: 393, type: !9)
!165 = !DILocalVariable(name: "status", scope: !154, file: !1, line: 396, type: !9)
!166 = !DILocation(line: 355, column: 5, scope: !154)
!167 = !DILocation(line: 355, scope: !154)
!168 = !DILocation(line: 358, column: 9, scope: !154)
!169 = !DILocation(line: 360, column: 5, scope: !154)
!170 = !DILocation(line: 360, scope: !154)
!171 = !DILocation(line: 361, column: 5, scope: !154)
!172 = !DILocation(line: 361, scope: !154)
!173 = !DILocation(line: 363, column: 5, scope: !154)
!174 = !DILocation(line: 363, scope: !154)
!175 = !DILocation(line: 366, column: 9, scope: !154)
!176 = !DILocation(line: 371, column: 9, scope: !154)
!177 = !DILocation(line: 371, scope: !154)
!178 = !DILocation(line: 383, column: 5, scope: !154)
!179 = !DILocation(line: 383, scope: !154)
!180 = !DILocation(line: 387, column: 5, scope: !154)
!181 = !DILocation(line: 387, scope: !154)
!182 = !DILocation(line: 388, column: 5, scope: !154)
!183 = !DILocation(line: 388, scope: !154)
!184 = !DILocation(line: 389, column: 5, scope: !154)
!185 = !DILocation(line: 390, column: 17, scope: !154)
!186 = !DILocation(line: 391, column: 11, scope: !154)
!187 = !DILocation(line: 393, column: 5, scope: !154)
!188 = !DILocation(line: 393, scope: !154)
!189 = !DILocation(line: 396, column: 5, scope: !154)
!190 = !DILocation(line: 396, scope: !154)
!191 = distinct !DISubprogram(name: "ntest_udp_basic", linkageName: "ntest_udp_basic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !192)
!192 = !{!193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203}
!193 = !DILocalVariable(name: "pipe_packed", scope: !191, file: !1, line: 405, type: !9)
!194 = !DILocalVariable(name: "read_fd", scope: !191, file: !1, line: 410, type: !9)
!195 = !DILocalVariable(name: "write_fd", scope: !191, file: !1, line: 411, type: !9)
!196 = !DILocalVariable(name: "pid", scope: !191, file: !1, line: 413, type: !9)
!197 = !DILocalVariable(name: "srv", scope: !191, file: !1, line: 422, type: !9)
!198 = !DILocalVariable(name: "srv_port", scope: !191, file: !1, line: 427, type: !9)
!199 = !DILocalVariable(name: "msg", scope: !191, file: !1, line: 431, type: !9)
!200 = !DILocalVariable(name: "srv_port", scope: !191, file: !1, line: 447, type: !9)
!201 = !DILocalVariable(name: "client_fd", scope: !191, file: !1, line: 456, type: !9)
!202 = !DILocalVariable(name: "sent", scope: !191, file: !1, line: 463, type: !9)
!203 = !DILocalVariable(name: "status", scope: !191, file: !1, line: 472, type: !9)
!204 = !DILocation(line: 405, column: 5, scope: !191)
!205 = !DILocation(line: 405, scope: !191)
!206 = !DILocation(line: 408, column: 9, scope: !191)
!207 = !DILocation(line: 410, column: 5, scope: !191)
!208 = !DILocation(line: 410, scope: !191)
!209 = !DILocation(line: 411, column: 5, scope: !191)
!210 = !DILocation(line: 411, scope: !191)
!211 = !DILocation(line: 413, column: 5, scope: !191)
!212 = !DILocation(line: 413, scope: !191)
!213 = !DILocation(line: 416, column: 9, scope: !191)
!214 = !DILocation(line: 422, column: 9, scope: !191)
!215 = !DILocation(line: 422, scope: !191)
!216 = !DILocation(line: 431, column: 9, scope: !191)
!217 = !DILocation(line: 447, column: 5, scope: !191)
!218 = !DILocation(line: 447, scope: !191)
!219 = !DILocation(line: 427, column: 9, scope: !191)
!220 = !DILocation(line: 427, scope: !191)
!221 = !DILocation(line: 431, scope: !191)
!222 = !DILocation(line: 451, column: 9, scope: !191)
!223 = !DILocation(line: 456, column: 5, scope: !191)
!224 = !DILocation(line: 456, scope: !191)
!225 = !DILocation(line: 460, column: 9, scope: !191)
!226 = !DILocation(line: 463, column: 5, scope: !191)
!227 = !DILocation(line: 463, scope: !191)
!228 = !DILocation(line: 472, column: 5, scope: !191)
!229 = !DILocation(line: 472, scope: !191)
!230 = distinct !DISubprogram(name: "ntest_socket_errors", linkageName: "ntest_socket_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232, !233}
!232 = !DILocalVariable(name: "fd", scope: !230, file: !1, line: 482, type: !9)
!233 = !DILocalVariable(name: "r", scope: !230, file: !1, line: 492, type: !9)
!234 = !DILocation(line: 482, column: 5, scope: !230)
!235 = !DILocation(line: 482, scope: !230)
!236 = !DILocation(line: 492, column: 5, scope: !230)
!237 = !DILocation(line: 492, scope: !230)
!238 = distinct !DISubprogram(name: "run_net_test", linkageName: "run_net_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
