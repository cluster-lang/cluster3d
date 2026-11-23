// minecraft-cluster: World Database & Disk Persistence Engine
// Ported from Luanti/Minetest (database/database-files.cpp) to 100% Pure Cluster Language

import "../voxel/mapblock" as mb
import "../world/world_map" as wm

fn serialize_rle(arr: vector[int]) -> string:
    if arr.len() == 0:
        return ""
    res := ""
    cur_val := arr[0]
    count := 1
    i := 1
    while i < arr.len():
        if arr[i] == cur_val:
            count = count + 1
        else:
            res = res + str(cur_val) + "x" + str(count) + ","
            cur_val = arr[i]
            count = 1
        i = i + 1
    res = res + str(cur_val) + "x" + str(count)
    return res

fn deserialize_rle(s: string) -> vector[int]:
    res: vector[int] := []
    if s == "":
        return res

    // Parse comma-separated "VALxCOUNT" tokens
    cur_token := ""
    k := 0
    while k <= s.len():
        ch := ""
        if k < s.len():
            ch = "" + s[k]

        if ch == "," or k == s.len():
            if cur_token != "":
                // Split on 'x'
                x_pos := -1
                j := 0
                while j < cur_token.len():
                    if ("" + cur_token[j]) == "x":
                        x_pos = j
                    j = j + 1

                if x_pos != -1:
                    val_str := cur_token[:x_pos]
                    cnt_str := cur_token[x_pos + 1:]
                    val := int(val_str)
                    cnt := int(cnt_str)
                    c := 0
                    while c < cnt:
                        res.push(val)
                        c = c + 1
            cur_token = ""
        else:
            cur_token = cur_token + ch
        k = k + 1

    return res

fn chunk_file_path(world_dir: string, cx: int, cy: int, cz: int) -> string:
    return world_dir + "/chunk_" + str(cx) + "_" + str(cy) + "_" + str(cz) + ".cldat"

fn db_save_chunk(world_dir: string, b: mb::MapBlock) -> bool:
    path := chunk_file_path(world_dir, b.pos_x, b.pos_y, b.pos_z)
    node_str := serialize_rle(b.nodes)
    light_str := serialize_rle(b.lights)
    content := str(b.pos_x) + "\n" + str(b.pos_y) + "\n" + str(b.pos_z) + "\n" + node_str + "\n" + light_str + "\n"
    file_write(path, content)
    return true

fn db_load_chunk(world_dir: string, cx: int, cy: int, cz: int) -> mb::MapBlock:
    path := chunk_file_path(world_dir, cx, cy, cz)
    if not file_exists(path):
        return mb::mapblock_new(cx, cy, cz)

    raw := file_read(path)
    lines := raw.split("\n")
    if lines.len() < 5:
        return mb::mapblock_new(cx, cy, cz)

    px := int(lines[0])
    py := int(lines[1])
    pz := int(lines[2])
    nodes := deserialize_rle(lines[3])
    lights := deserialize_rle(lines[4])

    // Pad if needed
    while nodes.len() < 4096:
        nodes.push(0)
    while lights.len() < 4096:
        lights.push(0)

    return mb::MapBlock(px, py, pz, nodes, lights, false)

fn db_save_world(world_dir: string, w: wm::World, time_of_day: int, seed: int):
    // Save all modified chunks
    i := 0
    while i < w.chunk_blocks.len():
        if w.chunk_blocks[i].is_modified:
            db_save_chunk(world_dir, w.chunk_blocks[i])
        i = i + 1

    // Save world meta
    meta_path := world_dir + "/world.meta"
    meta_content := "seed=" + str(seed) + "\ntime_of_day=" + str(time_of_day) + "\nchunks=" + str(w.chunk_keys.len()) + "\n"
    file_write(meta_path, meta_content)
