# Vela String Escape Sequences - Quick Reference

## SUPPORTED in String Literals

```vela
// These work:
const s1 = "hello\\world"      // → hello\world
const s2 = "say \"hello\""     // → say "hello"
const s3 = "x = {expr}"        // → x = (result of expr)
const s4 = r"raw\text"         // → raw\text (literally)
```

## NOT SUPPORTED

```vela
// These DON'T work as escape sequences:
const s = "value: \x42"        // → literally: value: \x42
const s = "newline: \n"        // → literally: newline: \n
const s = "tab: \t"            // → literally: tab: \t
```

## HOW TO CREATE ARBITRARY BYTE STRINGS

### Method 1: StringBuilder.write_byte()

```vela
use mem.arena { Arena }
use string { StringBuilder }

var arena = Arena.create()
var sb = StringBuilder.new(&mut arena)
sb.write_byte(0xFF)    // Write byte 255
sb.write_byte(0x00)    // Write byte 0
sb.write_byte(0x42)    // Write byte 66 (ASCII 'B')
const result = sb.to_string()
// result = [0xFF, 0x00, 0x42]
```

### Method 2: StringBuilder.write_bytes()

```vela
const data: [3]u8 = [0xFF, 0x00, 0x42]
sb.write_bytes(&data)  // Append all 3 bytes
```

### Method 3: Raw Bytes from Slices

```vela
const bytes: &[u8] = /* some bytes */
sb.write_bytes(bytes)
```

## PROTOBUF WIRE ENCODING EXAMPLE

```vela
use string { StringBuilder }

fn encode_varint(sb: &mut StringBuilder, mut value: u64) void {
    for true {
        var byte = (value & 0x7F)
        value = value >> 7
        if value != 0 {
            byte = byte | 0x80
        }
        sb.write_byte(byte)        // ← Write arbitrary bytes
        if value == 0 {
            break
        }
    }
}
```

## KEY APIS

| Function | Type | Effect |
|----------|------|--------|
| `StringBuilder.write_byte(b: u8)` | void | Write single byte |
| `StringBuilder.write_bytes(data: &[u8])` | void | Write byte slice |
| `StringBuilder.write(s: string)` | void | Write string |
| `StringBuilder.to_string()` | string | Get final string |
| `string.byte_at(i)` | u8 | Read byte from string |

## ESCAPE SEQUENCE DETAILS

### Processing Pipeline

1. **Lexer** (`lexer/string.vl`): Scans `"..."` and stores raw text including backslashes
2. **Parser** (`parser/expr.vl`): Creates `StringLitExpr` with raw value
3. **Codegen** (`codegen/expr.vl`): Decodes only `\\`, `\"`, `\{`, `\}` → passes others through

### Code Location: String Decoding

File: `/Users/mouse/RPM/vela/bootstrap/stage1/src/codegen/expr.vl`, lines 181-206

```vela
fn __decode_string_literal(raw: string) string {
    // Only processes: \\ → \, \" → ", \{ → {, \} → }
    // Other escapes like \x, \n, \t pass through unchanged
}
```

## STDLIB0 STRING MODULES

- **string/string.vl** — Core `string` type (immutable)
- **string/builder.vl** — `StringBuilder` (mutable, for building strings)
- **string/conv.vl** — Number-to-string conversions (no byte-to-char)

## SUMMARY

| Need | Solution |
|------|----------|
| Literal string with `\`, `"`, `{`, `}` | Use escape sequences in string literal |
| Raw string with no escaping | Use raw string: `r"..."` |
| Arbitrary byte values 0-255 | Use `StringBuilder.write_byte()` |
| Hex escape sequences `\x00` | Not supported; use `write_byte(0x00)` |
| Newlines, tabs, etc. | Not supported in stage1 literals |

---

**File References:**
- Lexer: `/Users/mouse/RPM/vela/bootstrap/stage1/src/lexer/string.vl`
- Decoder: `/Users/mouse/RPM/vela/bootstrap/stage1/src/codegen/expr.vl` (lines 181-206)
- StringBuilder: `/Users/mouse/RPM/vela/bootstrap/stage1/stdlib0/string/builder.vl`
