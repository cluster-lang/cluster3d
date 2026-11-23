// minecraft-cluster: 3D DDA Voxel Grid Raycast & Targeting
// Ported from Luanti/Minetest (raycast.cpp / voxelalgorithms.h) to 100% Pure Cluster Language

import "../voxel/mapnode" as node
import "../world/world_map" as wm

model RayHit:
    hit: bool
    hit_x: int
    hit_y: int
    hit_z: int
    normal_x: int
    normal_y: int
    normal_z: int
    distance: float

fn abs_float(f: float) -> float:
    if f < 0.0:
        return -f
    return f

fn sign_float(f: float) -> int:
    if f > 0.0:
        return 1
    elif f < 0.0:
        return -1
    return 0

fn raycast_voxel(w: wm::World,
                  start_x: float, start_y: float, start_z: float,
                  dir_x: float, dir_y: float, dir_z: float,
                  max_dist: float) -> RayHit:
    cur_x := int(start_x)
    cur_y := int(start_y)
    cur_z := int(start_z)

    step_x := sign_float(dir_x)
    step_y := sign_float(dir_y)
    step_z := sign_float(dir_z)

    inv_dx := 1000000.0 if dir_x == 0.0 else 1.0 / abs_float(dir_x)
    inv_dy := 1000000.0 if dir_y == 0.0 else 1.0 / abs_float(dir_y)
    inv_dz := 1000000.0 if dir_z == 0.0 else 1.0 / abs_float(dir_z)

    t_max_x := 0.0
    if step_x > 0:
        t_max_x = ((cur_x + 1) * 1.0 - start_x) * inv_dx
    else:
        t_max_x = (start_x - cur_x * 1.0) * inv_dx

    t_max_y := 0.0
    if step_y > 0:
        t_max_y = ((cur_y + 1) * 1.0 - start_y) * inv_dy
    else:
        t_max_y = (start_y - cur_y * 1.0) * inv_dy

    t_max_z := 0.0
    if step_z > 0:
        t_max_z = ((cur_z + 1) * 1.0 - start_z) * inv_dz
    else:
        t_max_z = (start_z - cur_z * 1.0) * inv_dz

    t_delta_x := inv_dx
    t_delta_y := inv_dy
    t_delta_z := inv_dz

    norm_x := 0
    norm_y := 0
    norm_z := 0
    traveled := 0.0

    while traveled <= max_dist:
        c := wm::world_get_node(w, cur_x, cur_y, cur_z)
        if node::mapnode_is_solid(node::mapnode_new(c, 0, 0)):
            return RayHit(true, cur_x, cur_y, cur_z, norm_x, norm_y, norm_z, traveled)

        if t_max_x < t_max_y:
            if t_max_x < t_max_z:
                cur_x = cur_x + step_x
                traveled = t_max_x
                t_max_x = t_max_x + t_delta_x
                norm_x = -step_x
                norm_y = 0
                norm_z = 0
            else:
                cur_z = cur_z + step_z
                traveled = t_max_z
                t_max_z = t_max_z + t_delta_z
                norm_x = 0
                norm_y = 0
                norm_z = -step_z
        else:
            if t_max_y < t_max_z:
                cur_y = cur_y + step_y
                traveled = t_max_y
                t_max_y = t_max_y + t_delta_y
                norm_x = 0
                norm_y = -step_y
                norm_z = 0
            else:
                cur_z = cur_z + step_z
                traveled = t_max_z
                t_max_z = t_max_z + t_delta_z
                norm_x = 0
                norm_y = 0
                norm_z = -step_z

    return RayHit(false, 0, 0, 0, 0, 0, 0, max_dist)
