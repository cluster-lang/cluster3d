// Luanti / Minetest Binary Serialization & Wire Protocol Encoding in Pure Cluster Language (.cl)

import "math/vector3" as vec

// Serializes an 8-bit unsigned integer
fn write_u8(val: int) -> string:
    return chr(val & 255)

fn read_u8(bin: string, offset: int) -> int:
    if offset >= bin.len():
        return 0
    return ord(bin[offset]) & 255

// Serializes a 16-bit unsigned integer (Big-Endian network order)
fn write_u16(val: int) -> string:
    b0 := chr((val >> 8) & 255)
    b1 := chr(val & 255)
    return b0 + b1

fn read_u16(bin: string, offset: int) -> int:
    if offset + 1 >= bin.len():
        return 0
    b0 := ord(bin[offset]) & 255
    b1 := ord(bin[offset + 1]) & 255
    return (b0 << 8) | b1

// Serializes a 16-bit signed integer
fn write_s16(val: int) -> string:
    u := val
    if u < 0:
        u = u + 65536
    return write_u16(u)

fn read_s16(bin: string, offset: int) -> int:
    u := read_u16(bin, offset)
    if u >= 32768:
        return u - 65536
    return u

// Serializes a 32-bit unsigned integer (Big-Endian network order)
fn write_u32(val: int) -> string:
    b0 := chr((val >> 24) & 255)
    b1 := chr((val >> 16) & 255)
    b2 := chr((val >> 8) & 255)
    b3 := chr(val & 255)
    return b0 + b1 + b2 + b3

fn read_u32(bin: string, offset: int) -> int:
    if offset + 3 >= bin.len():
        return 0
    b0 := ord(bin[offset]) & 255
    b1 := ord(bin[offset + 1]) & 255
    b2 := ord(bin[offset + 2]) & 255
    b3 := ord(bin[offset + 3]) & 255
    return (b0 << 24) | (b1 << 16) | (b2 << 8) | b3

// Serializes a 32-bit signed integer
fn write_s32(val: int) -> string:
    u := val
    if u < 0:
        u = u + 4294967296
    return write_u32(u)

fn read_s32(bin: string, offset: int) -> int:
    u := read_u32(bin, offset)
    if u >= 2147483648:
        return u - 4294967296
    return u

// Float 1000 Fixed-Point Serialization (val * 1000.0)
fn write_f1000(val: float) -> string:
    fixed_i := int(val * 1000.0)
    return write_s32(fixed_i)

fn read_f1000(bin: string, offset: int) -> float:
    fixed_i := read_s32(bin, offset)
    return (fixed_i * 1.0) / 1000.0

// 3D Integer Vector (v3s16) Serialization
fn write_v3s16(p: vec::V3s16) -> string:
    return write_s16(p.x) + write_s16(p.y) + write_s16(p.z)

fn read_v3s16(bin: string, offset: int) -> vec::V3s16:
    x := read_s16(bin, offset)
    y := read_s16(bin, offset + 2)
    z := read_s16(bin, offset + 4)
    return vec::v3s16_new(x, y, z)

// 3D Float Vector (v3f1000) Serialization
fn write_v3f1000(p: vec::V3f32) -> string:
    return write_f1000(p.x) + write_f1000(p.y) + write_f1000(p.z)

fn read_v3f1000(bin: string, offset: int) -> vec::V3f32:
    x := read_f1000(bin, offset)
    y := read_f1000(bin, offset + 4)
    z := read_f1000(bin, offset + 8)
    return vec::v3f32_new(x, y, z)

// Pascal-style 16-bit length prefixed string
fn write_string16(s: string) -> string:
    return write_u16(s.len()) + s

fn read_string16(bin: string, offset: int) -> string:
    length := read_u16(bin, offset)
    start := offset + 2
    if start + length > bin.len():
        return bin[start:]
    return bin[start:start + length]
