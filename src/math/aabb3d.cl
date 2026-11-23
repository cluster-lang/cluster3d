// minecraft-cluster: 3D Axis-Aligned Bounding Box (AABB) Library
// Ported from Luanti/Minetest (aabbox3d.h) to 100% Pure Cluster Language

model AABB3D:
    min_x: float
    min_y: float
    min_z: float
    max_x: float
    max_y: float
    max_z: float

fn aabb3d_new(min_x: float, min_y: float, min_z: float, max_x: float, max_y: float, max_z: float) -> AABB3D:
    return AABB3D(min_x, min_y, min_z, max_x, max_y, max_z)

fn aabb3d_volume(b: AABB3D) -> float:
    dx := b.max_x - b.min_x
    dy := b.max_y - b.min_y
    dz := b.max_z - b.min_z
    if dx < 0.0 or dy < 0.0 or dz < 0.0:
        return 0.0
    return dx * dy * dz

fn aabb3d_contains_point(b: AABB3D, x: float, y: float, z: float) -> bool:
    if x < b.min_x or x > b.max_x:
        return false
    if y < b.min_y or y > b.max_y:
        return false
    if z < b.min_z or z > b.max_z:
        return false
    return true

fn aabb3d_intersects(a: AABB3D, b: AABB3D) -> bool:
    if a.max_x < b.min_x or a.min_x > b.max_x:
        return false
    if a.max_y < b.min_y or a.min_y > b.max_y:
        return false
    if a.max_z < b.min_z or a.min_z > b.max_z:
        return false
    return true

fn aabb3d_add_offset(b: AABB3D, ox: float, oy: float, oz: float) -> AABB3D:
    return AABB3D(b.min_x + ox, b.min_y + oy, b.min_z + oz,
                  b.max_x + ox, b.max_y + oy, b.max_z + oz)

fn aabb3d_expand(b: AABB3D, margin: float) -> AABB3D:
    return AABB3D(b.min_x - margin, b.min_y - margin, b.min_z - margin,
                  b.max_x + margin, b.max_y + margin, b.max_z + margin)
