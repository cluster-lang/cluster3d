// Luanti / Minetest String Tokenizer & Parser in Pure Cluster Language (.cl)

struct Strfnd:
    text: string
    pos: int

fn strfnd_new(s: string) -> Strfnd:
    return Strfnd(text: s, pos: 0)

fn strfnd_at_end(fnd: Strfnd) -> bool:
    return fnd.pos >= fnd.text.len()

fn strfnd_next(fnd: mut Strfnd, sep: string) -> string:
    if fnd.pos >= fnd.text.len():
        return ""
    if sep.len() == 0:
        res := fnd.text[fnd.pos:]
        fnd.pos = fnd.text.len()
        return res

    i := fnd.pos
    sep_len := sep.len()
    found_idx := fnd.text.len()
    while i + sep_len <= fnd.text.len():
        if fnd.text[i:i + sep_len] == sep:
            found_idx = i
            break
        i = i + 1

    ret := fnd.text[fnd.pos:found_idx]
    fnd.pos = found_idx + sep_len
    return ret

fn strfnd_next_esc(fnd: mut Strfnd, sep: string, esc: string) -> string:
    if fnd.pos >= fnd.text.len():
        return ""
    if sep.len() == 0:
        return strfnd_next(fnd, sep)

    old_p := fnd.pos
    n := fnd.text.len()
    sep_len := sep.len()
    i := fnd.pos
    while i + sep_len <= fnd.text.len():
        if fnd.text[i:i + sep_len] == sep:
            // Check if escaped
            if i > 0 and fnd.text[i - 1] == esc:
                i = i + 1
            else:
                n = i
                break
        else:
            i = i + 1

    ret := fnd.text[old_p:n]
    fnd.pos = n + sep_len
    return ret
