// Luanti / Minetest Hex Encoding/Decoding in Pure Cluster Language (.cl)

fn hex_char(val: int) -> string:
    digits := "0123456789abcdef"
    if val >= 0 and val < 16:
        return digits[val:val+1]
    return "0"

fn hex_encode(raw_str: string) -> string:
    res := ""
    i := 0
    while i < raw_str.len():
        b := ord(raw_str[i]) & 255
        hi := (b >> 4) & 15
        lo := b & 15
        res = res + hex_char(hi) + hex_char(lo)
        i = i + 1
    return res

fn hex_digit_val(c: int) -> int:
    if c >= 48 and c <= 57:
        return c - 48
    if c >= 65 and c <= 70:
        return c - 65 + 10
    if c >= 97 and c <= 102:
        return c - 97 + 10
    return -1

fn hex_decode(hex_str: string) -> string:
    res := ""
    i := 0
    while i + 1 < hex_str.len():
        hi := hex_digit_val(ord(hex_str[i]))
        lo := hex_digit_val(ord(hex_str[i + 1]))
        if hi == -1 or lo == -1:
            break
        byte_val := (hi << 4) | lo
        res = res + chr(byte_val)
        i = i + 2
    return res
