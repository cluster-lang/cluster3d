// Luanti / Minetest Base64 Encoding/Decoding in Pure Cluster Language (.cl)

const BASE64_CHARS := "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

fn base64_char_index(c: int) -> int:
    i := 0
    while i < BASE64_CHARS.len():
        if ord(BASE64_CHARS[i]) == c:
            return i
        i = i + 1
    return -1

fn base64_encode(raw_str: string) -> string:
    res := ""
    i := 0
    while i < raw_str.len():
        b0 := ord(raw_str[i]) & 255
        b1 := ord(raw_str[i + 1]) & 255 if i + 1 < raw_str.len() else 0
        b2 := ord(raw_str[i + 2]) & 255 if i + 2 < raw_str.len() else 0

        idx0 := (b0 >> 2) & 63
        idx1 := ((b0 & 3) << 4) | ((b1 >> 4) & 15)
        idx2 := ((b1 & 15) << 2) | ((b2 >> 6) & 3)
        idx3 := b2 & 63

        res = res + BASE64_CHARS[idx0] + BASE64_CHARS[idx1]

        if i + 1 < raw_str.len():
            res = res + BASE64_CHARS[idx2]
        else:
            res = res + "="

        if i + 2 < raw_str.len():
            res = res + BASE64_CHARS[idx3]
        else:
            res = res + "="

        i = i + 3
    return res

fn base64_decode(raw_str: string) -> string:
    res := ""
    i := 0
    while i < raw_str.len():
        if raw_str[i] == "=":
            break
        c0 := base64_char_index(ord(raw_str[i]))
        c1 := base64_char_index(ord(raw_str[i + 1])) if i + 1 < raw_str.len() and raw_str[i + 1] != "=" else 0
        c2 := base64_char_index(ord(raw_str[i + 2])) if i + 2 < raw_str.len() and raw_str[i + 2] != "=" else 0
        c3 := base64_char_index(ord(raw_str[i + 3])) if i + 3 < raw_str.len() and raw_str[i + 3] != "=" else 0

        if c0 == -1 or c1 == -1:
            break

        b0 := ((c0 << 2) | (c1 >> 4)) & 255
        res = res + chr(b0)

        if i + 2 < raw_str.len() and raw_str[i + 2] != "=":
            b1 := (((c1 & 15) << 4) | (c2 >> 2)) & 255
            res = res + chr(b1)

        if i + 3 < raw_str.len() and raw_str[i + 3] != "=":
            b2 := (((c2 & 3) << 6) | c3) & 255
            res = res + chr(b2)

        i = i + 4
    return res
