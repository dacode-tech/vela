# Vela Stage1 (velac1) String Escape Sequence Analysis

## Summary

The Vela stage1 compiler **does NOT support `\xNN` hex escape sequences** in regular string literals. However, you can construct arbitrary byte strings using `StringBuilder.write_byte()` to manually write bytes.

---

## 1. String Escape Sequence Parsing

### Location
- **Lexer:** `/Users/mouse/RPM/vela/bootstrap/stage1/src/lexer/string.vl`
- **Parser:** `/Users/mouse/RPM/vela/bootstrap/stage1/src/parser/expr.vl` (lines 246-260)
- **Decoder:** `/Users/mouse/RPM/vela/bootstrap/stage1/src/codegen/expr.vl` (lines 181-206)

### Lexer Behavior (`lexer/string.vl`)

The lexer **does not process escape sequences at lex time**. It simply scans the string and stores the raw text:

```vela
fn scan_string(self: &mut Lexer, start_pos: Pos) Token {
    self.advance() // opening "
    const start = self.pos
    for self.ch != 34 {
        if self.ch == -1 or self.ch == 10 {
            return self.make_token(TokenKind.Illegal, self.source.slice(start, self.pos), start_pos)
        }
        if self.ch == 92 { // backslash
            self.advance() // skip escaped char
        }
        self.advance()
    }
    const lit = self.source.slice(start, self.pos)
    self.advance() // closing "
    return self.make_token(TokenKind.StringLit, lit, start_pos)
}
```

The lexer just **skips over** escape sequences (line 17) without parsing them.

### Parser Processing (`parser/expr.vl`)

The parser creates a `StringLitExpr` with the raw string value and a flag indicating whether it's raw:

```vela
if self.check(TokenKind.StringLit) {
    const lit = self.advance().lit
    return Expr.StringLit(StringLitExpr{ value: lit, pos: pos, raw: false, multiline: false })
}
```

### Codegen Decoding (`codegen/expr.vl`, lines 181-206)

The actual escape sequence processing happens in `__decode_string_literal()`:

```vela
fn __decode_string_literal(raw: string) string {
    var out = ""
    var i: i64 = 0
    while i < raw.len() {
        const ch = raw.byte_at(i)
        if ch == 92 and i + 1 < raw.len() {  // backslash
            const next = raw.byte_at(i + 1)
            if next == 92 {                   // \\ → \
                out = __vela_concat2(out, raw.slice(i, i + 1))
                i += 2
                continue
            }
            if next == 34 or next == 123 or next == 125 {  // \" or \{ or \}
                out = __vela_concat2(out, raw.slice(i + 1, i + 2))
                i += 2
                continue
            }
            out = __vela_concat2(out, raw.slice(i, i + 2))  // Keep unknown escapes as-is
            i += 2
            continue
        }
        out = __vela_concat2(out, raw.slice(i, i + 1))
        i += 1
    }
    return out
}
```

### Supported Escape Sequences

Only **three escape sequences** are processed:

| Sequence | Result |
|----------|--------|
| `\\` | Single backslash `\` |
| `\"` | Double quote `"` |
| `\{` or `\}` | Literal `{` or `}` (for string interpolation) |

**All other escape sequences (including `\xNN`) are passed through unchanged** as literal characters in the string.

---

## 2. Byte-to-String Conversion Functions

### Available Functions

No built-in function exists to convert a single byte value to a character. However, you have these options:

#### Option A: `StringBuilder.write_byte()` (Recommended)

**Location:** `/Users/mouse/RPM/vela/bootstrap/stage1/stdlib0/string/builder.vl` (lines 52-56)

```vela
pub fn write_byte(self: &mut StringBuilder, b: u8) void {
    self.ensure_capacity(1)
    *(self.buf + self.len) = b
    self.len += 1
}
```

This allows you to write arbitrary byte values (0-255) directly to a string buffer.

#### Example: Build a Protobuf Wire String with Hex Bytes

```vela
use mem.arena { Arena }
use string { StringBuilder }

fn main() void {
    var arena = Arena.create()
    var sb = StringBuilder.new(&mut arena)
    
    // Encode byte 0xFF (255)
    sb.write_byte(0xFF)
    
    // Encode byte 0x00 (0)
    sb.write_byte(0x00)
    
    // Encode byte 0x42 (66, ASCII 'B')
    sb.write_byte(0x42)
    
    const result = sb.to_string()
    // result now contains the 3-byte string: [0xFF, 0x00, 0x42]
}
```

#### Option B: `StringBuilder.write_bytes()`

For slices of bytes:

```vela
pub fn write_bytes(self: &mut StringBuilder, data: &[u8]) void {
    if data.len == 0 {
        return
    }
    self.ensure_capacity(data.len)
    __vela_memcpy(self.buf + self.len, data.ptr, data.len)
    self.len += data.len
}
```

### Related Functions in string/conv.vl

These convert integers to strings, but not individual bytes:

- `i64_to_string()` — converts i64 to decimal ASCII representation
- `u64_to_string()` — converts u64 to decimal ASCII representation
- `i64_to_hex()` — converts i64 to hexadecimal ASCII (no "0x" prefix)

**None of these produce a single-character string from a byte value.**

---

## 3. Utility Functions in stdlib0

### StringBuilder Module (`stdlib0/string/builder.vl`)

**Full API:**

```vela
pub struct StringBuilder {
    arena: &mut Arena
    buf: &u8
    len: u64
    cap: u64

    pub fn new(arena: &mut Arena) StringBuilder
    pub fn with_capacity(arena: &mut Arena, cap: u64) StringBuilder
    pub fn write(self: &mut StringBuilder, s: string) void
    pub fn write_byte(self: &mut StringBuilder, b: u8) void        // ← KEY
    pub fn write_bytes(self: &mut StringBuilder, data: &[u8]) void // ← KEY
    pub fn write_i64(self: &mut StringBuilder, value: i64) void
    pub fn write_u64(self: &mut StringBuilder, value: u64) void
    pub fn to_string(self: &StringBuilder) string
    pub fn len(self: &StringBuilder) u64
    pub fn reset(self: &mut StringBuilder) void
}
```

### String Module (`stdlib0/string/string.vl`)

No direct byte-to-string conversion, but provides:

- `byte_at(index)` → `u8` — read a byte from a string
- `slice(start, end)` → `string` — get a substring

### Memory Allocation

- **Arena** (`mem/arena.vl`) — allocate raw byte buffers
- **page_alloc()** — allocate memory pages

---

## 4. Usage of `\x` Hex Escapes in Vela Source

**Result:** No files use `\xNN` hex escapes.

```bash
$ find /Users/mouse/RPM/vela/bootstrap -name "*.vl" -exec grep -l '\\x' {} \;
# (no output — no matches)
```

The Vela source code never uses hex escape sequences.

---

## 5. Built-in String Functions

### Escape/Unescape Functions in Codegen

**Location:** `/Users/mouse/RPM/vela/bootstrap/stage1/src/codegen/codegen.vl` (lines 1587-1632)

These are **internal compiler functions**, not part of the standard library:

#### `escape_ir(s: string) → string`

Escapes a string for LLVM IR constant representation (handles output escaping, not input):

```vela
pub fn escape_ir(s: string) string {
    const raw_slashes = r"\\"
    const slash = raw_slashes.slice(0, 1)
    const escaped_backslash = r"\5C"
    const escaped_quote = r"\22"
    var out = ""
    for i in 0..s.len() {
        const ch = s.byte_at(i)
        if ch == 92 {              // backslash
            out = __vela_concat2(out, escaped_backslash)
        } else if ch == 34 {       // "
            out = __vela_concat2(out, escaped_quote)
        } else if ch < 32 or ch > 126 {
            out = __vela_concat2(out, __vela_concat2(slash, hex_byte(ch)))
        } else {
            out = __vela_concat2(out, s.slice(i, i + 1))
        }
    }
    return out
}

fn hex_byte(b: i32) string {
    const hi = (b >> 4) & 15
    const lo = b & 15
    return __vela_concat2(hex_digit(hi), hex_digit(lo))
}

fn hex_digit(n: i32) string {
    if n == 0 { return "0" }
    // ... (1-F)
    return "F"
}
```

These functions are **used by the compiler to emit LLVM IR**, not available to user code.

---

## Conclusion for Protobuf Wire Encoding

### What Works ✓

- **Use `StringBuilder.write_byte()`** to write arbitrary bytes (0-255)
- **Use `StringBuilder.write_bytes()`** for slices of raw bytes
- String literals can contain escaped sequences: `"\\"`, `\"`, `\{`, `\}`
- Raw strings (`r"..."`) preserve all characters literally

### What Doesn't Work ✗

- `\xNN` hex escapes in string literals (will be treated as literal `\xNN` text)
- No single built-in function to convert a byte to a character string
- No `chr()`, `from_code()`, or `byte_to_char()` functions in stdlib0

### Recommended Approach for Protobuf

```vela
fn encode_protobuf_field(arena: &mut Arena, field_id: u32, wire_type: u8, data: string) string {
    var sb = StringBuilder.new(&mut arena)
    
    // Encode field header (field_id << 3 | wire_type)
    const header = (field_id << 3) | (wire_type & 7)
    encode_varint(&mut sb, header)
    
    // Encode length for length-delimited fields
    if wire_type == 2 {
        encode_varint(&mut sb, data.len())
    }
    
    // Append the data
    sb.write(data)
    
    return sb.to_string()
}

fn encode_varint(sb: &mut StringBuilder, mut value: u64) void {
    for true {
        var byte = (value & 0x7F)
        value = value >> 7
        if value != 0 {
            byte = byte | 0x80
        }
        sb.write_byte(byte)
        if value == 0 {
            break
        }
    }
}
```

---

## References

- Lexer string scanning: `/Users/mouse/RPM/vela/bootstrap/stage1/src/lexer/string.vl`
- Parser expression handling: `/Users/mouse/RPM/vela/bootstrap/stage1/src/parser/expr.vl` (lines 246-260)
- String decoding: `/Users/mouse/RPM/vela/bootstrap/stage1/src/codegen/expr.vl` (lines 181-206)
- StringBuilder API: `/Users/mouse/RPM/vela/bootstrap/stage1/stdlib0/string/builder.vl`
- stdlib0 documentation: `/Users/mouse/RPM/vela/bootstrap/stage1/stdlib0/STDLIB0.md`
