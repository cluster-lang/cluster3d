// Luanti / Minetest Numeric & Math Utilities in Pure Cluster Language (.cl)

import "math/vector3" as vec

const MAP_BLOCKSIZE := 16
const BS := 10.0

fn rangelim_int(v: int, min_val: int, max_val: int) -> int:
    if v < min_val:
        return min_val
    if v > max_val:
        return max_val
    return v

fn rangelim_float(v: float, min_val: float, max_val: float) -> float:
    if v < min_val:
        return min_val
    if v > max_val:
        return max_val
    return v

// Block Container Coordinate Partitioning: (p >= 0 ? p : p - d + 1) / d
fn get_container_pos(p: int, d: int) -> int:
    if p >= 0:
        return p / d
    return (p - d + 1) / d

fn get_container_offset(p: int, d: int) -> int:
    c := get_container_pos(p, d)
    return p - c * d

fn get_container_pos_v3(p: vec::V3s16, d: int) -> vec::V3s16:
    return vec::v3s16_new(
        get_container_pos(p.x, d),
        get_container_pos(p.y, d),
        get_container_pos(p.z, d)
    )

fn is_in_area_v3(p: vec::V3s16, d: int) -> bool:
    if p.x < 0 or p.x >= d:
        return false
    if p.y < 0 or p.y >= d:
        return false
    if p.z < 0 or p.z >= d:
        return false
    return true

fn componentwise_min(a: vec::V3s16, b: vec::V3s16) -> vec::V3s16:
    min_x := a.x if a.x < b.x else b.x
    min_y := a.y if a.y < b.y else b.y
    min_z := a.z if a.z < b.z else b.z
    return vec::v3s16_new(min_x, min_y, min_z)

fn componentwise_max(a: vec::V3s16, b: vec::V3s16) -> vec::V3s16:
    max_x := a.x if a.x > b.x else b.x
    max_y := a.y if a.y > b.y else b.y
    max_z := a.z if a.z > b.z else b.z
    return vec::v3s16_new(max_x, max_y, max_z)

// Wrap angle to [0, 360)
fn wrap_degrees(deg: float) -> float:
    d := deg
    while d < 0.0:
        d = d + 360.0
    while d >= 360.0:
        d = d - 360.0
    return d

// Wrap angle to [-180, 180)
fn wrap_degrees_180(deg: float) -> float:
    d := wrap_degrees(deg)
    if d >= 180.0:
        d = d - 360.0
    return d

// Linear Interpolation
fn lerp_float(a: float, b: float, t: float) -> float:
    return a + (b - a) * t

// MeshGrid Container
struct MeshGrid:
    cell_size: int

fn meshgrid_new(cell_size: int) -> MeshGrid:
    return MeshGrid(cell_size: cell_size)

fn meshgrid_get_cell_pos(grid: MeshGrid, p: int) -> int:
    neg := 1 if p < 0 else 0
    return (p - neg * (grid.cell_size - 1)) / grid.cell_size

fn meshgrid_get_mesh_pos(grid: MeshGrid, p: int) -> int:
    return meshgrid_get_cell_pos(grid, p) * grid.cell_size

fn meshgrid_get_cell_pos_v3(grid: MeshGrid, p: vec::V3s16) -> vec::V3s16:
    return vec::v3s16_new(
        meshgrid_get_cell_pos(grid, p.x),
        meshgrid_get_cell_pos(grid, p.y),
        meshgrid_get_cell_pos(grid, p.z)
    )

fn meshgrid_get_offset_index(grid: MeshGrid, offset: vec::V3s16) -> int:
    return (offset.z * grid.cell_size + offset.y) * grid.cell_size + offset.x

// MurmurHash64A Algorithm for coordinate and byte hashing
fn murmur_hash_64_string(key: string, seed: int) -> int:
    m := 14313749767032793077
    r := 47
    h := seed ^ (key.len() * m)
    i := 0
    while i < key.len():
        k := ord(key[i]) * m
        k = k ^ (k >> r)
        k = k * m
        h = h ^ k
        h = h * m
        i = i + 1
    h = h ^ (h >> r)
    h = h * m
    h = h ^ (h >> r)
    return h
