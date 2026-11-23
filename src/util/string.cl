// Luanti / Minetest String Processing Utilities in Pure Cluster Language (.cl)

fn is_ascii_whitespace(c: int) -> bool:
    return c == 32 or c == 9 or c == 10 or c == 13 or c == 11 or c == 12

fn lowercase(s: string) -> string:
    res := ""
    i := 0
    while i < s.len():
        ch := s[i]
        c := ord(ch)
        if c >= 65 and c <= 90:
            res = res + chr(c + 32)
        else:
            res = res + ch
        i = i + 1
    return res

fn uppercase(s: string) -> string:
    res := ""
    i := 0
    while i < s.len():
        ch := s[i]
        c := ord(ch)
        if c >= 97 and c <= 122:
            res = res + chr(c - 32)
        else:
            res = res + ch
        i = i + 1
    return res

fn trim_left(s: string) -> string:
    i := 0
    while i < s.len() and is_ascii_whitespace(ord(s[i])):
        i = i + 1
    return s[i:]

fn trim_right(s: string) -> string:
    if s.len() == 0:
        return ""
    i := s.len() - 1
    while i >= 0 and is_ascii_whitespace(ord(s[i])):
        i = i - 1
    if i < 0:
        return ""
    return s[:i + 1]

fn trim(s: string) -> string:
    return trim_right(trim_left(s))

fn str_starts_with(s: string, prefix: string) -> bool:
    if prefix.len() > s.len():
        return false
    return s[:prefix.len()] == prefix

fn str_ends_with(s: string, suffix: string) -> bool:
    if suffix.len() > s.len():
        return false
    start := s.len() - suffix.len()
    return s[start:] == suffix

fn str_split(s: string, delim: string) -> vector[string]:
    res: vector[string] := []
    if s.len() == 0:
        return res
    if delim.len() == 0:
        i := 0
        while i < s.len():
            res.push(s[i])
            i = i + 1
        return res

    cur := ""
    i := 0
    d_len := delim.len()
    while i < s.len():
        if i + d_len <= s.len() and s[i:i + d_len] == delim:
            res.push(cur)
            cur = ""
            i = i + d_len
        else:
            cur = cur + s[i]
            i = i + 1
    res.push(cur)
    return res

fn str_join(parts: vector[string], delim: string) -> string:
    if parts.len() == 0:
        return ""
    res := parts[0]
    i := 1
    while i < parts.len():
        res = res + delim + parts[i]
        i = i + 1
    return res

fn pad_left(s: string, target_len: int, ch: string) -> string:
    pad := ""
    diff := target_len - s.len()
    while diff > 0:
        pad = pad + ch
        diff = diff - 1
    return pad + s

fn pad_right(s: string, target_len: int, ch: string) -> string:
    pad := ""
    diff := target_len - s.len()
    while diff > 0:
        pad = pad + ch
        diff = diff - 1
    return s + pad

fn is_yes(s: string) -> bool:
    norm := lowercase(trim(s))
    return norm == "1" or norm == "true" or norm == "yes" or norm == "y" or norm == "on"

fn str_replace(s: string, target: string, replacement: string) -> string:
    if target.len() == 0:
        return s
    parts := str_split(s, target)
    return str_join(parts, replacement)

fn mystoi(s: string, default_val: int) -> int:
    t := trim(s)
    if t.len() == 0:
        return default_val
    sign := 1
    idx := 0
    if t[0] == "-":
        sign = -1
        idx = 1
    elif t[0] == "+":
        idx = 1
    
    val := 0
    has_digits := false
    while idx < t.len():
        c := ord(t[idx])
        if c >= 48 and c <= 57:
            val = val * 10 + (c - 48)
            has_digits = true
        else:
            break
        idx = idx + 1
    if not has_digits:
        return default_val
    return sign * val
