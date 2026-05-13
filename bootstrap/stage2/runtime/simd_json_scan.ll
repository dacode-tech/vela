; simd_json_scan.ll — SIMD chunk scanner for JSON structural indexer (S5).
; Loads 16 bytes from memory and returns a bitmask of positions matching
; any of the 8 interesting JSON characters: { } [ ] : , " \
;
; velac2 ABI: all parameters and return values are i64.

define i64 @__simd_json_scan_chunk(i64 %base, i64 %offset) {
  ; Compute address: base + offset
  %ptr = inttoptr i64 %base to ptr
  %addr = getelementptr i8, ptr %ptr, i64 %offset

  ; Load 16 bytes (unaligned)
  %vec = load <16 x i8>, ptr %addr, align 1

  ; Compare against each interesting byte
  ; { = 123, } = 125, [ = 91, ] = 93, : = 58, , = 44, " = 34, \ = 92
  %cmp_lbrace    = icmp eq <16 x i8> %vec, splat(i8 123)
  %cmp_rbrace    = icmp eq <16 x i8> %vec, splat(i8 125)
  %cmp_lbracket  = icmp eq <16 x i8> %vec, splat(i8 91)
  %cmp_rbracket  = icmp eq <16 x i8> %vec, splat(i8 93)
  %cmp_colon     = icmp eq <16 x i8> %vec, splat(i8 58)
  %cmp_comma     = icmp eq <16 x i8> %vec, splat(i8 44)
  %cmp_quote     = icmp eq <16 x i8> %vec, splat(i8 34)
  %cmp_backslash = icmp eq <16 x i8> %vec, splat(i8 92)

  ; OR all comparison results
  %or1 = or <16 x i1> %cmp_lbrace, %cmp_rbrace
  %or2 = or <16 x i1> %or1, %cmp_lbracket
  %or3 = or <16 x i1> %or2, %cmp_rbracket
  %or4 = or <16 x i1> %or3, %cmp_colon
  %or5 = or <16 x i1> %or4, %cmp_comma
  %or6 = or <16 x i1> %or5, %cmp_quote
  %or7 = or <16 x i1> %or6, %cmp_backslash

  ; Convert <16 x i1> to i16 bitmask, then zext to i64
  %bits = bitcast <16 x i1> %or7 to i16
  %result = zext i16 %bits to i64
  ret i64 %result
}
