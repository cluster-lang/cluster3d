// minecraft-cluster: Procedural Noise and Random Generation
// Ported from Luanti/Minetest (noise.h / noise.cpp) to 100% Pure Cluster Language

model PseudoRandom:
    seed: int

fn prng_new(seed: int) -> PseudoRandom:
    return PseudoRandom(seed)

fn prng_next(p: &PseudoRandom) -> int:
    // Linear Congruential Generator matching Luanti/Minetest (BSD/POSIX standard)
    next_seed := (p.seed * 1103515245 + 12345) & 2147483647
    p.seed = next_seed
    return (next_seed >> 16) & 32767

fn prng_range(p: &PseudoRandom, min_val: int, max_val: int) -> int:
    if max_val <= min_val:
        return min_val
    delta := max_val - min_val + 1
    r := prng_next(p)
    return min_val + (r % delta)

fn hash_coords(x: int, y: int, seed: int) -> int:
    h := seed ^ (x * 374761393) ^ (y * 668265263)
    h = (h ^ (h >> 13)) * 1274126177
    return h ^ (h >> 16)

fn hash_coords_3d(x: int, y: int, z: int, seed: int) -> int:
    h := seed ^ (x * 374761393) ^ (y * 668265263) ^ (z * 951274943)
    h = (h ^ (h >> 13)) * 1274126177
    return h ^ (h >> 16)

// Integer hash for Perlin noise grid points
fn int_hash_2d(x: int, z: int, seed: int) -> float:
    n := (x * 374761393 + z * 668265263 + seed * 1274126177) & 2147483647
    n = (n ^ (n >> 13)) * 1274126177
    n = n & 2147483647
    return ((n % 10000) * 1.0) / 10000.0

fn int_hash_3d(x: int, y: int, z: int, seed: int) -> float:
    n := (x * 374761393 + y * 668265263 + z * 982451653 + seed * 1274126177) & 2147483647
    n = (n ^ (n >> 13)) * 1274126177
    n = n & 2147483647
    return ((n % 10000) * 1.0) / 10000.0

fn smooth_step(t: float) -> float:
    // Ken Perlin's quintic curve: 6t^5 - 15t^4 + 10t^3
    return t * t * t * (t * (t * 6.0 - 15.0) + 10.0)

fn lerp(a: float, b: float, t: float) -> float:
    return a + (b - a) * t

fn perlin_2d(x: float, z: float, seed: int) -> float:
    x0 := int(x)
    z0 := int(z)
    x1 := x0 + 1
    z1 := z0 + 1

    fx := x - (x0 * 1.0)
    fz := z - (z0 * 1.0)

    u := smooth_step(fx)
    v := smooth_step(fz)

    v00 := int_hash_2d(x0, z0, seed)
    v10 := int_hash_2d(x1, z0, seed)
    v01 := int_hash_2d(x0, z1, seed)
    v11 := int_hash_2d(x1, z1, seed)

    nx0 := lerp(v00, v10, u)
    nx1 := lerp(v01, v11, u)
    return lerp(nx0, nx1, v)

fn perlin_3d(x: float, y: float, z: float, seed: int) -> float:
    x0 := int(x)
    y0 := int(y)
    z0 := int(z)
    x1 := x0 + 1
    y1 := y0 + 1
    z1 := z0 + 1

    fx := x - (x0 * 1.0)
    fy := y - (y0 * 1.0)
    fz := z - (z0 * 1.0)

    u := smooth_step(fx)
    v := smooth_step(fy)
    w := smooth_step(fz)

    c000 := int_hash_3d(x0, y0, z0, seed)
    c100 := int_hash_3d(x1, y0, z0, seed)
    c010 := int_hash_3d(x0, y1, z0, seed)
    c110 := int_hash_3d(x1, y1, z0, seed)
    c001 := int_hash_3d(x0, y0, z1, seed)
    c101 := int_hash_3d(x1, y0, z1, seed)
    c011 := int_hash_3d(x0, y1, z1, seed)
    c111 := int_hash_3d(x1, y1, z1, seed)

    x00 := lerp(c000, c100, u)
    x10 := lerp(c010, c110, u)
    x01 := lerp(c001, c101, u)
    x11 := lerp(c011, c111, u)

    y0_val := lerp(x00, x10, v)
    y1_val := lerp(x01, x11, v)

    return lerp(y0_val, y1_val, w)

// Fractional Brownian Motion (fBm) multi-octave terrain noise
fn perlin_octaves_2d(x: float, z: float, octaves: int, persistence: float, lacunarity: float, seed: int) -> float:
    total := 0.0
    frequency := 1.0
    amplitude := 1.0
    max_val := 0.0
    i := 0
    while i < octaves:
        total = total + perlin_2d(x * frequency, z * frequency, seed + i * 31) * amplitude
        max_val = max_val + amplitude
        amplitude = amplitude * persistence
        frequency = frequency * lacunarity
        i = i + 1
    if max_val == 0.0:
        return 0.0
    return total / max_val
