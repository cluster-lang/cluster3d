// Pure Cluster Compression Unit Tests
// Translated from Luanti src/unittest/test_compression.cpp

import "test" as t

fn rle_compress_simple(uncompressed: string) -> string:
    let n: int = len(uncompressed)
    if n == 0:
        return ""
    let mut out: string = ""
    let mut cur_char: string = uncompressed[0:1]
    let mut count: int = 1
    let mut i: int = 1
    while i < n:
        let ch: string = uncompressed[i:i + 1]
        if ch == cur_char:
            count = count + 1
        else:
            out = out + str(count) + cur_char
            cur_char = ch
            count = 1
        i = i + 1
    out = out + str(count) + cur_char
    return out

fn run_test_compression(&tr: t.TestRunner) -> void:
    println("Running TestCompression...")
    let raw: string = "AAAAABBBCC"
    let comp: string = rle_compress_simple(raw)
    t.test_runner_assert(tr, comp == "5A3B2C", "RLE compression result matches 5A3B2C")
    t.test_runner_assert(tr, len(comp) < len(raw), "Compressed length is smaller than uncompressed")
