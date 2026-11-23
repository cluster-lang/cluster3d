// minecraft-cluster: 3D Voxel A* Pathfinding Navigation Engine
// Ported from Luanti/Minetest (pathfinder.cpp) to 100% Pure Cluster Language

import "../voxel/mapnode" as node
import "../world/world_map" as wm
import "../math/vector3" as vec

model PathNode:
    x: int
    y: int
    z: int
    g_cost: int
    h_cost: int
    parent_idx: int

fn manhattan_dist(x1: int, y1: int, z1: int, x2: int, y2: int, z2: int) -> int:
    dx := x1 - x2
    dy := y1 - y2
    dz := z1 - z2
    if dx < 0:
        dx = -dx
    if dy < 0:
        dy = -dy
    if dz < 0:
        dz = -dz
    return dx + dy + dz

fn is_standable(w: wm::World, x: int, y: int, z: int) -> bool:
    // Standable means: block at (x, y, z) is air, block at (x, y+1, z) is air (headroom),
    // and block at (x, y-1, z) is solid (ground).
    c_foot := wm::world_get_node(w, x, y, z)
    c_head := wm::world_get_node(w, x, y + 1, z)
    c_ground := wm::world_get_node(w, x, y - 1, z)

    foot_clear := not node::mapnode_is_solid(node::mapnode_new(c_foot, 0, 0))
    head_clear := not node::mapnode_is_solid(node::mapnode_new(c_head, 0, 0))
    ground_solid := node::mapnode_is_solid(node::mapnode_new(c_ground, 0, 0))

    return foot_clear and head_clear and ground_solid

fn find_path_3d(w: wm::World,
                sx: int, sy: int, sz: int,
                tx: int, ty: int, tz: int,
                max_steps: int) -> vector[vec::V3s16]:
    path: vector[vec::V3s16] := []
    if not is_standable(w, tx, ty, tz):
        return path

    open_nodes: vector[PathNode] := []
    closed_keys: vector[string] := []

    h0 := manhattan_dist(sx, sy, sz, tx, ty, tz)
    open_nodes.push(PathNode(sx, sy, sz, 0, h0, -1))

    found_idx := -1
    step := 0

    while open_nodes.len() > 0 and step < max_steps:
        // Find node with minimum f_cost = g + h
        best_idx := 0
        best_f := open_nodes[0].g_cost + open_nodes[0].h_cost
        i := 1
        while i < open_nodes.len():
            f := open_nodes[i].g_cost + open_nodes[i].h_cost
            if f < best_f:
                best_f = f
                best_idx = i
            i = i + 1

        curr := open_nodes[best_idx]
        if curr.x == tx and curr.y == ty and curr.z == tz:
            found_idx = best_idx
            break

        curr_key := str(curr.x) + "," + str(curr.y) + "," + str(curr.z)
        closed_keys.push(curr_key)

        // Generate 4 horizontal moves + jumps/drops
        dxs: vector[int] := [1, -1, 0, 0]
        dzs: vector[int] := [0, 0, 1, -1]
        m := 0
        while m < 4:
            nx := curr.x + dxs[m]
            nz := curr.z + dzs[m]

            // Test walking level (ny = curr.y), jumping (ny = curr.y + 1), or dropping (ny = curr.y - 1)
            dys: vector[int] := [0, 1, -1]
            d := 0
            while d < 3:
                ny := curr.y + dys[d]
                if is_standable(w, nx, ny, nz):
                    n_key := str(nx) + "," + str(ny) + "," + str(nz)
                    // Check if in closed
                    in_closed := false
                    c_i := 0
                    while c_i < closed_keys.len():
                        if closed_keys[c_i] == n_key:
                            in_closed = true
                            break
                        c_i = c_i + 1

                    if not in_closed:
                        new_g := curr.g_cost + 1
                        new_h := manhattan_dist(nx, ny, nz, tx, ty, tz)
                        open_nodes.push(PathNode(nx, ny, nz, new_g, new_h, best_idx))
                d = d + 1
            m = m + 1
        step = step + 1

    if found_idx != -1:
        // Backtrack path
        c_idx := found_idx
        while c_idx != -1:
            p := open_nodes[c_idx]
            path.push(vec::v3s16_new(p.x, p.y, p.z))
            c_idx = p.parent_idx
    return path
