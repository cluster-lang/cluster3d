// Luanti / Minetest 2D Bit Array / Binary Bitmap in Pure Cluster Language (.cl)

struct Bitmap:
    width: int
    height: int
    bytes: vector[int]

fn bitmap_new(width: int, height: int, initial_val: bool) -> Bitmap:
    total_bits := width * height
    num_bytes := (total_bits + 7) / 8
    fill_byte := 255 if initial_val else 0
    arr: vector[int] := []
    i := 0
    while i < num_bytes:
        arr.push(fill_byte)
        i = i + 1
    return Bitmap(width: width, height: height, bytes: arr)

fn bitmap_get(bm: Bitmap, x: int, y: int) -> bool:
    if x < 0 or x >= bm.width or y < 0 or y >= bm.height:
        return false
    idx := y * bm.width + x
    byte_idx := idx / 8
    bit_idx := idx % 8
    if byte_idx >= bm.bytes.len():
        return false
    return ((bm.bytes[byte_idx] >> bit_idx) & 1) == 1

fn bitmap_set(bm: mut Bitmap, x: int, y: int, val: bool):
    if x < 0 or x >= bm.width or y < 0 or y >= bm.height:
        return
    idx := y * bm.width + x
    byte_idx := idx / 8
    bit_idx := idx % 8
    if byte_idx >= bm.bytes.len():
        return
    mask := 1 << bit_idx
    if val:
        bm.bytes[byte_idx] = bm.bytes[byte_idx] | mask
    else:
        bm.bytes[byte_idx] = bm.bytes[byte_idx] & (~mask)

fn bitmap_toggle(bm: mut Bitmap, x: int, y: int):
    cur := bitmap_get(bm, x, y)
    next_val := false if cur else true
    bitmap_set(bm, x, y, next_val)
