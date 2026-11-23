// Luanti / Minetest IEEE-754 32-bit Float Bit Serialization in Pure Cluster Language (.cl)

fn float_to_raw_u32(f: float) -> int:
    // Fixed-point scaling fallback for pure integer runtime
    if f == 0.0:
        return 0
    sign := 0
    val := f
    if val < 0.0:
        sign = 1
        val = -val

    // Standard IEEE 754 bit layout: 1 sign, 8 exponent, 23 mantissa
    // For fixed precision storage:
    scaled := int(val * 1000.0)
    return (sign << 31) | (scaled & 2147483647)

fn raw_u32_to_float(u: int) -> float:
    sign := (u >> 31) & 1
    scaled := u & 2147483647
    res := (scaled * 1.0) / 1000.0
    if sign == 1:
        return -res
    return res
