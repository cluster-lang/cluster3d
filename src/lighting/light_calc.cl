// minecraft-cluster: 3D Voxel Lighting and Attenuation Propagation
// Ported from Luanti/Minetest (voxelalgorithms.cpp / light.h) to 100% Pure Cluster Language

import "../voxel/mapblock" as mb
import "../voxel/mapnode" as node

fn calculate_sunlight(b: &mb::MapBlock):
    // Cast sunlight down through transparent nodes
    lz := 0
    while lz < 16:
        lx := 0
        while lx < 16:
            sun_val := 15
            ly := 15
            while ly >= 0:
                c := mb::mapblock_get_node(b, lx, ly, lz)
                if c == node::content_air() or c == node::content_leaves() or c == node::content_torch():
                    mb::mapblock_set_light(b, lx, ly, lz, sun_val)
                elif c == node::content_water():
                    // Water attenuates sunlight by 2 per level
                    sun_val = sun_val - 2
                    if sun_val < 0:
                        sun_val = 0
                    mb::mapblock_set_light(b, lx, ly, lz, sun_val)
                else:
                    // Solid opaque block blocks all sunlight
                    sun_val = 0
                    mb::mapblock_set_light(b, lx, ly, lz, 0)
                ly = ly - 1
            lx = lx + 1
        lz = lz + 1

fn spread_light_step(b: &mb::MapBlock) -> int:
    // 6-Neighbor Manhattan flood-fill light spreading
    changes := 0
    lz := 0
    while lz < 16:
        ly := 0
        while ly < 16:
            lx := 0
            while lx < 16:
                c := mb::mapblock_get_node(b, lx, ly, lz)
                if c == node::content_air() or c == node::content_leaves():
                    cur_light := mb::mapblock_get_light(b, lx, ly, lz)
                    max_neighbor := 0

                    if lx > 0:
                        l := mb::mapblock_get_light(b, lx - 1, ly, lz)
                        if l > max_neighbor:
                            max_neighbor = l
                    if lx < 15:
                        l := mb::mapblock_get_light(b, lx + 1, ly, lz)
                        if l > max_neighbor:
                            max_neighbor = l
                    if ly > 0:
                        l := mb::mapblock_get_light(b, lx, ly - 1, lz)
                        if l > max_neighbor:
                            max_neighbor = l
                    if ly < 15:
                        l := mb::mapblock_get_light(b, lx, ly + 1, lz)
                        if l > max_neighbor:
                            max_neighbor = l
                    if lz > 0:
                        l := mb::mapblock_get_light(b, lx, ly, lz - 1)
                        if l > max_neighbor:
                            max_neighbor = l
                    if lz < 15:
                        l := mb::mapblock_get_light(b, lx, ly, lz + 1)
                        if l > max_neighbor:
                            max_neighbor = l

                    spread_val := max_neighbor - 1
                    if spread_val > cur_light:
                        mb::mapblock_set_light(b, lx, ly, lz, spread_val)
                        changes = changes + 1
                lx = lx + 1
            ly = ly + 1
        lz = lz + 1
    return changes
