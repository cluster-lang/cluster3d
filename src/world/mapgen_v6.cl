// minecraft-cluster: Procedural Voxel Map Generator (Mapgen V6)
// Ported from Luanti/Minetest (mapgen/mapgen_v6.cpp) to 100% Pure Cluster Language

import "../math/noise" as noise
import "../voxel/mapnode" as node
import "../voxel/mapblock" as mb
import "world_map" as wm

fn generate_chunk(w: &wm::World, cx: int, cy: int, cz: int, seed: int):
    chunk_idx := wm::world_get_or_create_chunk(w, cx, cy, cz)
    base_x := cx * 16
    base_y := cy * 16
    base_z := cz * 16
    sea_level := 0

    lz := 0
    while lz < 16:
        gz := base_z + lz
        lx := 0
        while lx < 16:
            gx := base_x + lx
            // 2D terrain height calculation via Perlin noise
            fx := gx * 0.05
            fz := gz * 0.05
            height_noise := noise::perlin_octaves_2d(fx, fz, 3, 0.5, 2.0, seed)
            // Ground height ranges between -10 and 25
            ground_y := int(height_noise * 35.0) - 10

            ly := 0
            while ly < 16:
                gy := base_y + ly
                block_content := node::content_air()

                if gy <= ground_y:
                    // 3D cave carving noise
                    cave_val := noise::perlin_3d(gx * 0.1, gy * 0.1, gz * 0.1, seed + 100)
                    is_cave := cave_val > 0.65 and gy < ground_y - 2

                    if is_cave:
                        if gy <= sea_level:
                            block_content = node::content_water()
                        else:
                            block_content = node::content_air()
                    elif gy == ground_y:
                        if gy <= sea_level + 1:
                            block_content = node::content_sand()
                        else:
                            block_content = node::content_grass()
                    elif gy >= ground_y - 3:
                        block_content = node::content_dirt()
                    elif gy <= -30:
                        block_content = node::content_bedrock()
                    else:
                        // Stone with procedural ore vein placement
                        ore_hash := noise::hash_coords_3d(gx, gy, gz, seed + 333) % 100
                        if ore_hash < 0:
                            ore_hash = -ore_hash

                        if ore_hash == 1 and gy < -15:
                            block_content = node::content_diamond_ore()
                        elif ore_hash < 4 and gy < -5:
                            block_content = node::content_gold_ore()
                        elif ore_hash < 10 and gy < 10:
                            block_content = node::content_iron_ore()
                        elif ore_hash < 20:
                            block_content = node::content_coal_ore()
                        else:
                            block_content = node::content_stone()
                elif gy <= sea_level:
                    block_content = node::content_water()

                mb::mapblock_set_node(w.chunk_blocks[chunk_idx], lx, ly, lz, block_content)
                ly = ly + 1
            lx = lx + 1
        lz = lz + 1

    // Second pass: plant trees on valid ground nodes
    tlz := 2
    while tlz < 14:
        tgz := base_z + tlz
        tlx := 2
        while tlx < 14:
            tgx := base_x + tlx
            fx := tgx * 0.05
            fz := tgz * 0.05
            h_noise := noise::perlin_octaves_2d(fx, fz, 3, 0.5, 2.0, seed)
            t_ground := int(h_noise * 35.0) - 10

            // Tree condition: above sea level, within chunk's vertical boundary
            if t_ground > sea_level + 1 and t_ground >= base_y and t_ground < base_y + 10:
                t_hash := noise::hash_coords(tgx, tgz, seed + 555) % 20
                if t_hash == 0:
                    // Plant tree trunk (height 4)
                    th := 1
                    while th <= 4:
                        wm::world_set_node(w, tgx, t_ground + th, tgz, node::content_wood())
                        th = th + 1

                    // Leaves canopy (3x3 at height 4, 3x3 at height 5, 1 at top height 6)
                    dx := -1
                    while dx <= 1:
                        dz := -1
                        while dz <= 1:
                            if dx != 0 or dz != 0:
                                wm::world_set_node(w, tgx + dx, t_ground + 4, tgz + dz, node::content_leaves())
                                wm::world_set_node(w, tgx + dx, t_ground + 5, tgz + dz, node::content_leaves())
                            dz = dz + 1
                        dx = dx + 1
                    wm::world_set_node(w, tgx, t_ground + 6, tgz, node::content_leaves())
            tlx = tlx + 1
        tlz = tlz + 1
