// Pure Cluster Collision Physics
// Translated from Luanti src/collision.h and collision.cpp

struct AABB3d:
    min_x: float = 0.0
    min_y: float = 0.0
    min_z: float = 0.0
    max_x: float = 1.0
    max_y: float = 1.0
    max_z: float = 1.0

struct CollisionMoveResult:
    collides: bool = false
    collides_xz: bool = false
    standing_on_object: bool = false
    touching_ground: bool = false
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    speed_x: float = 0.0
    speed_y: float = 0.0
    speed_z: float = 0.0

fn aabb3d_new(x1: float, y1: float, z1: float, x2: float, y2: float, z2: float) -> AABB3d:
    let mut b: AABB3d = AABB3d()
    b.min_x = x1
    b.min_y = y1
    b.min_z = z1
    b.max_x = x2
    b.max_y = y2
    b.max_z = z2
    return b

fn aabb3d_intersects(a: AABB3d, b: AABB3d) -> bool:
    if a.max_x < b.min_x or a.min_x > b.max_x:
        return false
    if a.max_y < b.min_y or a.min_y > b.max_y:
        return false
    if a.max_z < b.min_z or a.min_z > b.max_z:
        return false
    return true

fn collision_move_simple(cbox: AABB3d, px: float, py: float, pz: float, vx: float, vy: float, vz: float, dtime: float) -> CollisionMoveResult:
    let mut res: CollisionMoveResult = CollisionMoveResult()
    res.pos_x = px + vx * dtime
    res.pos_y = py + vy * dtime
    res.pos_z = pz + vz * dtime
    res.speed_x = vx
    res.speed_y = vy
    res.speed_z = vz
    if res.pos_y <= 0.0:
        res.pos_y = 0.0
        res.speed_y = 0.0
        res.touching_ground = true
        res.collides = true
    return res
