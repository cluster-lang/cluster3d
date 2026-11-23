// minecraft-cluster: 3D Vector Math Library
// Ported from Luanti/Minetest (irr_v3d.h) to 100% Pure Cluster Language

model V3s16:
    x: int
    y: int
    z: int

model V3f32:
    x: float
    y: float
    z: float

fn v3s16_new(x: int, y: int, z: int) -> V3s16:
    return V3s16(x, y, z)

fn v3s16_add(a: V3s16, b: V3s16) -> V3s16:
    return V3s16(a.x + b.x, a.y + b.y, a.z + b.z)

fn v3s16_sub(a: V3s16, b: V3s16) -> V3s16:
    return V3s16(a.x - b.x, a.y - b.y, a.z - b.z)

fn v3s16_scale(a: V3s16, s: int) -> V3s16:
    return V3s16(a.x * s, a.y * s, a.z * s)

fn v3s16_equals(a: V3s16, b: V3s16) -> bool:
    return a.x == b.x and a.y == b.y and a.z == b.z

fn abs_int(v: int) -> int:
    if v < 0:
        return -v
    return v

fn v3s16_manhattan(a: V3s16, b: V3s16) -> int:
    dx := abs_int(a.x - b.x)
    dy := abs_int(a.y - b.y)
    dz := abs_int(a.z - b.z)
    return dx + dy + dz

fn v3f32_new(x: float, y: float, z: float) -> V3f32:
    return V3f32(x, y, z)

fn v3f32_add(a: V3f32, b: V3f32) -> V3f32:
    return V3f32(a.x + b.x, a.y + b.y, a.z + b.z)

fn v3f32_sub(a: V3f32, b: V3f32) -> V3f32:
    return V3f32(a.x - b.x, a.y - b.y, a.z - b.z)

fn v3f32_scale(a: V3f32, s: float) -> V3f32:
    return V3f32(a.x * s, a.y * s, a.z * s)

fn v3f32_dot(a: V3f32, b: V3f32) -> float:
    return a.x * b.x + a.y * b.y + a.z * b.z

fn v3f32_cross(a: V3f32, b: V3f32) -> V3f32:
    rx := a.y * b.z - a.z * b.y
    ry := a.z * b.x - a.x * b.z
    rz := a.x * b.y - a.y * b.x
    return V3f32(rx, ry, rz)

fn v3f32_length_sq(a: V3f32) -> float:
    return a.x * a.x + a.y * a.y + a.z * a.z

fn v3f32_distance_sq(a: V3f32, b: V3f32) -> float:
    dx := a.x - b.x
    dy := a.y - b.y
    dz := a.z - b.z
    return dx * dx + dy * dy + dz * dz

fn v3s16_to_f32(v: V3s16) -> V3f32:
    fx := v.x * 1.0
    fy := v.y * 1.0
    fz := v.z * 1.0
    return V3f32(fx, fy, fz)

fn v3f32_to_s16(v: V3f32) -> V3s16:
    // Floor conversion
    ix := int(v.x)
    iy := int(v.y)
    iz := int(v.z)
    return V3s16(ix, iy, iz)
