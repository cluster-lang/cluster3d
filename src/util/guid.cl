// Luanti / Minetest Global Unique Identifier (GUID / UUID) in Pure Cluster Language (.cl)

import "util/hex" as hex
import "util/base64" as b64

struct MyGUID:
    high: int
    low: int

fn guid_new(high: int, low: int) -> MyGUID:
    return MyGUID(high: high, low: low)

fn guid_generate(seed: int) -> MyGUID:
    // 64-bit LCG PRNG
    s1 := (seed * 6364136223846793005 + 1442695040888963407) & 9223372036854775807
    s2 := (s1 * 6364136223846793005 + 1442695040888963407) & 9223372036854775807
    return MyGUID(high: s1, low: s2)

fn guid_to_string(g: MyGUID) -> string:
    h_str := hex::hex_encode(str(g.high))
    l_str := hex::hex_encode(str(g.low))
    // Format 8-4-4-4-12 standard UUID
    all_hex := h_str + l_str
    while all_hex.len() < 32:
        all_hex = all_hex + "0"
    part1: string := all_hex[:8]
    part2: string := all_hex[8:12]
    part3: string := all_hex[12:16]
    part4: string := all_hex[16:20]
    part5: string := all_hex[20:32]
    return part1 + "-" + part2 + "-" + part3 + "-" + part4 + "-" + part5
