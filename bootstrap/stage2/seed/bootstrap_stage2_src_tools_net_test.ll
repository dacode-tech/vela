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

declare i64 @println(i64)

declare i64 @print(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @fmt_newline_str()

declare i64 @tcp_listen_loopback(i64)

declare i64 @tcp_accept(i64)

declare i64 @tcp_get_port(i64)

declare i64 @tcp_connect_loopback(i64)

declare i64 @tcp_send_str(i64, i64)

declare i64 @tcp_recv_str(i64, i64)

declare i64 @tcp_close_now(i64)

declare i64 @tcp_echo_once(i64)

declare i64 @tcp_echo_client(i64, i64)

declare i64 @udp_bind_loopback(i64)

declare i64 @udp_get_port(i64)

declare i64 @udp_send_str(i64, i64, i64, i64)

declare i64 @udp_recv_str(i64, i64)

declare i64 @udp_close(i64)

declare i64 @net_validate_ipv4(i64)

declare i64 @net_ipv4_to_u32(i64)

declare i64 @net_u32_to_ipv4(i64)

declare i64 @net_url_scheme(i64)

declare i64 @net_url_host(i64)

declare i64 @net_url_port(i64)

declare i64 @net_url_path(i64)

declare i64 @net_url_encode(i64)

declare i64 @net_url_decode(i64)

declare i64 @net_default_port(i64)

declare i64 @net_is_loopback(i64)

declare i64 @net_is_private(i64)

declare i64 @net_is_valid_port(i64)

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

declare i64 @net_sleep_ms(i64)

declare i64 @net_exit(i64)

declare i64 @tcp_store_byte_at(i64, i64)

declare i64 @tcp_ptr_to_string(i64)

define internal i64 @ntest_scat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @ntest_i64_to_str(i64 %0) !dbg !10 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !19
  %val2 = load i64, ptr %val, align 8, !dbg !19, !tbaa !6
  store i64 %val2, ptr %n, align 8, !dbg !19, !tbaa !6
    #dbg_declare(ptr %n, !12, !DIExpression(), !20)
  %n3 = load i64, ptr %n, align 8, !dbg !19, !tbaa !6
  %lt = icmp slt i64 %n3, 0, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond4, label %then5, label %else6, !dbg !19

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !21, !tbaa !6
  %sub = sub i64 0, %n8, !dbg !21
  store i64 %sub, ptr %n, align 8, !dbg !21, !tbaa !6
  br label %merge7, !dbg !21

else6:                                            ; preds = %merge
  br label %merge7, !dbg !21

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !21
  %digits = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !22
    #dbg_declare(ptr %digits, !14, !DIExpression(), !23)
  %buf = alloca i64, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !24, !tbaa !6
    #dbg_declare(ptr %buf, !15, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !26, !tbaa !6
  %gt = icmp sgt i64 %n9, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %cond10, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !27, !tbaa !6
  %rem = srem i64 %n11, 10, !dbg !27
  %d = alloca i64, align 8, !dbg !27
  store i64 %rem, ptr %d, align 8, !dbg !27
    #dbg_declare(ptr %d, !16, !DIExpression(), !28)
  %add = add i64 %rem, 1, !dbg !29
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !29
  %ch = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %ch, align 8, !dbg !29
    #dbg_declare(ptr %ch, !17, !DIExpression(), !30)
  %buf12 = load i64, ptr %buf, align 8, !dbg !31, !tbaa !6
  %call13 = call i64 @ntest_scat(i64 %call, i64 %buf12), !dbg !31
  store i64 %call13, ptr %buf, align 8, !dbg !31, !tbaa !6
  %n14 = load i64, ptr %n, align 8, !dbg !32, !tbaa !6
  %div = sdiv i64 %n14, 10, !dbg !32
  store i64 %div, ptr %n, align 8, !dbg !32, !tbaa !6
  br label %while.cond, !dbg !32

while.end:                                        ; preds = %while.cond
  %val15 = load i64, ptr %val, align 8, !dbg !32, !tbaa !6
  %lt16 = icmp slt i64 %val15, 0, !dbg !32
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !32
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !32
  br i1 %cond18, label %then19, label %else20, !dbg !32

then19:                                           ; preds = %while.end
  %buf22 = load i64, ptr %buf, align 8, !dbg !33, !tbaa !6
  %call23 = call i64 @ntest_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %buf22), !dbg !33
  store i64 %call23, ptr %buf, align 8, !dbg !33, !tbaa !6
  br label %merge21, !dbg !33

else20:                                           ; preds = %while.end
  br label %merge21, !dbg !33

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %call23, %then19 ], [ 0, %else20 ], !dbg !33
  %buf25 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !6
  ret i64 %buf25, !dbg !34
}

declare i64 @slice(i64, i64, i64)

define internal i64 @ntest_ok(i64 %0) !dbg !35 {
entry:
  %name = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %name, align 8, !dbg !34
  %call = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !34
  %name1 = load i64, ptr %name, align 8, !dbg !34, !tbaa !6
  %call2 = call i64 @println(i64 %name1), !dbg !34
  %ntest_pass_count = load i64, ptr @ntest_pass_count, align 8, !dbg !36, !tbaa !6
  %add = add i64 %ntest_pass_count, 1, !dbg !36
  store i64 %add, ptr @ntest_pass_count, align 8, !dbg !36, !tbaa !6
  ret i64 %add, !dbg !36
}

define internal i64 @ntest_fail(i64 %0, i64 %1) !dbg !37 {
entry:
  %name = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %name, align 8, !dbg !36
  %detail = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %detail, align 8, !dbg !36
  %call = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !36
  %name1 = load i64, ptr %name, align 8, !dbg !36, !tbaa !6
  %call2 = call i64 @print(i64 %name1), !dbg !36
  %call3 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !36
  %detail4 = load i64, ptr %detail, align 8, !dbg !36, !tbaa !6
  %call5 = call i64 @println(i64 %detail4), !dbg !36
  %ntest_fail_count = load i64, ptr @ntest_fail_count, align 8, !dbg !38, !tbaa !6
  %add = add i64 %ntest_fail_count, 1, !dbg !38
  store i64 %add, ptr @ntest_fail_count, align 8, !dbg !38, !tbaa !6
  ret i64 %add, !dbg !38
}

define internal i64 @ntest_assert_eq_str(i64 %0, i64 %1, i64 %2) !dbg !39 {
entry:
  %name = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %name, align 8, !dbg !38
  %got = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %got, align 8, !dbg !38
  %want = alloca i64, align 8, !dbg !38
  store i64 %2, ptr %want, align 8, !dbg !38
  %got1 = load i64, ptr %got, align 8, !dbg !38, !tbaa !6
  %want2 = load i64, ptr %want, align 8, !dbg !38, !tbaa !6
  %streq = call i64 @str_eq(i64 %got1, i64 %want2), !dbg !38
  %cond = trunc i64 %streq to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  %name3 = load i64, ptr %name, align 8, !dbg !38, !tbaa !6
  %call = call i64 @ntest_ok(i64 %name3), !dbg !38
  br label %merge, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !38
  %got4 = load i64, ptr %got, align 8, !dbg !38, !tbaa !6
  %want5 = load i64, ptr %want, align 8, !dbg !38, !tbaa !6
  %streq6 = call i64 @str_eq(i64 %got4, i64 %want5), !dbg !38
  %strne.cmp = icmp eq i64 %streq6, 0, !dbg !38
  %strne = zext i1 %strne.cmp to i64, !dbg !38
  %cond7 = trunc i64 %strne to i1, !dbg !38
  br i1 %cond7, label %then8, label %else9, !dbg !38

then8:                                            ; preds = %merge
  %msg = alloca i64, align 8, !dbg !42
  %got11 = load i64, ptr %got, align 8, !dbg !42, !tbaa !6
  %call12 = call i64 @ntest_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %got11), !dbg !42
  store i64 %call12, ptr %msg, align 8, !dbg !42, !tbaa !6
    #dbg_declare(ptr %msg, !41, !DIExpression(), !43)
  %msg13 = load i64, ptr %msg, align 8, !dbg !44, !tbaa !6
  %call14 = call i64 @ntest_scat(i64 %msg13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !44
  store i64 %call14, ptr %msg, align 8, !dbg !44, !tbaa !6
  %msg15 = load i64, ptr %msg, align 8, !dbg !45, !tbaa !6
  %want16 = load i64, ptr %want, align 8, !dbg !45, !tbaa !6
  %call17 = call i64 @ntest_scat(i64 %msg15, i64 %want16), !dbg !45
  store i64 %call17, ptr %msg, align 8, !dbg !45, !tbaa !6
  %msg18 = load i64, ptr %msg, align 8, !dbg !46, !tbaa !6
  %call19 = call i64 @ntest_scat(i64 %msg18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !46
  store i64 %call19, ptr %msg, align 8, !dbg !46, !tbaa !6
  %name20 = load i64, ptr %name, align 8, !dbg !46, !tbaa !6
  %msg21 = load i64, ptr %msg, align 8, !dbg !46, !tbaa !6
  %call22 = call i64 @ntest_fail(i64 %name20, i64 %msg21), !dbg !46
  br label %merge10, !dbg !46

else9:                                            ; preds = %merge
  br label %merge10, !dbg !46

merge10:                                          ; preds = %else9, %then8
  %ifval23 = phi i64 [ %call22, %then8 ], [ 0, %else9 ], !dbg !46
  ret i64 %ifval23, !dbg !46
}

declare i64 @str_eq(i64, i64)

define internal i64 @ntest_assert_eq_i64(i64 %0, i64 %1, i64 %2) !dbg !47 {
entry:
  %name = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %name, align 8, !dbg !46
  %got = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %got, align 8, !dbg !46
  %want = alloca i64, align 8, !dbg !46
  store i64 %2, ptr %want, align 8, !dbg !46
  %got1 = load i64, ptr %got, align 8, !dbg !46, !tbaa !6
  %want2 = load i64, ptr %want, align 8, !dbg !46, !tbaa !6
  %eq = icmp eq i64 %got1, %want2, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  %name3 = load i64, ptr %name, align 8, !dbg !46, !tbaa !6
  %call = call i64 @ntest_ok(i64 %name3), !dbg !46
  br label %merge, !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !46
  %got4 = load i64, ptr %got, align 8, !dbg !46, !tbaa !6
  %want5 = load i64, ptr %want, align 8, !dbg !46, !tbaa !6
  %ne = icmp ne i64 %got4, %want5, !dbg !46
  %ne.i64 = zext i1 %ne to i64, !dbg !46
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !46
  br i1 %cond6, label %then7, label %else8, !dbg !46

then7:                                            ; preds = %merge
  %msg = alloca i64, align 8, !dbg !50
  %got10 = load i64, ptr %got, align 8, !dbg !50, !tbaa !6
  %call11 = call i64 @ntest_i64_to_str(i64 %got10), !dbg !50
  %call12 = call i64 @ntest_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call11), !dbg !50
  store i64 %call12, ptr %msg, align 8, !dbg !50, !tbaa !6
    #dbg_declare(ptr %msg, !49, !DIExpression(), !51)
  %msg13 = load i64, ptr %msg, align 8, !dbg !52, !tbaa !6
  %call14 = call i64 @ntest_scat(i64 %msg13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !52
  store i64 %call14, ptr %msg, align 8, !dbg !52, !tbaa !6
  %msg15 = load i64, ptr %msg, align 8, !dbg !53, !tbaa !6
  %want16 = load i64, ptr %want, align 8, !dbg !53, !tbaa !6
  %call17 = call i64 @ntest_i64_to_str(i64 %want16), !dbg !53
  %call18 = call i64 @ntest_scat(i64 %msg15, i64 %call17), !dbg !53
  store i64 %call18, ptr %msg, align 8, !dbg !53, !tbaa !6
  %name19 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %msg20 = load i64, ptr %msg, align 8, !dbg !53, !tbaa !6
  %call21 = call i64 @ntest_fail(i64 %name19, i64 %msg20), !dbg !53
  br label %merge9, !dbg !53

else8:                                            ; preds = %merge
  br label %merge9, !dbg !53

merge9:                                           ; preds = %else8, %then7
  %ifval22 = phi i64 [ %call21, %then7 ], [ 0, %else8 ], !dbg !53
  ret i64 %ifval22, !dbg !53
}

define internal i64 @ntest_assert_true(i64 %0, i64 %1) !dbg !54 {
entry:
  %name = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %name, align 8, !dbg !53
  %val = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %val, align 8, !dbg !53
  %val1 = load i64, ptr %val, align 8, !dbg !53, !tbaa !6
  %cond = trunc i64 %val1 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %name2 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %call = call i64 @ntest_ok(i64 %name2), !dbg !53
  br label %merge, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !53
  %val3 = load i64, ptr %val, align 8, !dbg !53, !tbaa !6
  %eq = icmp eq i64 %val3, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond4, label %then5, label %else6, !dbg !53

then5:                                            ; preds = %merge
  %name8 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %call9 = call i64 @ntest_fail(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !53
  br label %merge7, !dbg !53

else6:                                            ; preds = %merge
  br label %merge7, !dbg !53

merge7:                                           ; preds = %else6, %then5
  %ifval10 = phi i64 [ %call9, %then5 ], [ 0, %else6 ], !dbg !53
  ret i64 %ifval10, !dbg !53
}

define internal i64 @ntest_assert_false(i64 %0, i64 %1) !dbg !55 {
entry:
  %name = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %name, align 8, !dbg !53
  %val = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %val, align 8, !dbg !53
  %val1 = load i64, ptr %val, align 8, !dbg !53, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %name2 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %call = call i64 @ntest_ok(i64 %name2), !dbg !53
  br label %merge, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !53
  %val3 = load i64, ptr %val, align 8, !dbg !53, !tbaa !6
  %cond4 = trunc i64 %val3 to i1, !dbg !53
  br i1 %cond4, label %then5, label %else6, !dbg !53

then5:                                            ; preds = %merge
  %name8 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %call9 = call i64 @ntest_fail(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !53
  br label %merge7, !dbg !53

else6:                                            ; preds = %merge
  br label %merge7, !dbg !53

merge7:                                           ; preds = %else6, %then5
  %ifval10 = phi i64 [ %call9, %then5 ], [ 0, %else6 ], !dbg !53
  ret i64 %ifval10, !dbg !53
}

define internal i64 @ntest_addr_tests() !dbg !56 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !53
  %call1 = call i64 @net_validate_ipv4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !53
  %call2 = call i64 @ntest_assert_true(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call1), !dbg !53
  %call3 = call i64 @net_validate_ipv4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !53
  %call4 = call i64 @ntest_assert_true(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call3), !dbg !53
  %call5 = call i64 @net_validate_ipv4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !53
  %call6 = call i64 @ntest_assert_true(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call5), !dbg !53
  %call7 = call i64 @net_validate_ipv4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !53
  %call8 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call7), !dbg !53
  %call9 = call i64 @net_validate_ipv4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !53
  %call10 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %call9), !dbg !53
  %call11 = call i64 @net_validate_ipv4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !53
  %call12 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call11), !dbg !53
  %call13 = call i64 @net_validate_ipv4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !53
  %call14 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %call13), !dbg !53
  %call15 = call i64 @net_ipv4_to_u32(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !53
  %call16 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call15, i64 0), !dbg !53
  %call17 = call i64 @net_ipv4_to_u32(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !53
  %call18 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call17, i64 1), !dbg !53
  %call19 = call i64 @net_ipv4_to_u32(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !53
  %call20 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call19, i64 2130706433), !dbg !53
  %call21 = call i64 @net_u32_to_ipv4(i64 0), !dbg !53
  %call22 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !53
  %call23 = call i64 @net_u32_to_ipv4(i64 2130706433), !dbg !53
  %call24 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !53
  %call25 = call i64 @net_url_scheme(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !53
  %call26 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !53
  %call27 = call i64 @net_url_scheme(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !53
  %call28 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !53
  %call29 = call i64 @net_url_scheme(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !53
  %call30 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !53
  %call31 = call i64 @net_url_host(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !53
  %call32 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !53
  %call33 = call i64 @net_url_host(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !53
  %call34 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !53
  %call35 = call i64 @net_url_port(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !53
  %call36 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %call35, i64 8080), !dbg !53
  %call37 = call i64 @net_url_port(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !53
  %call38 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 %call37, i64 80), !dbg !53
  %call39 = call i64 @net_url_port(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !53
  %call40 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %call39, i64 443), !dbg !53
  %call41 = call i64 @net_url_path(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !53
  %call42 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %call41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !53
  %call43 = call i64 @net_url_path(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !53
  %call44 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !53
  %call45 = call i64 @net_default_port(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !53
  %call46 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 %call45, i64 80), !dbg !53
  %call47 = call i64 @net_default_port(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !53
  %call48 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 %call47, i64 22), !dbg !53
  %call49 = call i64 @net_is_loopback(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !53
  %call50 = call i64 @ntest_assert_true(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 %call49), !dbg !53
  %call51 = call i64 @net_is_loopback(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !53
  %call52 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 %call51), !dbg !53
  %call53 = call i64 @net_is_private(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !53
  %call54 = call i64 @ntest_assert_true(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 %call53), !dbg !53
  %call55 = call i64 @net_is_private(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !53
  %call56 = call i64 @ntest_assert_true(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 %call55), !dbg !53
  %call57 = call i64 @net_is_private(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !53
  %call58 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 %call57), !dbg !53
  %call59 = call i64 @net_is_valid_port(i64 80), !dbg !53
  %call60 = call i64 @ntest_assert_true(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 %call59), !dbg !53
  %call61 = call i64 @net_is_valid_port(i64 0), !dbg !53
  %call62 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 %call61), !dbg !53
  %call63 = call i64 @net_is_valid_port(i64 70000), !dbg !53
  %call64 = call i64 @ntest_assert_false(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), i64 %call63), !dbg !53
  %call65 = call i64 @net_url_encode(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !53
  %call66 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 %call65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !53
  %call67 = call i64 @net_url_encode(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !53
  %call68 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), i64 %call67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !53
  %call69 = call i64 @net_url_decode(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !53
  %call70 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), i64 %call69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !53
  %call71 = call i64 @net_url_decode(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !53
  %call72 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !53
  %call73 = call i64 @net_url_decode(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !53
  %call74 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !53
  ret i64 %call74, !dbg !53
}

define internal i64 @ntest_write_port(i64 %0, i64 %1) !dbg !57 {
entry:
  %write_fd = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %write_fd, align 8, !dbg !53
  %port = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %port, align 8, !dbg !53
  %port1 = load i64, ptr %port, align 8, !dbg !60, !tbaa !6
  %call = call i64 @ntest_i64_to_str(i64 %port1), !dbg !60
  %port_str = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %port_str, align 8, !dbg !60
    #dbg_declare(ptr %port_str, !59, !DIExpression(), !61)
  %write_fd2 = load i64, ptr %write_fd, align 8, !dbg !60, !tbaa !6
  %call3 = call i64 @len(i64 %call), !dbg !60
  %call4 = call i64 @net_write_fd(i64 %write_fd2, i64 %call, i64 %call3), !dbg !60
  %write_fd5 = load i64, ptr %write_fd, align 8, !dbg !60, !tbaa !6
  %call6 = call i64 @net_close(i64 %write_fd5), !dbg !60
  ret i64 %call6, !dbg !60
}

declare i64 @len(i64)

define internal i64 @ntest_read_port(i64 %0) !dbg !62 {
entry:
  %read_fd = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %read_fd, align 8, !dbg !60
  %call = call i64 @__vela_page_alloc(i64 32), !dbg !70
  %buf = alloca i64, align 8, !dbg !70
  store i64 %call, ptr %buf, align 8, !dbg !70
    #dbg_declare(ptr %buf, !64, !DIExpression(), !71)
  %eq = icmp eq i64 %call, 0, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i64 -1, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  %read_fd1 = load i64, ptr %read_fd, align 8, !dbg !73, !tbaa !6
  %call2 = call i64 @net_read_fd(i64 %read_fd1, i64 %call, i64 31), !dbg !73
  %n = alloca i64, align 8, !dbg !73
  store i64 %call2, ptr %n, align 8, !dbg !73
    #dbg_declare(ptr %n, !65, !DIExpression(), !74)
  %read_fd3 = load i64, ptr %read_fd, align 8, !dbg !73, !tbaa !6
  %call4 = call i64 @net_close(i64 %read_fd3), !dbg !73
  %le = icmp sle i64 %call2, 0, !dbg !73
  %le.i64 = zext i1 %le to i64, !dbg !73
  %cond5 = trunc i64 %le.i64 to i1, !dbg !73
  br i1 %cond5, label %then6, label %else7, !dbg !73

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !75

else7:                                            ; preds = %merge
  br label %merge8, !dbg !75

merge8:                                           ; preds = %else7
  %add = add i64 %call, %call2, !dbg !75
  %call9 = call i64 @tcp_store_byte_at(i64 %add, i64 0), !dbg !75
  %call10 = call i64 @tcp_ptr_to_string(i64 %call), !dbg !76
  %port_str = alloca i64, align 8, !dbg !76
  store i64 %call10, ptr %port_str, align 8, !dbg !76
    #dbg_declare(ptr %port_str, !66, !DIExpression(), !77)
  %result = alloca i64, align 8, !dbg !78
  store i64 0, ptr %result, align 8, !dbg !78, !tbaa !6
    #dbg_declare(ptr %result, !67, !DIExpression(), !79)
  %i = alloca i64, align 8, !dbg !80
  store i64 0, ptr %i, align 8, !dbg !80, !tbaa !6
    #dbg_declare(ptr %i, !68, !DIExpression(), !81)
  br label %while.cond, !dbg !82

while.cond:                                       ; preds = %merge17, %merge8
  %i11 = load i64, ptr %i, align 8, !dbg !82, !tbaa !6
  %lt = icmp slt i64 %i11, %call2, !dbg !82
  %lt.i64 = zext i1 %lt to i64, !dbg !82
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !82
  br i1 %cond12, label %while.body, label %while.end, !dbg !82

while.body:                                       ; preds = %while.cond
  %i13 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %chr = call i64 @byte_at(i64 %call10, i64 %i13), !dbg !83
  %c = alloca i64, align 8, !dbg !83
  store i64 %chr, ptr %c, align 8, !dbg !83
    #dbg_declare(ptr %c, !69, !DIExpression(), !84)
  %ge = icmp sge i64 %chr, 48, !dbg !83
  %ge.i64 = zext i1 %ge to i64, !dbg !83
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !83
  br i1 %cond14, label %then15, label %else16, !dbg !83

while.end:                                        ; preds = %while.cond
  %result29 = load i64, ptr %result, align 8, !dbg !85, !tbaa !6
  ret i64 %result29, !dbg !85

then15:                                           ; preds = %while.body
  %le18 = icmp sle i64 %chr, 57, !dbg !83
  %le.i6419 = zext i1 %le18 to i64, !dbg !83
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !83
  br i1 %cond20, label %then21, label %else22, !dbg !83

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !86

merge17:                                          ; preds = %else16, %merge23
  %ifval26 = phi i64 [ %ifval, %merge23 ], [ 0, %else16 ], !dbg !86
  %i27 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %add28 = add i64 %i27, 1, !dbg !87
  store i64 %add28, ptr %i, align 8, !dbg !87, !tbaa !6
  br label %while.cond, !dbg !87

then21:                                           ; preds = %then15
  %result24 = load i64, ptr %result, align 8, !dbg !86, !tbaa !6
  %mul = mul i64 %result24, 10, !dbg !86
  %sub = sub i64 %chr, 48, !dbg !86
  %add25 = add i64 %mul, %sub, !dbg !86
  store i64 %add25, ptr %result, align 8, !dbg !86, !tbaa !6
  br label %merge23, !dbg !86

else22:                                           ; preds = %then15
  br label %merge23, !dbg !86

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %add25, %then21 ], [ 0, %else22 ], !dbg !86
  br label %merge17, !dbg !86
}

declare i64 @byte_at(i64, i64)

define internal i64 @ntest_tcp_echo() !dbg !88 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !85
  %call1 = call i64 @net_pipe_create(), !dbg !99
  %pipe_packed = alloca i64, align 8, !dbg !99
  store i64 %call1, ptr %pipe_packed, align 8, !dbg !99
    #dbg_declare(ptr %pipe_packed, !90, !DIExpression(), !100)
  %lt = icmp slt i64 %call1, 0, !dbg !99
  %lt.i64 = zext i1 %lt to i64, !dbg !99
  %cond = trunc i64 %lt.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  %call2 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !99
  ret i64 0, !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %div = sdiv i64 %call1, 4294967296, !dbg !102
  %read_fd = alloca i64, align 8, !dbg !102
  store i64 %div, ptr %read_fd, align 8, !dbg !102
    #dbg_declare(ptr %read_fd, !91, !DIExpression(), !103)
  %rem = srem i64 %call1, 4294967296, !dbg !104
  %write_fd = alloca i64, align 8, !dbg !104
  store i64 %rem, ptr %write_fd, align 8, !dbg !104
    #dbg_declare(ptr %write_fd, !92, !DIExpression(), !105)
  %call3 = call i64 @net_fork(), !dbg !106
  %pid = alloca i64, align 8, !dbg !106
  store i64 %call3, ptr %pid, align 8, !dbg !106
    #dbg_declare(ptr %pid, !93, !DIExpression(), !107)
  %lt4 = icmp slt i64 %call3, 0, !dbg !106
  %lt.i645 = zext i1 %lt4 to i64, !dbg !106
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !106
  br i1 %cond6, label %then7, label %else8, !dbg !106

then7:                                            ; preds = %merge
  %call10 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !106
  ret i64 0, !dbg !108

else8:                                            ; preds = %merge
  br label %merge9, !dbg !108

merge9:                                           ; preds = %else8
  %eq = icmp eq i64 %call3, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond11, label %then12, label %else13, !dbg !108

then12:                                           ; preds = %merge9
  %call15 = call i64 @net_close(i64 %div), !dbg !108
  %call16 = call i64 @tcp_listen_loopback(i64 0), !dbg !109
  %server = alloca i64, align 8, !dbg !109
  store i64 %call16, ptr %server, align 8, !dbg !109
    #dbg_declare(ptr %server, !94, !DIExpression(), !110)
  %lt17 = icmp slt i64 %call16, 0, !dbg !109
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !109
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !109
  br i1 %cond19, label %then20, label %else21, !dbg !109

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !111

merge14:                                          ; preds = %else13, %merge22
  %ifval30 = phi i64 [ %call29, %merge22 ], [ 0, %else13 ], !dbg !111
  %call31 = call i64 @net_close(i64 %rem), !dbg !111
  %call32 = call i64 @ntest_read_port(i64 %div), !dbg !112
  %port33 = alloca i64, align 8, !dbg !112
  store i64 %call32, ptr %port33, align 8, !dbg !112
    #dbg_declare(ptr %port33, !96, !DIExpression(), !113)
  %le = icmp sle i64 %call32, 0, !dbg !112
  %le.i64 = zext i1 %le to i64, !dbg !112
  %cond34 = trunc i64 %le.i64 to i1, !dbg !112
  br i1 %cond34, label %then35, label %else36, !dbg !112

then20:                                           ; preds = %then12
  %call23 = call i64 @ntest_write_port(i64 %rem, i64 0), !dbg !109
  %call24 = call i64 @net_exit(i64 1), !dbg !109
  br label %merge22, !dbg !109

else21:                                           ; preds = %then12
  br label %merge22, !dbg !109

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call24, %then20 ], [ 0, %else21 ], !dbg !109
  %call25 = call i64 @tcp_get_port(i64 %call16), !dbg !111
  %port = alloca i64, align 8, !dbg !111
  store i64 %call25, ptr %port, align 8, !dbg !111
    #dbg_declare(ptr %port, !95, !DIExpression(), !114)
  %call26 = call i64 @ntest_write_port(i64 %rem, i64 %call25), !dbg !111
  %call27 = call i64 @tcp_echo_once(i64 %call16), !dbg !111
  %call28 = call i64 @tcp_close_now(i64 %call16), !dbg !111
  %call29 = call i64 @net_exit(i64 0), !dbg !111
  br label %merge14, !dbg !111

then35:                                           ; preds = %merge14
  %call38 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !112
  %call39 = call i64 @net_waitpid(i64 %call3), !dbg !112
  ret i64 0, !dbg !115

else36:                                           ; preds = %merge14
  br label %merge37, !dbg !115

merge37:                                          ; preds = %else36
  %call40 = call i64 @net_sleep_ms(i64 50), !dbg !115
  %call41 = call i64 @tcp_echo_client(i64 %call32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !116
  %response = alloca i64, align 8, !dbg !116
  store i64 %call41, ptr %response, align 8, !dbg !116
    #dbg_declare(ptr %response, !97, !DIExpression(), !117)
  %call42 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), i64 %call41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !116
  %call43 = call i64 @net_waitpid(i64 %call3), !dbg !118
  %status = alloca i64, align 8, !dbg !118
  store i64 %call43, ptr %status, align 8, !dbg !118
    #dbg_declare(ptr %status, !98, !DIExpression(), !119)
  %call44 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), i64 %call43, i64 0), !dbg !118
  ret i64 %call44, !dbg !118
}

define internal i64 @ntest_tcp_multi() !dbg !120 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !118
  %call1 = call i64 @net_pipe_create(), !dbg !133
  %pipe_packed = alloca i64, align 8, !dbg !133
  store i64 %call1, ptr %pipe_packed, align 8, !dbg !133
    #dbg_declare(ptr %pipe_packed, !122, !DIExpression(), !134)
  %lt = icmp slt i64 %call1, 0, !dbg !133
  %lt.i64 = zext i1 %lt to i64, !dbg !133
  %cond = trunc i64 %lt.i64 to i1, !dbg !133
  br i1 %cond, label %then, label %else, !dbg !133

then:                                             ; preds = %entry
  %call2 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !133
  ret i64 0, !dbg !135

else:                                             ; preds = %entry
  br label %merge, !dbg !135

merge:                                            ; preds = %else
  %div = sdiv i64 %call1, 4294967296, !dbg !136
  %read_fd = alloca i64, align 8, !dbg !136
  store i64 %div, ptr %read_fd, align 8, !dbg !136
    #dbg_declare(ptr %read_fd, !123, !DIExpression(), !137)
  %rem = srem i64 %call1, 4294967296, !dbg !138
  %write_fd = alloca i64, align 8, !dbg !138
  store i64 %rem, ptr %write_fd, align 8, !dbg !138
    #dbg_declare(ptr %write_fd, !124, !DIExpression(), !139)
  %call3 = call i64 @net_fork(), !dbg !140
  %pid = alloca i64, align 8, !dbg !140
  store i64 %call3, ptr %pid, align 8, !dbg !140
    #dbg_declare(ptr %pid, !125, !DIExpression(), !141)
  %lt4 = icmp slt i64 %call3, 0, !dbg !140
  %lt.i645 = zext i1 %lt4 to i64, !dbg !140
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !140
  br i1 %cond6, label %then7, label %else8, !dbg !140

then7:                                            ; preds = %merge
  %call10 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !140
  ret i64 0, !dbg !142

else8:                                            ; preds = %merge
  br label %merge9, !dbg !142

merge9:                                           ; preds = %else8
  %eq = icmp eq i64 %call3, 0, !dbg !142
  %eq.i64 = zext i1 %eq to i64, !dbg !142
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !142
  br i1 %cond11, label %then12, label %else13, !dbg !142

then12:                                           ; preds = %merge9
  %call15 = call i64 @net_close(i64 %div), !dbg !142
  %call16 = call i64 @tcp_listen_loopback(i64 0), !dbg !143
  %server = alloca i64, align 8, !dbg !143
  store i64 %call16, ptr %server, align 8, !dbg !143
    #dbg_declare(ptr %server, !126, !DIExpression(), !144)
  %lt17 = icmp slt i64 %call16, 0, !dbg !143
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !143
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !143
  br i1 %cond19, label %then20, label %else21, !dbg !143

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !145

merge14:                                          ; preds = %else13, %merge22
  %ifval32 = phi i64 [ %call31, %merge22 ], [ 0, %else13 ], !dbg !145
  %call33 = call i64 @net_close(i64 %rem), !dbg !145
  %call34 = call i64 @ntest_read_port(i64 %div), !dbg !146
  %port35 = alloca i64, align 8, !dbg !146
  store i64 %call34, ptr %port35, align 8, !dbg !146
    #dbg_declare(ptr %port35, !128, !DIExpression(), !147)
  %le = icmp sle i64 %call34, 0, !dbg !146
  %le.i64 = zext i1 %le to i64, !dbg !146
  %cond36 = trunc i64 %le.i64 to i1, !dbg !146
  br i1 %cond36, label %then37, label %else38, !dbg !146

then20:                                           ; preds = %then12
  %call23 = call i64 @ntest_write_port(i64 %rem, i64 0), !dbg !143
  %call24 = call i64 @net_exit(i64 1), !dbg !143
  br label %merge22, !dbg !143

else21:                                           ; preds = %then12
  br label %merge22, !dbg !143

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call24, %then20 ], [ 0, %else21 ], !dbg !143
  %call25 = call i64 @tcp_get_port(i64 %call16), !dbg !145
  %port = alloca i64, align 8, !dbg !145
  store i64 %call25, ptr %port, align 8, !dbg !145
    #dbg_declare(ptr %port, !127, !DIExpression(), !148)
  %call26 = call i64 @ntest_write_port(i64 %rem, i64 %call25), !dbg !145
  %call27 = call i64 @tcp_echo_once(i64 %call16), !dbg !145
  %call28 = call i64 @tcp_echo_once(i64 %call16), !dbg !145
  %call29 = call i64 @tcp_echo_once(i64 %call16), !dbg !145
  %call30 = call i64 @tcp_close_now(i64 %call16), !dbg !145
  %call31 = call i64 @net_exit(i64 0), !dbg !145
  br label %merge14, !dbg !145

then37:                                           ; preds = %merge14
  %call40 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !146
  %call41 = call i64 @net_waitpid(i64 %call3), !dbg !146
  ret i64 0, !dbg !149

else38:                                           ; preds = %merge14
  br label %merge39, !dbg !149

merge39:                                          ; preds = %else38
  %call42 = call i64 @net_sleep_ms(i64 50), !dbg !149
  %call43 = call i64 @tcp_echo_client(i64 %call34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !150
  %r1 = alloca i64, align 8, !dbg !150
  store i64 %call43, ptr %r1, align 8, !dbg !150
    #dbg_declare(ptr %r1, !129, !DIExpression(), !151)
  %call44 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !150
  %call45 = call i64 @tcp_echo_client(i64 %call34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !152
  %r2 = alloca i64, align 8, !dbg !152
  store i64 %call45, ptr %r2, align 8, !dbg !152
    #dbg_declare(ptr %r2, !130, !DIExpression(), !153)
  %call46 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64), i64 %call45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !152
  %call47 = call i64 @tcp_echo_client(i64 %call34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !154
  %r3 = alloca i64, align 8, !dbg !154
  store i64 %call47, ptr %r3, align 8, !dbg !154
    #dbg_declare(ptr %r3, !131, !DIExpression(), !155)
  %call48 = call i64 @ntest_assert_eq_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), i64 %call47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !154
  %call49 = call i64 @net_waitpid(i64 %call3), !dbg !156
  %status = alloca i64, align 8, !dbg !156
  store i64 %call49, ptr %status, align 8, !dbg !156
    #dbg_declare(ptr %status, !132, !DIExpression(), !157)
  %call50 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64), i64 %call49, i64 0), !dbg !156
  ret i64 %call50, !dbg !156
}

define internal i64 @ntest_tcp_large() !dbg !158 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !156
  %call1 = call i64 @net_pipe_create(), !dbg !170
  %pipe_packed = alloca i64, align 8, !dbg !170
  store i64 %call1, ptr %pipe_packed, align 8, !dbg !170
    #dbg_declare(ptr %pipe_packed, !160, !DIExpression(), !171)
  %lt = icmp slt i64 %call1, 0, !dbg !170
  %lt.i64 = zext i1 %lt to i64, !dbg !170
  %cond = trunc i64 %lt.i64 to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

then:                                             ; preds = %entry
  %call2 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !170
  ret i64 0, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %div = sdiv i64 %call1, 4294967296, !dbg !173
  %read_fd = alloca i64, align 8, !dbg !173
  store i64 %div, ptr %read_fd, align 8, !dbg !173
    #dbg_declare(ptr %read_fd, !161, !DIExpression(), !174)
  %rem = srem i64 %call1, 4294967296, !dbg !175
  %write_fd = alloca i64, align 8, !dbg !175
  store i64 %rem, ptr %write_fd, align 8, !dbg !175
    #dbg_declare(ptr %write_fd, !162, !DIExpression(), !176)
  %call3 = call i64 @net_fork(), !dbg !177
  %pid = alloca i64, align 8, !dbg !177
  store i64 %call3, ptr %pid, align 8, !dbg !177
    #dbg_declare(ptr %pid, !163, !DIExpression(), !178)
  %lt4 = icmp slt i64 %call3, 0, !dbg !177
  %lt.i645 = zext i1 %lt4 to i64, !dbg !177
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !177
  br i1 %cond6, label %then7, label %else8, !dbg !177

then7:                                            ; preds = %merge
  %call10 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !177
  ret i64 0, !dbg !179

else8:                                            ; preds = %merge
  br label %merge9, !dbg !179

merge9:                                           ; preds = %else8
  %eq = icmp eq i64 %call3, 0, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond11, label %then12, label %else13, !dbg !179

then12:                                           ; preds = %merge9
  %call15 = call i64 @net_close(i64 %div), !dbg !179
  %call16 = call i64 @tcp_listen_loopback(i64 0), !dbg !180
  %server = alloca i64, align 8, !dbg !180
  store i64 %call16, ptr %server, align 8, !dbg !180
    #dbg_declare(ptr %server, !164, !DIExpression(), !181)
  %lt17 = icmp slt i64 %call16, 0, !dbg !180
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !180
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !180
  br i1 %cond19, label %then20, label %else21, !dbg !180

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !180

merge14:                                          ; preds = %else13, %merge22
  %ifval30 = phi i64 [ %call29, %merge22 ], [ 0, %else13 ], !dbg !180
  %call31 = call i64 @net_close(i64 %rem), !dbg !180
  %call32 = call i64 @ntest_read_port(i64 %div), !dbg !182
  %port = alloca i64, align 8, !dbg !182
  store i64 %call32, ptr %port, align 8, !dbg !182
    #dbg_declare(ptr %port, !165, !DIExpression(), !183)
  %call33 = call i64 @net_sleep_ms(i64 50), !dbg !182
  %big_msg = alloca i64, align 8, !dbg !184
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64), ptr %big_msg, align 8, !dbg !184, !tbaa !6
    #dbg_declare(ptr %big_msg, !166, !DIExpression(), !185)
  %i = alloca i64, align 8, !dbg !186
  store i64 0, ptr %i, align 8, !dbg !186, !tbaa !6
    #dbg_declare(ptr %i, !167, !DIExpression(), !187)
  br label %while.cond, !dbg !188

then20:                                           ; preds = %then12
  %call23 = call i64 @ntest_write_port(i64 %rem, i64 0), !dbg !180
  %call24 = call i64 @net_exit(i64 1), !dbg !180
  br label %merge22, !dbg !180

else21:                                           ; preds = %then12
  br label %merge22, !dbg !180

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call24, %then20 ], [ 0, %else21 ], !dbg !180
  %call25 = call i64 @tcp_get_port(i64 %call16), !dbg !180
  %call26 = call i64 @ntest_write_port(i64 %rem, i64 %call25), !dbg !180
  %call27 = call i64 @tcp_echo_once(i64 %call16), !dbg !180
  %call28 = call i64 @tcp_close_now(i64 %call16), !dbg !180
  %call29 = call i64 @net_exit(i64 0), !dbg !180
  br label %merge14, !dbg !180

while.cond:                                       ; preds = %while.body, %merge14
  %i34 = load i64, ptr %i, align 8, !dbg !188, !tbaa !6
  %lt35 = icmp slt i64 %i34, 100, !dbg !188
  %lt.i6436 = zext i1 %lt35 to i64, !dbg !188
  %cond37 = trunc i64 %lt.i6436 to i1, !dbg !188
  br i1 %cond37, label %while.body, label %while.end, !dbg !188

while.body:                                       ; preds = %while.cond
  %big_msg38 = load i64, ptr %big_msg, align 8, !dbg !189, !tbaa !6
  %call39 = call i64 @ntest_scat(i64 %big_msg38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !189
  store i64 %call39, ptr %big_msg, align 8, !dbg !189, !tbaa !6
  %i40 = load i64, ptr %i, align 8, !dbg !190, !tbaa !6
  %add = add i64 %i40, 1, !dbg !190
  store i64 %add, ptr %i, align 8, !dbg !190, !tbaa !6
  br label %while.cond, !dbg !190

while.end:                                        ; preds = %while.cond
  %big_msg41 = load i64, ptr %big_msg, align 8, !dbg !191, !tbaa !6
  %call42 = call i64 @tcp_echo_client(i64 %call32, i64 %big_msg41), !dbg !191
  %response = alloca i64, align 8, !dbg !191
  store i64 %call42, ptr %response, align 8, !dbg !191
    #dbg_declare(ptr %response, !168, !DIExpression(), !192)
  %call43 = call i64 @len(i64 %call42), !dbg !191
  %call44 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64), i64 %call43, i64 1000), !dbg !191
  %call45 = call i64 @net_waitpid(i64 %call3), !dbg !193
  %status = alloca i64, align 8, !dbg !193
  store i64 %call45, ptr %status, align 8, !dbg !193
    #dbg_declare(ptr %status, !169, !DIExpression(), !194)
  %call46 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64), i64 %call45, i64 0), !dbg !193
  ret i64 %call46, !dbg !193
}

define internal i64 @ntest_udp_basic() !dbg !195 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !193
  %call1 = call i64 @net_pipe_create(), !dbg !208
  %pipe_packed = alloca i64, align 8, !dbg !208
  store i64 %call1, ptr %pipe_packed, align 8, !dbg !208
    #dbg_declare(ptr %pipe_packed, !197, !DIExpression(), !209)
  %lt = icmp slt i64 %call1, 0, !dbg !208
  %lt.i64 = zext i1 %lt to i64, !dbg !208
  %cond = trunc i64 %lt.i64 to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

then:                                             ; preds = %entry
  %call2 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !208
  ret i64 0, !dbg !210

else:                                             ; preds = %entry
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %div = sdiv i64 %call1, 4294967296, !dbg !211
  %read_fd = alloca i64, align 8, !dbg !211
  store i64 %div, ptr %read_fd, align 8, !dbg !211
    #dbg_declare(ptr %read_fd, !198, !DIExpression(), !212)
  %rem = srem i64 %call1, 4294967296, !dbg !213
  %write_fd = alloca i64, align 8, !dbg !213
  store i64 %rem, ptr %write_fd, align 8, !dbg !213
    #dbg_declare(ptr %write_fd, !199, !DIExpression(), !214)
  %call3 = call i64 @net_fork(), !dbg !215
  %pid = alloca i64, align 8, !dbg !215
  store i64 %call3, ptr %pid, align 8, !dbg !215
    #dbg_declare(ptr %pid, !200, !DIExpression(), !216)
  %lt4 = icmp slt i64 %call3, 0, !dbg !215
  %lt.i645 = zext i1 %lt4 to i64, !dbg !215
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !215
  br i1 %cond6, label %then7, label %else8, !dbg !215

then7:                                            ; preds = %merge
  %call10 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !215
  ret i64 0, !dbg !217

else8:                                            ; preds = %merge
  br label %merge9, !dbg !217

merge9:                                           ; preds = %else8
  %eq = icmp eq i64 %call3, 0, !dbg !217
  %eq.i64 = zext i1 %eq to i64, !dbg !217
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !217
  br i1 %cond11, label %then12, label %else13, !dbg !217

then12:                                           ; preds = %merge9
  %call15 = call i64 @net_close(i64 %div), !dbg !217
  %call16 = call i64 @udp_bind_loopback(i64 0), !dbg !218
  %srv = alloca i64, align 8, !dbg !218
  store i64 %call16, ptr %srv, align 8, !dbg !218
    #dbg_declare(ptr %srv, !201, !DIExpression(), !219)
  %lt17 = icmp slt i64 %call16, 0, !dbg !218
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !218
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !218
  br i1 %cond19, label %then20, label %else21, !dbg !218

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !220

merge14:                                          ; preds = %else13, %merge32
  %ifval37 = phi i64 [ %call36, %merge32 ], [ 0, %else13 ], !dbg !220
  %call38 = call i64 @net_close(i64 %rem), !dbg !220
  %call39 = call i64 @ntest_read_port(i64 %div), !dbg !221
  %srv_port40 = alloca i64, align 8, !dbg !221
  store i64 %call39, ptr %srv_port40, align 8, !dbg !221
    #dbg_declare(ptr %srv_port40, !204, !DIExpression(), !222)
  %le = icmp sle i64 %call39, 0, !dbg !221
  %le.i64 = zext i1 %le to i64, !dbg !221
  %cond41 = trunc i64 %le.i64 to i1, !dbg !221
  br i1 %cond41, label %then42, label %else43, !dbg !221

then20:                                           ; preds = %then12
  %call23 = call i64 @ntest_write_port(i64 %rem, i64 0), !dbg !218
  %call24 = call i64 @net_exit(i64 1), !dbg !218
  br label %merge22, !dbg !218

else21:                                           ; preds = %then12
  br label %merge22, !dbg !218

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call24, %then20 ], [ 0, %else21 ], !dbg !218
  %call25 = call i64 @udp_get_port(i64 %call16), !dbg !223
  %srv_port = alloca i64, align 8, !dbg !223
  store i64 %call25, ptr %srv_port, align 8, !dbg !223
    #dbg_declare(ptr %srv_port, !202, !DIExpression(), !224)
  %call26 = call i64 @ntest_write_port(i64 %rem, i64 %call25), !dbg !223
  %call27 = call i64 @udp_recv_str(i64 %call16, i64 4096), !dbg !220
  %msg = alloca i64, align 8, !dbg !220
  store i64 %call27, ptr %msg, align 8, !dbg !220
    #dbg_declare(ptr %msg, !203, !DIExpression(), !225)
  %call28 = call i64 @len(i64 %call27), !dbg !220
  %gt = icmp sgt i64 %call28, 0, !dbg !220
  %gt.i64 = zext i1 %gt to i64, !dbg !220
  %cond29 = trunc i64 %gt.i64 to i1, !dbg !220
  br i1 %cond29, label %then30, label %else31, !dbg !220

then30:                                           ; preds = %merge22
  %call33 = call i64 @print(i64 %call27), !dbg !220
  br label %merge32, !dbg !220

else31:                                           ; preds = %merge22
  br label %merge32, !dbg !220

merge32:                                          ; preds = %else31, %then30
  %ifval34 = phi i64 [ %call33, %then30 ], [ 0, %else31 ], !dbg !220
  %call35 = call i64 @udp_close(i64 %call16), !dbg !220
  %call36 = call i64 @net_exit(i64 0), !dbg !220
  br label %merge14, !dbg !220

then42:                                           ; preds = %merge14
  %call45 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !221
  %call46 = call i64 @net_waitpid(i64 %call3), !dbg !221
  ret i64 0, !dbg !226

else43:                                           ; preds = %merge14
  br label %merge44, !dbg !226

merge44:                                          ; preds = %else43
  %call47 = call i64 @net_sleep_ms(i64 50), !dbg !226
  %call48 = call i64 @udp_bind_loopback(i64 0), !dbg !227
  %client_fd = alloca i64, align 8, !dbg !227
  store i64 %call48, ptr %client_fd, align 8, !dbg !227
    #dbg_declare(ptr %client_fd, !205, !DIExpression(), !228)
  %lt49 = icmp slt i64 %call48, 0, !dbg !227
  %lt.i6450 = zext i1 %lt49 to i64, !dbg !227
  %cond51 = trunc i64 %lt.i6450 to i1, !dbg !227
  br i1 %cond51, label %then52, label %else53, !dbg !227

then52:                                           ; preds = %merge44
  %call55 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !227
  %call56 = call i64 @net_waitpid(i64 %call3), !dbg !227
  ret i64 0, !dbg !229

else53:                                           ; preds = %merge44
  br label %merge54, !dbg !229

merge54:                                          ; preds = %else53
  %call57 = call i64 @net_inaddr_loopback(), !dbg !230
  %call58 = call i64 @udp_send_str(i64 %call48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64), i64 %call57, i64 %call39), !dbg !230
  %sent = alloca i64, align 8, !dbg !230
  store i64 %call58, ptr %sent, align 8, !dbg !230
    #dbg_declare(ptr %sent, !206, !DIExpression(), !231)
  %gt59 = icmp sgt i64 %call58, 0, !dbg !230
  %gt.i6460 = zext i1 %gt59 to i64, !dbg !230
  %cond61 = trunc i64 %gt.i6460 to i1, !dbg !230
  br i1 %cond61, label %then62, label %else63, !dbg !230

then62:                                           ; preds = %merge54
  %call65 = call i64 @ntest_ok(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !230
  br label %merge64, !dbg !230

else63:                                           ; preds = %merge54
  br label %merge64, !dbg !230

merge64:                                          ; preds = %else63, %then62
  %ifval66 = phi i64 [ %call65, %then62 ], [ 0, %else63 ], !dbg !230
  %le67 = icmp sle i64 %call58, 0, !dbg !230
  %le.i6468 = zext i1 %le67 to i64, !dbg !230
  %cond69 = trunc i64 %le.i6468 to i1, !dbg !230
  br i1 %cond69, label %then70, label %else71, !dbg !230

then70:                                           ; preds = %merge64
  %call73 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !230
  br label %merge72, !dbg !230

else71:                                           ; preds = %merge64
  br label %merge72, !dbg !230

merge72:                                          ; preds = %else71, %then70
  %ifval74 = phi i64 [ %call73, %then70 ], [ 0, %else71 ], !dbg !230
  %call75 = call i64 @udp_close(i64 %call48), !dbg !230
  %call76 = call i64 @net_waitpid(i64 %call3), !dbg !232
  %status = alloca i64, align 8, !dbg !232
  store i64 %call76, ptr %status, align 8, !dbg !232
    #dbg_declare(ptr %status, !207, !DIExpression(), !233)
  %call77 = call i64 @ntest_assert_eq_i64(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64), i64 %call76, i64 0), !dbg !232
  ret i64 %call77, !dbg !232
}

define internal i64 @ntest_socket_errors() !dbg !234 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !232
  %call1 = call i64 @tcp_connect_loopback(i64 1), !dbg !238
  %fd = alloca i64, align 8, !dbg !238
  store i64 %call1, ptr %fd, align 8, !dbg !238
    #dbg_declare(ptr %fd, !236, !DIExpression(), !239)
  %lt = icmp slt i64 %call1, 0, !dbg !238
  %lt.i64 = zext i1 %lt to i64, !dbg !238
  %cond = trunc i64 %lt.i64 to i1, !dbg !238
  br i1 %cond, label %then, label %else, !dbg !238

then:                                             ; preds = %entry
  %call2 = call i64 @ntest_ok(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !238
  br label %merge, !dbg !238

else:                                             ; preds = %entry
  br label %merge, !dbg !238

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !238
  %ge = icmp sge i64 %call1, 0, !dbg !238
  %ge.i64 = zext i1 %ge to i64, !dbg !238
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !238
  br i1 %cond3, label %then4, label %else5, !dbg !238

then4:                                            ; preds = %merge
  %call7 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64)), !dbg !238
  %call8 = call i64 @tcp_close_now(i64 %call1), !dbg !238
  br label %merge6, !dbg !238

else5:                                            ; preds = %merge
  br label %merge6, !dbg !238

merge6:                                           ; preds = %else5, %then4
  %ifval9 = phi i64 [ %call8, %then4 ], [ 0, %else5 ], !dbg !238
  %call10 = call i64 @net_close(i64 999999), !dbg !240
  %r = alloca i64, align 8, !dbg !240
  store i64 %call10, ptr %r, align 8, !dbg !240
    #dbg_declare(ptr %r, !237, !DIExpression(), !241)
  %lt11 = icmp slt i64 %call10, 0, !dbg !240
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !240
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !240
  br i1 %cond13, label %then14, label %else15, !dbg !240

then14:                                           ; preds = %merge6
  %call17 = call i64 @ntest_ok(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64)), !dbg !240
  br label %merge16, !dbg !240

else15:                                           ; preds = %merge6
  br label %merge16, !dbg !240

merge16:                                          ; preds = %else15, %then14
  %ifval18 = phi i64 [ %call17, %then14 ], [ 0, %else15 ], !dbg !240
  %ge19 = icmp sge i64 %call10, 0, !dbg !240
  %ge.i6420 = zext i1 %ge19 to i64, !dbg !240
  %cond21 = trunc i64 %ge.i6420 to i1, !dbg !240
  br i1 %cond21, label %then22, label %else23, !dbg !240

then22:                                           ; preds = %merge16
  %call25 = call i64 @ntest_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !240
  br label %merge24, !dbg !240

else23:                                           ; preds = %merge16
  br label %merge24, !dbg !240

merge24:                                          ; preds = %else23, %then22
  %ifval26 = phi i64 [ %call25, %then22 ], [ 0, %else23 ], !dbg !240
  ret i64 %ifval26, !dbg !240
}

define i64 @run_net_test(i64 %0) !dbg !242 {
entry:
  %argc = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %argc, align 8, !dbg !240
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64)), !dbg !240
  %call1 = call i64 @ntest_addr_tests(), !dbg !240
  %call2 = call i64 @ntest_socket_errors(), !dbg !240
  %call3 = call i64 @ntest_tcp_echo(), !dbg !240
  %call4 = call i64 @ntest_tcp_multi(), !dbg !240
  %call5 = call i64 @ntest_tcp_large(), !dbg !240
  %call6 = call i64 @ntest_udp_basic(), !dbg !240
  %call7 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64)), !dbg !240
  %call8 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64)), !dbg !240
  %ntest_pass_count = load i64, ptr @ntest_pass_count, align 8, !dbg !240, !tbaa !6
  %call9 = call i64 @ntest_i64_to_str(i64 %ntest_pass_count), !dbg !240
  %call10 = call i64 @print(i64 %call9), !dbg !240
  %call11 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64)), !dbg !240
  %ntest_fail_count = load i64, ptr @ntest_fail_count, align 8, !dbg !240, !tbaa !6
  %call12 = call i64 @ntest_i64_to_str(i64 %ntest_fail_count), !dbg !240
  %call13 = call i64 @print(i64 %call12), !dbg !240
  %call14 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64)), !dbg !240
  %ntest_fail_count15 = load i64, ptr @ntest_fail_count, align 8, !dbg !240, !tbaa !6
  %gt = icmp sgt i64 %ntest_fail_count15, 0, !dbg !240
  %gt.i64 = zext i1 %gt to i64, !dbg !240
  %cond = trunc i64 %gt.i64 to i1, !dbg !240
  br i1 %cond, label %then, label %else, !dbg !240

then:                                             ; preds = %entry
  %call16 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64)), !dbg !240
  br label %merge, !dbg !240

else:                                             ; preds = %entry
  br label %merge, !dbg !240

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call16, %then ], [ 0, %else ], !dbg !240
  %ntest_fail_count17 = load i64, ptr @ntest_fail_count, align 8, !dbg !240, !tbaa !6
  %eq = icmp eq i64 %ntest_fail_count17, 0, !dbg !240
  %eq.i64 = zext i1 %eq to i64, !dbg !240
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !240
  br i1 %cond18, label %then19, label %else20, !dbg !240

then19:                                           ; preds = %merge
  %call22 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64)), !dbg !240
  br label %merge21, !dbg !240

else20:                                           ; preds = %merge
  br label %merge21, !dbg !240

merge21:                                          ; preds = %else20, %then19
  %ifval23 = phi i64 [ %call22, %then19 ], [ 0, %else20 ], !dbg !240
  ret i64 %ifval23, !dbg !240
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/net_test.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ntest_scat", linkageName: "ntest_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 65, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "ntest_i64_to_str", linkageName: "ntest_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17}
!12 = !DILocalVariable(name: "n", scope: !10, file: !1, line: 70, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "digits", scope: !10, file: !1, line: 72, type: !13)
!15 = !DILocalVariable(name: "buf", scope: !10, file: !1, line: 73, type: !13)
!16 = !DILocalVariable(name: "d", scope: !10, file: !1, line: 75, type: !13)
!17 = !DILocalVariable(name: "ch", scope: !10, file: !1, line: 76, type: !13)
!18 = !DILocation(line: 69, column: 19, scope: !10)
!19 = !DILocation(line: 70, column: 5, scope: !10)
!20 = !DILocation(line: 70, scope: !10)
!21 = !DILocation(line: 71, column: 18, scope: !10)
!22 = !DILocation(line: 72, column: 5, scope: !10)
!23 = !DILocation(line: 72, scope: !10)
!24 = !DILocation(line: 73, column: 5, scope: !10)
!25 = !DILocation(line: 73, scope: !10)
!26 = !DILocation(line: 74, column: 5, scope: !10)
!27 = !DILocation(line: 75, column: 9, scope: !10)
!28 = !DILocation(line: 75, scope: !10)
!29 = !DILocation(line: 76, column: 9, scope: !10)
!30 = !DILocation(line: 76, scope: !10)
!31 = !DILocation(line: 77, column: 13, scope: !10)
!32 = !DILocation(line: 78, column: 11, scope: !10)
!33 = !DILocation(line: 80, column: 22, scope: !10)
!34 = !DILocation(line: 81, column: 5, scope: !10)
!35 = distinct !DISubprogram(name: "ntest_ok", linkageName: "ntest_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 92, column: 22, scope: !35)
!37 = distinct !DISubprogram(name: "ntest_fail", linkageName: "ntest_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 100, column: 22, scope: !37)
!39 = distinct !DISubprogram(name: "ntest_assert_eq_str", linkageName: "ntest_assert_eq_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "msg", scope: !39, file: !1, line: 108, type: !13)
!42 = !DILocation(line: 108, column: 9, scope: !39)
!43 = !DILocation(line: 108, scope: !39)
!44 = !DILocation(line: 109, column: 13, scope: !39)
!45 = !DILocation(line: 110, column: 13, scope: !39)
!46 = !DILocation(line: 111, column: 13, scope: !39)
!47 = distinct !DISubprogram(name: "ntest_assert_eq_i64", linkageName: "ntest_assert_eq_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49}
!49 = !DILocalVariable(name: "msg", scope: !47, file: !1, line: 121, type: !13)
!50 = !DILocation(line: 121, column: 9, scope: !47)
!51 = !DILocation(line: 121, scope: !47)
!52 = !DILocation(line: 122, column: 13, scope: !47)
!53 = !DILocation(line: 123, column: 13, scope: !47)
!54 = distinct !DISubprogram(name: "ntest_assert_true", linkageName: "ntest_assert_true", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = distinct !DISubprogram(name: "ntest_assert_false", linkageName: "ntest_assert_false", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = distinct !DISubprogram(name: "ntest_addr_tests", linkageName: "ntest_addr_tests", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = distinct !DISubprogram(name: "ntest_write_port", linkageName: "ntest_write_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "port_str", scope: !57, file: !1, line: 203, type: !13)
!60 = !DILocation(line: 203, column: 5, scope: !57)
!61 = !DILocation(line: 203, scope: !57)
!62 = distinct !DISubprogram(name: "ntest_read_port", linkageName: "ntest_read_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67, !68, !69}
!64 = !DILocalVariable(name: "buf", scope: !62, file: !1, line: 210, type: !13)
!65 = !DILocalVariable(name: "n", scope: !62, file: !1, line: 212, type: !13)
!66 = !DILocalVariable(name: "port_str", scope: !62, file: !1, line: 216, type: !13)
!67 = !DILocalVariable(name: "result", scope: !62, file: !1, line: 218, type: !13)
!68 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 219, type: !13)
!69 = !DILocalVariable(name: "c", scope: !62, file: !1, line: 221, type: !13)
!70 = !DILocation(line: 210, column: 5, scope: !62)
!71 = !DILocation(line: 210, scope: !62)
!72 = !DILocation(line: 211, column: 19, scope: !62)
!73 = !DILocation(line: 212, column: 5, scope: !62)
!74 = !DILocation(line: 212, scope: !62)
!75 = !DILocation(line: 214, column: 17, scope: !62)
!76 = !DILocation(line: 216, column: 5, scope: !62)
!77 = !DILocation(line: 216, scope: !62)
!78 = !DILocation(line: 218, column: 5, scope: !62)
!79 = !DILocation(line: 218, scope: !62)
!80 = !DILocation(line: 219, column: 5, scope: !62)
!81 = !DILocation(line: 219, scope: !62)
!82 = !DILocation(line: 220, column: 5, scope: !62)
!83 = !DILocation(line: 221, column: 9, scope: !62)
!84 = !DILocation(line: 221, scope: !62)
!85 = !DILocation(line: 229, column: 5, scope: !62)
!86 = !DILocation(line: 224, column: 24, scope: !62)
!87 = !DILocation(line: 227, column: 11, scope: !62)
!88 = distinct !DISubprogram(name: "ntest_tcp_echo", linkageName: "ntest_tcp_echo", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96, !97, !98}
!90 = !DILocalVariable(name: "pipe_packed", scope: !88, file: !1, line: 238, type: !13)
!91 = !DILocalVariable(name: "read_fd", scope: !88, file: !1, line: 244, type: !13)
!92 = !DILocalVariable(name: "write_fd", scope: !88, file: !1, line: 245, type: !13)
!93 = !DILocalVariable(name: "pid", scope: !88, file: !1, line: 247, type: !13)
!94 = !DILocalVariable(name: "server", scope: !88, file: !1, line: 256, type: !13)
!95 = !DILocalVariable(name: "port", scope: !88, file: !1, line: 261, type: !13)
!96 = !DILocalVariable(name: "port", scope: !88, file: !1, line: 272, type: !13)
!97 = !DILocalVariable(name: "response", scope: !88, file: !1, line: 282, type: !13)
!98 = !DILocalVariable(name: "status", scope: !88, file: !1, line: 285, type: !13)
!99 = !DILocation(line: 238, column: 5, scope: !88)
!100 = !DILocation(line: 238, scope: !88)
!101 = !DILocation(line: 241, column: 9, scope: !88)
!102 = !DILocation(line: 244, column: 5, scope: !88)
!103 = !DILocation(line: 244, scope: !88)
!104 = !DILocation(line: 245, column: 5, scope: !88)
!105 = !DILocation(line: 245, scope: !88)
!106 = !DILocation(line: 247, column: 5, scope: !88)
!107 = !DILocation(line: 247, scope: !88)
!108 = !DILocation(line: 250, column: 9, scope: !88)
!109 = !DILocation(line: 256, column: 9, scope: !88)
!110 = !DILocation(line: 256, scope: !88)
!111 = !DILocation(line: 261, column: 9, scope: !88)
!112 = !DILocation(line: 272, column: 5, scope: !88)
!113 = !DILocation(line: 272, scope: !88)
!114 = !DILocation(line: 261, scope: !88)
!115 = !DILocation(line: 276, column: 9, scope: !88)
!116 = !DILocation(line: 282, column: 5, scope: !88)
!117 = !DILocation(line: 282, scope: !88)
!118 = !DILocation(line: 285, column: 5, scope: !88)
!119 = !DILocation(line: 285, scope: !88)
!120 = distinct !DISubprogram(name: "ntest_tcp_multi", linkageName: "ntest_tcp_multi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132}
!122 = !DILocalVariable(name: "pipe_packed", scope: !120, file: !1, line: 294, type: !13)
!123 = !DILocalVariable(name: "read_fd", scope: !120, file: !1, line: 299, type: !13)
!124 = !DILocalVariable(name: "write_fd", scope: !120, file: !1, line: 300, type: !13)
!125 = !DILocalVariable(name: "pid", scope: !120, file: !1, line: 302, type: !13)
!126 = !DILocalVariable(name: "server", scope: !120, file: !1, line: 311, type: !13)
!127 = !DILocalVariable(name: "port", scope: !120, file: !1, line: 316, type: !13)
!128 = !DILocalVariable(name: "port", scope: !120, file: !1, line: 328, type: !13)
!129 = !DILocalVariable(name: "r1", scope: !120, file: !1, line: 337, type: !13)
!130 = !DILocalVariable(name: "r2", scope: !120, file: !1, line: 340, type: !13)
!131 = !DILocalVariable(name: "r3", scope: !120, file: !1, line: 343, type: !13)
!132 = !DILocalVariable(name: "status", scope: !120, file: !1, line: 346, type: !13)
!133 = !DILocation(line: 294, column: 5, scope: !120)
!134 = !DILocation(line: 294, scope: !120)
!135 = !DILocation(line: 297, column: 9, scope: !120)
!136 = !DILocation(line: 299, column: 5, scope: !120)
!137 = !DILocation(line: 299, scope: !120)
!138 = !DILocation(line: 300, column: 5, scope: !120)
!139 = !DILocation(line: 300, scope: !120)
!140 = !DILocation(line: 302, column: 5, scope: !120)
!141 = !DILocation(line: 302, scope: !120)
!142 = !DILocation(line: 305, column: 9, scope: !120)
!143 = !DILocation(line: 311, column: 9, scope: !120)
!144 = !DILocation(line: 311, scope: !120)
!145 = !DILocation(line: 316, column: 9, scope: !120)
!146 = !DILocation(line: 328, column: 5, scope: !120)
!147 = !DILocation(line: 328, scope: !120)
!148 = !DILocation(line: 316, scope: !120)
!149 = !DILocation(line: 332, column: 9, scope: !120)
!150 = !DILocation(line: 337, column: 5, scope: !120)
!151 = !DILocation(line: 337, scope: !120)
!152 = !DILocation(line: 340, column: 5, scope: !120)
!153 = !DILocation(line: 340, scope: !120)
!154 = !DILocation(line: 343, column: 5, scope: !120)
!155 = !DILocation(line: 343, scope: !120)
!156 = !DILocation(line: 346, column: 5, scope: !120)
!157 = !DILocation(line: 346, scope: !120)
!158 = distinct !DISubprogram(name: "ntest_tcp_large", linkageName: "ntest_tcp_large", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163, !164, !165, !166, !167, !168, !169}
!160 = !DILocalVariable(name: "pipe_packed", scope: !158, file: !1, line: 355, type: !13)
!161 = !DILocalVariable(name: "read_fd", scope: !158, file: !1, line: 360, type: !13)
!162 = !DILocalVariable(name: "write_fd", scope: !158, file: !1, line: 361, type: !13)
!163 = !DILocalVariable(name: "pid", scope: !158, file: !1, line: 363, type: !13)
!164 = !DILocalVariable(name: "server", scope: !158, file: !1, line: 371, type: !13)
!165 = !DILocalVariable(name: "port", scope: !158, file: !1, line: 383, type: !13)
!166 = !DILocalVariable(name: "big_msg", scope: !158, file: !1, line: 387, type: !13)
!167 = !DILocalVariable(name: "i", scope: !158, file: !1, line: 388, type: !13)
!168 = !DILocalVariable(name: "response", scope: !158, file: !1, line: 393, type: !13)
!169 = !DILocalVariable(name: "status", scope: !158, file: !1, line: 396, type: !13)
!170 = !DILocation(line: 355, column: 5, scope: !158)
!171 = !DILocation(line: 355, scope: !158)
!172 = !DILocation(line: 358, column: 9, scope: !158)
!173 = !DILocation(line: 360, column: 5, scope: !158)
!174 = !DILocation(line: 360, scope: !158)
!175 = !DILocation(line: 361, column: 5, scope: !158)
!176 = !DILocation(line: 361, scope: !158)
!177 = !DILocation(line: 363, column: 5, scope: !158)
!178 = !DILocation(line: 363, scope: !158)
!179 = !DILocation(line: 366, column: 9, scope: !158)
!180 = !DILocation(line: 371, column: 9, scope: !158)
!181 = !DILocation(line: 371, scope: !158)
!182 = !DILocation(line: 383, column: 5, scope: !158)
!183 = !DILocation(line: 383, scope: !158)
!184 = !DILocation(line: 387, column: 5, scope: !158)
!185 = !DILocation(line: 387, scope: !158)
!186 = !DILocation(line: 388, column: 5, scope: !158)
!187 = !DILocation(line: 388, scope: !158)
!188 = !DILocation(line: 389, column: 5, scope: !158)
!189 = !DILocation(line: 390, column: 17, scope: !158)
!190 = !DILocation(line: 391, column: 11, scope: !158)
!191 = !DILocation(line: 393, column: 5, scope: !158)
!192 = !DILocation(line: 393, scope: !158)
!193 = !DILocation(line: 396, column: 5, scope: !158)
!194 = !DILocation(line: 396, scope: !158)
!195 = distinct !DISubprogram(name: "ntest_udp_basic", linkageName: "ntest_udp_basic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207}
!197 = !DILocalVariable(name: "pipe_packed", scope: !195, file: !1, line: 405, type: !13)
!198 = !DILocalVariable(name: "read_fd", scope: !195, file: !1, line: 410, type: !13)
!199 = !DILocalVariable(name: "write_fd", scope: !195, file: !1, line: 411, type: !13)
!200 = !DILocalVariable(name: "pid", scope: !195, file: !1, line: 413, type: !13)
!201 = !DILocalVariable(name: "srv", scope: !195, file: !1, line: 422, type: !13)
!202 = !DILocalVariable(name: "srv_port", scope: !195, file: !1, line: 427, type: !13)
!203 = !DILocalVariable(name: "msg", scope: !195, file: !1, line: 431, type: !13)
!204 = !DILocalVariable(name: "srv_port", scope: !195, file: !1, line: 447, type: !13)
!205 = !DILocalVariable(name: "client_fd", scope: !195, file: !1, line: 456, type: !13)
!206 = !DILocalVariable(name: "sent", scope: !195, file: !1, line: 463, type: !13)
!207 = !DILocalVariable(name: "status", scope: !195, file: !1, line: 472, type: !13)
!208 = !DILocation(line: 405, column: 5, scope: !195)
!209 = !DILocation(line: 405, scope: !195)
!210 = !DILocation(line: 408, column: 9, scope: !195)
!211 = !DILocation(line: 410, column: 5, scope: !195)
!212 = !DILocation(line: 410, scope: !195)
!213 = !DILocation(line: 411, column: 5, scope: !195)
!214 = !DILocation(line: 411, scope: !195)
!215 = !DILocation(line: 413, column: 5, scope: !195)
!216 = !DILocation(line: 413, scope: !195)
!217 = !DILocation(line: 416, column: 9, scope: !195)
!218 = !DILocation(line: 422, column: 9, scope: !195)
!219 = !DILocation(line: 422, scope: !195)
!220 = !DILocation(line: 431, column: 9, scope: !195)
!221 = !DILocation(line: 447, column: 5, scope: !195)
!222 = !DILocation(line: 447, scope: !195)
!223 = !DILocation(line: 427, column: 9, scope: !195)
!224 = !DILocation(line: 427, scope: !195)
!225 = !DILocation(line: 431, scope: !195)
!226 = !DILocation(line: 451, column: 9, scope: !195)
!227 = !DILocation(line: 456, column: 5, scope: !195)
!228 = !DILocation(line: 456, scope: !195)
!229 = !DILocation(line: 460, column: 9, scope: !195)
!230 = !DILocation(line: 463, column: 5, scope: !195)
!231 = !DILocation(line: 463, scope: !195)
!232 = !DILocation(line: 472, column: 5, scope: !195)
!233 = !DILocation(line: 472, scope: !195)
!234 = distinct !DISubprogram(name: "ntest_socket_errors", linkageName: "ntest_socket_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !235)
!235 = !{!236, !237}
!236 = !DILocalVariable(name: "fd", scope: !234, file: !1, line: 482, type: !13)
!237 = !DILocalVariable(name: "r", scope: !234, file: !1, line: 492, type: !13)
!238 = !DILocation(line: 482, column: 5, scope: !234)
!239 = !DILocation(line: 482, scope: !234)
!240 = !DILocation(line: 492, column: 5, scope: !234)
!241 = !DILocation(line: 492, scope: !234)
!242 = distinct !DISubprogram(name: "run_net_test", linkageName: "run_net_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
