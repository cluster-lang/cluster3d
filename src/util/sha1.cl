// Luanti / Minetest SHA-1 Cryptographic Hash in Pure Cluster Language (.cl)

fn rotl32(x: int, n: int) -> int:
    mask := 4294967295
    return (((x << n) | (x >> (32 - n))) & mask)

fn sha1_hex(msg: string) -> string:
    mask := 4294967295
    h0 := 1732584193
    h1 := 4023233417
    h2 := 2562383102
    h3 := 271733878
    h4 := 3285377520
    ml := msg.len() * 8
    bytes: vector[int] := []
    i := 0
    while i < msg.len():
        bytes.push(ord(msg[i]) & 255)
        i = i + 1
    bytes.push(128)
    while (bytes.len() % 64) != 56:
        bytes.push(0)
    shift := 56
    while shift >= 0:
        bytes.push((ml >> shift) & 255)
        shift = shift - 8
    num_chunks := bytes.len() / 64
    c_idx := 0
    while c_idx < num_chunks:
        chunk_offset := c_idx * 64
        w: vector[int] := []
        t := 0
        while t < 16:
            bo := chunk_offset + t * 4
            val := ((bytes[bo] << 24) | (bytes[bo + 1] << 16) | (bytes[bo + 2] << 8) | bytes[bo + 3]) & mask
            w.push(val)
            t = t + 1
        while t < 80:
            val := rotl32(w[t - 3] ^ w[t - 8] ^ w[t - 14] ^ w[t - 16], 1)
            w.push(val)
            t = t + 1
        a := h0
        b := h1
        c := h2
        d := h3
        e := h4
        t = 0
        while t < 80:
            f := 0
            k := 0
            if t < 20:
                not_b := b ^ mask
                f = (b & c) | (not_b & d)
                k = 1518500249
            elif t < 40:
                f = b ^ c ^ d
                k = 1859775393
            elif t < 60:
                f = (b & c) | (b & d) | (c & d)
                k = 2400959708
            else:
                f = b ^ c ^ d
                k = 3395469782
            temp := (rotl32(a, 5) + f + e + k + w[t]) & mask
            e = d
            d = c
            c = rotl32(b, 30)
            b = a
            a = temp
            t = t + 1
        h0 = (h0 + a) & mask
        h1 = (h1 + b) & mask
        h2 = (h2 + c) & mask
        h3 = (h3 + d) & mask
        h4 = (h4 + e) & mask
        c_idx = c_idx + 1

    hex_digits := "0123456789abcdef"
    out := ""
    parts := [h0, h1, h2, h3, h4]
    p_idx := 0
    while p_idx < 5:
        p_val := parts[p_idx]
        b_idx := 7
        while b_idx >= 0:
            shift_b := b_idx * 4
            nibble := (p_val >> shift_b) & 15
            out = out + hex_digits[nibble]
            b_idx = b_idx - 1
        p_idx = p_idx + 1
    return out
