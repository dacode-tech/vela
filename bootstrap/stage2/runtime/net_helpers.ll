; net_helpers.ll -- BSD socket syscall wrappers for Vela networking
; Provides combined operations with proper i32 types (macOS ABI).
; All functions accept/return i64 for velac1 compatibility.

; --- libc declarations ---
declare i32 @socket(i32, i32, i32)
declare i32 @bind(i32, ptr, i32)
declare i32 @listen(i32, i32)
declare i32 @accept(i32, ptr, ptr)
declare i32 @connect(i32, ptr, i32)
declare i64 @send(i32, ptr, i64, i32)
declare i64 @recv(i32, ptr, i64, i32)
declare i32 @close(i32)
declare i32 @setsockopt(i32, i32, i32, ptr, i32)
declare i32 @getsockname(i32, ptr, ptr)
declare i32 @shutdown(i32, i32)
declare i32 @fork()
declare i32 @waitpid(i32, ptr, i32)
declare i32 @pipe(ptr)
declare i64 @write(i32, ptr, i64)
declare i64 @read(i32, ptr, i64)
declare i32 @usleep(i32)
declare ptr @memset(ptr, i32, i64)
declare ptr @__vela_page_alloc(i64)

; --- Constants (macOS) ---
; AF_INET = 2, SOCK_STREAM = 1, SOCK_DGRAM = 2
; SOL_SOCKET = 0xFFFF (65535), SO_REUSEADDR = 4
; SHUT_RDWR = 2
; sockaddr_in: { u8 sin_len, u8 sin_family, u16 sin_port, u32 sin_addr, u8[8] zero }

; Helper: build sockaddr_in on stack, return ptr
; macOS sockaddr_in: [len=16, family=2, port_hi, port_lo, ip bytes..., 8 zeros]
; ip is in host order (e.g., 127.0.0.1 = 0x7f000001)
; port is converted to network byte order internally

; --- TCP Operations ---

; net_tcp_listen(ip_u32: i64, port: i64, backlog: i64) -> server_fd or -1
define i64 @net_tcp_listen(i64 %ip, i64 %port, i64 %backlog) {
  ; Create socket
  %fd = call i32 @socket(i32 2, i32 1, i32 0)
  %fd_neg = icmp slt i32 %fd, 0
  br i1 %fd_neg, label %err, label %set_reuse

set_reuse:
  ; SO_REUSEADDR
  %one = alloca i32, align 4
  store i32 1, ptr %one, align 4
  call i32 @setsockopt(i32 %fd, i32 65535, i32 4, ptr %one, i32 4)

  ; Build sockaddr_in
  %addr = alloca [16 x i8], align 4
  call ptr @memset(ptr %addr, i32 0, i64 16)

  ; sin_len = 16 (macOS)
  %p_len = getelementptr [16 x i8], ptr %addr, i32 0, i32 0
  store i8 16, ptr %p_len

  ; sin_family = AF_INET = 2
  %p_fam = getelementptr [16 x i8], ptr %addr, i32 0, i32 1
  store i8 2, ptr %p_fam

  ; sin_port (network byte order = big endian)
  %port32 = trunc i64 %port to i32
  %port_hi = lshr i32 %port32, 8
  %port_lo = and i32 %port32, 255
  %port_hi8 = trunc i32 %port_hi to i8
  %port_lo8 = trunc i32 %port_lo to i8
  %p_port_hi = getelementptr [16 x i8], ptr %addr, i32 0, i32 2
  store i8 %port_hi8, ptr %p_port_hi
  %p_port_lo = getelementptr [16 x i8], ptr %addr, i32 0, i32 3
  store i8 %port_lo8, ptr %p_port_lo

  ; sin_addr (network byte order)
  %ip32 = trunc i64 %ip to i32
  %ip_b0 = lshr i32 %ip32, 24
  %ip_b1_raw1 = lshr i32 %ip32, 16
  %ip_b1 = and i32 %ip_b1_raw1, 255
  %ip_b2_raw1 = lshr i32 %ip32, 8
  %ip_b2 = and i32 %ip_b2_raw1, 255
  %ip_b3 = and i32 %ip32, 255
  %ip_b0_8 = trunc i32 %ip_b0 to i8
  %ip_b1_8 = trunc i32 %ip_b1 to i8
  %ip_b2_8 = trunc i32 %ip_b2 to i8
  %ip_b3_8 = trunc i32 %ip_b3 to i8
  %p_ip0 = getelementptr [16 x i8], ptr %addr, i32 0, i32 4
  store i8 %ip_b0_8, ptr %p_ip0
  %p_ip1 = getelementptr [16 x i8], ptr %addr, i32 0, i32 5
  store i8 %ip_b1_8, ptr %p_ip1
  %p_ip2 = getelementptr [16 x i8], ptr %addr, i32 0, i32 6
  store i8 %ip_b2_8, ptr %p_ip2
  %p_ip3 = getelementptr [16 x i8], ptr %addr, i32 0, i32 7
  store i8 %ip_b3_8, ptr %p_ip3

  ; bind()
  %br = call i32 @bind(i32 %fd, ptr %addr, i32 16)
  %br_neg = icmp slt i32 %br, 0
  br i1 %br_neg, label %err_close, label %do_listen

do_listen:
  %bl = trunc i64 %backlog to i32
  %lr = call i32 @listen(i32 %fd, i32 %bl)
  %lr_neg = icmp slt i32 %lr, 0
  br i1 %lr_neg, label %err_close, label %ok

ok:
  %fd64 = sext i32 %fd to i64
  ret i64 %fd64

err_close:
  call i32 @close(i32 %fd)
  br label %err
err:
  ret i64 -1
}

; net_tcp_accept(server_fd: i64) -> client_fd or -1
define i64 @net_tcp_accept(i64 %sfd) {
  %fd32 = trunc i64 %sfd to i32
  %client = call i32 @accept(i32 %fd32, ptr null, ptr null)
  %r = sext i32 %client to i64
  ret i64 %r
}

; net_tcp_connect(ip_u32: i64, port: i64) -> fd or -1
define i64 @net_tcp_connect(i64 %ip, i64 %port) {
  %fd = call i32 @socket(i32 2, i32 1, i32 0)
  %fd_neg = icmp slt i32 %fd, 0
  br i1 %fd_neg, label %err, label %build_addr

build_addr:
  %addr = alloca [16 x i8], align 4
  call ptr @memset(ptr %addr, i32 0, i64 16)

  %p_len = getelementptr [16 x i8], ptr %addr, i32 0, i32 0
  store i8 16, ptr %p_len
  %p_fam = getelementptr [16 x i8], ptr %addr, i32 0, i32 1
  store i8 2, ptr %p_fam

  %port32 = trunc i64 %port to i32
  %port_hi = lshr i32 %port32, 8
  %port_lo = and i32 %port32, 255
  %port_hi8 = trunc i32 %port_hi to i8
  %port_lo8 = trunc i32 %port_lo to i8
  %p_port_hi = getelementptr [16 x i8], ptr %addr, i32 0, i32 2
  store i8 %port_hi8, ptr %p_port_hi
  %p_port_lo = getelementptr [16 x i8], ptr %addr, i32 0, i32 3
  store i8 %port_lo8, ptr %p_port_lo

  %ip32 = trunc i64 %ip to i32
  %ip_b0 = lshr i32 %ip32, 24
  %ip_b1_raw2 = lshr i32 %ip32, 16
  %ip_b1 = and i32 %ip_b1_raw2, 255
  %ip_b2_raw2 = lshr i32 %ip32, 8
  %ip_b2 = and i32 %ip_b2_raw2, 255
  %ip_b3 = and i32 %ip32, 255
  %ip_b0_8 = trunc i32 %ip_b0 to i8
  %ip_b1_8 = trunc i32 %ip_b1 to i8
  %ip_b2_8 = trunc i32 %ip_b2 to i8
  %ip_b3_8 = trunc i32 %ip_b3 to i8
  %p_ip0 = getelementptr [16 x i8], ptr %addr, i32 0, i32 4
  store i8 %ip_b0_8, ptr %p_ip0
  %p_ip1 = getelementptr [16 x i8], ptr %addr, i32 0, i32 5
  store i8 %ip_b1_8, ptr %p_ip1
  %p_ip2 = getelementptr [16 x i8], ptr %addr, i32 0, i32 6
  store i8 %ip_b2_8, ptr %p_ip2
  %p_ip3 = getelementptr [16 x i8], ptr %addr, i32 0, i32 7
  store i8 %ip_b3_8, ptr %p_ip3

  %cr = call i32 @connect(i32 %fd, ptr %addr, i32 16)
  %cr_neg = icmp slt i32 %cr, 0
  br i1 %cr_neg, label %err_close, label %ok

ok:
  %fd64 = sext i32 %fd to i64
  ret i64 %fd64

err_close:
  call i32 @close(i32 %fd)
  br label %err
err:
  ret i64 -1
}

; net_send(fd: i64, buf: i64, len: i64) -> bytes_sent or -1
define i64 @net_send(i64 %fd, i64 %buf, i64 %len) {
  %fd32 = trunc i64 %fd to i32
  %ptr = inttoptr i64 %buf to ptr
  %r = call i64 @send(i32 %fd32, ptr %ptr, i64 %len, i32 0)
  ret i64 %r
}

; net_recv(fd: i64, buf: i64, max_len: i64) -> bytes_recv or -1
define i64 @net_recv(i64 %fd, i64 %buf, i64 %max) {
  %fd32 = trunc i64 %fd to i32
  %ptr = inttoptr i64 %buf to ptr
  %r = call i64 @recv(i32 %fd32, ptr %ptr, i64 %max, i32 0)
  ret i64 %r
}

; net_close(fd: i64) -> 0 or -1
define i64 @net_close(i64 %fd) {
  %fd32 = trunc i64 %fd to i32
  %r = call i32 @close(i32 %fd32)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; net_shutdown(fd: i64, how: i64) -> 0 or -1
define i64 @net_shutdown(i64 %fd, i64 %how) {
  %fd32 = trunc i64 %fd to i32
  %how32 = trunc i64 %how to i32
  %r = call i32 @shutdown(i32 %fd32, i32 %how32)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; net_get_port(fd: i64) -> port number (host byte order) or -1
define i64 @net_get_port(i64 %fd) {
  %fd32 = trunc i64 %fd to i32
  %addr = alloca [16 x i8], align 4
  %lenp = alloca i32, align 4
  store i32 16, ptr %lenp, align 4
  call ptr @memset(ptr %addr, i32 0, i64 16)

  %r = call i32 @getsockname(i32 %fd32, ptr %addr, ptr %lenp)
  %r_neg = icmp slt i32 %r, 0
  br i1 %r_neg, label %err, label %extract

extract:
  ; port is at bytes 2-3 in network byte order
  %p_hi = getelementptr [16 x i8], ptr %addr, i32 0, i32 2
  %p_lo = getelementptr [16 x i8], ptr %addr, i32 0, i32 3
  %hi8 = load i8, ptr %p_hi
  %lo8 = load i8, ptr %p_lo
  %hi32 = zext i8 %hi8 to i32
  %lo32 = zext i8 %lo8 to i32
  %hi_shifted = shl i32 %hi32, 8
  %port32 = or i32 %hi_shifted, %lo32
  %port64 = zext i32 %port32 to i64
  ret i64 %port64

err:
  ret i64 -1
}

; --- UDP Operations ---

; net_udp_bind(ip_u32: i64, port: i64) -> fd or -1
define i64 @net_udp_bind(i64 %ip, i64 %port) {
  %fd = call i32 @socket(i32 2, i32 2, i32 0)  ; SOCK_DGRAM = 2
  %fd_neg = icmp slt i32 %fd, 0
  br i1 %fd_neg, label %err, label %set_reuse

set_reuse:
  %one = alloca i32, align 4
  store i32 1, ptr %one, align 4
  call i32 @setsockopt(i32 %fd, i32 65535, i32 4, ptr %one, i32 4)

  %addr = alloca [16 x i8], align 4
  call ptr @memset(ptr %addr, i32 0, i64 16)

  %p_len = getelementptr [16 x i8], ptr %addr, i32 0, i32 0
  store i8 16, ptr %p_len
  %p_fam = getelementptr [16 x i8], ptr %addr, i32 0, i32 1
  store i8 2, ptr %p_fam

  %port32 = trunc i64 %port to i32
  %port_hi = lshr i32 %port32, 8
  %port_lo = and i32 %port32, 255
  %port_hi8 = trunc i32 %port_hi to i8
  %port_lo8 = trunc i32 %port_lo to i8
  %p_port_hi = getelementptr [16 x i8], ptr %addr, i32 0, i32 2
  store i8 %port_hi8, ptr %p_port_hi
  %p_port_lo = getelementptr [16 x i8], ptr %addr, i32 0, i32 3
  store i8 %port_lo8, ptr %p_port_lo

  %ip32 = trunc i64 %ip to i32
  %ip_b0 = lshr i32 %ip32, 24
  %ip_b1_raw3 = lshr i32 %ip32, 16
  %ip_b1 = and i32 %ip_b1_raw3, 255
  %ip_b2_raw3 = lshr i32 %ip32, 8
  %ip_b2 = and i32 %ip_b2_raw3, 255
  %ip_b3 = and i32 %ip32, 255
  %ip_b0_8 = trunc i32 %ip_b0 to i8
  %ip_b1_8 = trunc i32 %ip_b1 to i8
  %ip_b2_8 = trunc i32 %ip_b2 to i8
  %ip_b3_8 = trunc i32 %ip_b3 to i8
  %p_ip0 = getelementptr [16 x i8], ptr %addr, i32 0, i32 4
  store i8 %ip_b0_8, ptr %p_ip0
  %p_ip1 = getelementptr [16 x i8], ptr %addr, i32 0, i32 5
  store i8 %ip_b1_8, ptr %p_ip1
  %p_ip2 = getelementptr [16 x i8], ptr %addr, i32 0, i32 6
  store i8 %ip_b2_8, ptr %p_ip2
  %p_ip3 = getelementptr [16 x i8], ptr %addr, i32 0, i32 7
  store i8 %ip_b3_8, ptr %p_ip3

  %br = call i32 @bind(i32 %fd, ptr %addr, i32 16)
  %br_neg = icmp slt i32 %br, 0
  br i1 %br_neg, label %err_close, label %ok

ok:
  %fd64 = sext i32 %fd to i64
  ret i64 %fd64

err_close:
  call i32 @close(i32 %fd)
  br label %err
err:
  ret i64 -1
}

; net_udp_sendto(fd: i64, buf: i64, len: i64, ip: i64, port: i64) -> bytes or -1
declare i64 @sendto(i32, ptr, i64, i32, ptr, i32)

define i64 @net_udp_sendto(i64 %fd, i64 %buf, i64 %len, i64 %ip, i64 %port) {
  %fd32 = trunc i64 %fd to i32
  %ptr = inttoptr i64 %buf to ptr

  ; Build sockaddr_in for destination
  %addr = alloca [16 x i8], align 4
  call ptr @memset(ptr %addr, i32 0, i64 16)
  %p_len = getelementptr [16 x i8], ptr %addr, i32 0, i32 0
  store i8 16, ptr %p_len
  %p_fam = getelementptr [16 x i8], ptr %addr, i32 0, i32 1
  store i8 2, ptr %p_fam

  %port32 = trunc i64 %port to i32
  %port_hi = lshr i32 %port32, 8
  %port_lo = and i32 %port32, 255
  %port_hi8 = trunc i32 %port_hi to i8
  %port_lo8 = trunc i32 %port_lo to i8
  %p_port_hi = getelementptr [16 x i8], ptr %addr, i32 0, i32 2
  store i8 %port_hi8, ptr %p_port_hi
  %p_port_lo = getelementptr [16 x i8], ptr %addr, i32 0, i32 3
  store i8 %port_lo8, ptr %p_port_lo

  %ip32 = trunc i64 %ip to i32
  %ip_b0 = lshr i32 %ip32, 24
  %ip_b1_raw4 = lshr i32 %ip32, 16
  %ip_b1 = and i32 %ip_b1_raw4, 255
  %ip_b2_raw4 = lshr i32 %ip32, 8
  %ip_b2 = and i32 %ip_b2_raw4, 255
  %ip_b3 = and i32 %ip32, 255
  %ip_b0_8 = trunc i32 %ip_b0 to i8
  %ip_b1_8 = trunc i32 %ip_b1 to i8
  %ip_b2_8 = trunc i32 %ip_b2 to i8
  %ip_b3_8 = trunc i32 %ip_b3 to i8
  %p_ip0 = getelementptr [16 x i8], ptr %addr, i32 0, i32 4
  store i8 %ip_b0_8, ptr %p_ip0
  %p_ip1 = getelementptr [16 x i8], ptr %addr, i32 0, i32 5
  store i8 %ip_b1_8, ptr %p_ip1
  %p_ip2 = getelementptr [16 x i8], ptr %addr, i32 0, i32 6
  store i8 %ip_b2_8, ptr %p_ip2
  %p_ip3 = getelementptr [16 x i8], ptr %addr, i32 0, i32 7
  store i8 %ip_b3_8, ptr %p_ip3

  %r = call i64 @sendto(i32 %fd32, ptr %ptr, i64 %len, i32 0, ptr %addr, i32 16)
  ret i64 %r
}

; net_udp_recvfrom(fd: i64, buf: i64, max_len: i64) -> bytes_recv or -1
declare i64 @recvfrom(i32, ptr, i64, i32, ptr, ptr)

define i64 @net_udp_recvfrom(i64 %fd, i64 %buf, i64 %max) {
  %fd32 = trunc i64 %fd to i32
  %ptr = inttoptr i64 %buf to ptr
  %sender = alloca [16 x i8], align 4
  %slen = alloca i32, align 4
  store i32 16, ptr %slen, align 4
  %r = call i64 @recvfrom(i32 %fd32, ptr %ptr, i64 %max, i32 0, ptr %sender, ptr %slen)
  ret i64 %r
}

; --- Process helpers for testing ---

; net_fork() -> pid (0=child, >0=parent, -1=error)
define i64 @net_fork() {
  %r = call i32 @fork()
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; net_waitpid(pid: i64) -> exit status or -1
define i64 @net_waitpid(i64 %pid) {
  %pid32 = trunc i64 %pid to i32
  %status = alloca i32, align 4
  store i32 0, ptr %status, align 4
  %r = call i32 @waitpid(i32 %pid32, ptr %status, i32 0)
  %r_neg = icmp slt i32 %r, 0
  br i1 %r_neg, label %err, label %ok

ok:
  %s = load i32, ptr %status, align 4
  ; Extract exit code: (status >> 8) & 0xFF on macOS
  %shifted = lshr i32 %s, 8
  %code = and i32 %shifted, 255
  %code64 = zext i32 %code to i64
  ret i64 %code64

err:
  ret i64 -1
}

; net_pipe_create() -> (read_fd << 32 | write_fd) or -1
define i64 @net_pipe_create() {
  %fds = alloca [2 x i32], align 4
  %r = call i32 @pipe(ptr %fds)
  %r_neg = icmp slt i32 %r, 0
  br i1 %r_neg, label %err, label %ok

ok:
  %p_rd = getelementptr [2 x i32], ptr %fds, i32 0, i32 0
  %p_wr = getelementptr [2 x i32], ptr %fds, i32 0, i32 1
  %rd = load i32, ptr %p_rd, align 4
  %wr = load i32, ptr %p_wr, align 4
  %rd64 = zext i32 %rd to i64
  %wr64 = zext i32 %wr to i64
  %shifted = shl i64 %rd64, 32
  %packed = or i64 %shifted, %wr64
  ret i64 %packed

err:
  ret i64 -1
}

; net_write_fd(fd: i64, buf: i64, len: i64) -> bytes written
define i64 @net_write_fd(i64 %fd, i64 %buf, i64 %len) {
  %fd32 = trunc i64 %fd to i32
  %ptr = inttoptr i64 %buf to ptr
  %r = call i64 @write(i32 %fd32, ptr %ptr, i64 %len)
  ret i64 %r
}

; net_read_fd(fd: i64, buf: i64, max_len: i64) -> bytes read
define i64 @net_read_fd(i64 %fd, i64 %buf, i64 %max) {
  %fd32 = trunc i64 %fd to i32
  %ptr = inttoptr i64 %buf to ptr
  %r = call i64 @read(i32 %fd32, ptr %ptr, i64 %max)
  ret i64 %r
}

; net_sleep_ms(ms: i64) -> void
define void @net_sleep_ms(i64 %ms) {
  %us = mul i64 %ms, 1000
  %us32 = trunc i64 %us to i32
  call i32 @usleep(i32 %us32)
  ret void
}

; net_exit(code: i64) -> noreturn
declare void @_exit(i32)

define void @net_exit(i64 %code) {
  %c = trunc i64 %code to i32
  call void @_exit(i32 %c)
  unreachable
}

; --- String/memory helpers for TCP module ---

; tcp_store_byte_at(addr: i64, val: i64) -> void
; Store a single byte at the given address
define void @tcp_store_byte_at(i64 %addr, i64 %val) {
  %p = inttoptr i64 %addr to ptr
  %b = trunc i64 %val to i8
  store i8 %b, ptr %p
  ret void
}

; tcp_ptr_to_string(ptr: i64) -> string (which is also i64 under C-string ABI)
; Under the i64 ABI, a string IS a pointer to null-terminated chars.
define i64 @tcp_ptr_to_string(i64 %ptr) {
  ret i64 %ptr
}

; udp_store_byte_at(addr: i64, val: i64) -> void
define void @udp_store_byte_at(i64 %addr, i64 %val) {
  %p = inttoptr i64 %addr to ptr
  %b = trunc i64 %val to i8
  store i8 %b, ptr %p
  ret void
}

; udp_ptr_to_string(ptr: i64) -> string
define i64 @udp_ptr_to_string(i64 %ptr) {
  ret i64 %ptr
}
