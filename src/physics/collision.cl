// minecraft-cluster: Voxel Collision Detection & Step Physics
// Ported from Luanti/Minetest (collision.cpp / collision.h) to 100% Pure Cluster Language

import "../math/aabb3d" as aabb
import "../voxel/mapnode" as node
import "../world/world_map" as wm

model MoveResult:
    x: float
    y: float
    z: float
    speed_x: float
    speed_y: float
    speed_z: float
    touching_ground: bool
    collided_x: bool
    collided_z: bool

fn floor_to_int(f: float) -> int:
    i := int(f)
    if f < (i * 1.0):
        return i - 1
    return i

fn ceil_to_int(f: float) -> int:
    i := int(f)
    if f > (i * 1.0):
        return i + 1
    return i

fn move_entity_simple(w: wm::World,
                      cur_x: float, cur_y: float, cur_z: float,
                      speed_x: float, speed_y: float, speed_z: float,
                      half_width: float, height: float,
                      dtime: float, gravity: float) -> MoveResult:
    new_vx := speed_x
    new_vy := speed_y - gravity * dtime
    new_vz := speed_z

    target_x := cur_x + new_vx * dtime
    target_y := cur_y + new_vy * dtime
    target_z := cur_z + new_vz * dtime

    res_x := cur_x
    res_y := cur_y
    res_z := cur_z
    touching_ground := false
    col_x := false
    col_z := false

    // 1. Resolve Y axis first (Vertical gravity/jumping)
    min_x := floor_to_int(cur_x - half_width)
    max_x := ceil_to_int(cur_x + half_width)
    min_z := floor_to_int(cur_z - half_width)
    max_z := ceil_to_int(cur_z + half_width)

    if new_vy < 0.0:
        // Falling down: test ground blocks
        check_y := floor_to_int(target_y)
        ground_blocked := false
        gx := min_x
        while gx <= max_x and not ground_blocked:
            gz := min_z
            while gz <= max_z and not ground_blocked:
                c := wm::world_get_node(w, gx, check_y, gz)
                if node::mapnode_is_solid(node::mapnode_new(c, 0, 0)):
                    ground_blocked = true
                gz = gz + 1
            gx = gx + 1

        if ground_blocked:
            res_y = (check_y + 1) * 1.0
            new_vy = 0.0
            touching_ground = true
        else:
            res_y = target_y
    else:
        res_y = target_y

    // 2. Resolve X axis
    check_x := floor_to_int(target_x + (half_width if new_vx > 0.0 else -half_width))
    x_blocked := false
    y_min := floor_to_int(res_y)
    y_max := floor_to_int(res_y + height)
    gy := y_min
    while gy <= y_max and not x_blocked:
        gz := min_z
        while gz <= max_z and not x_blocked:
            c := wm::world_get_node(w, check_x, gy, gz)
            if node::mapnode_is_solid(node::mapnode_new(c, 0, 0)):
                x_blocked = true
            gz = gz + 1
        gy = gy + 1

    if x_blocked:
        new_vx = 0.0
        col_x = true
    else:
        res_x = target_x

    // 3. Resolve Z axis
    check_z := floor_to_int(target_z + (half_width if new_vz > 0.0 else -half_width))
    z_blocked := false
    gy = y_min
    while gy <= y_max and not z_blocked:
        gx := min_x
        while gx <= max_x and not z_blocked:
            c := wm::world_get_node(w, gx, gy, check_z)
            if node::mapnode_is_solid(node::mapnode_new(c, 0, 0)):
                z_blocked = true
            gx = gx + 1
        gy = gy + 1

    if z_blocked:
        new_vz = 0.0
        col_z = true
    else:
        res_z = target_z

    return MoveResult(res_x, res_y, res_z, new_vx, new_vy, new_vz, touching_ground, col_x, col_z)
