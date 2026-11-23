// minecraft-cluster: Spatial Chunk Map Container
// Ported from Luanti/Minetest (map.h / servermap.cpp) to 100% Pure Cluster Language

import "../voxel/mapblock" as mb

model World:
    chunk_keys: vector[string]
    chunk_blocks: vector[mb::MapBlock]

fn world_new() -> World:
    k: vector[string] := []
    b: vector[mb::MapBlock] := []
    return World(k, b)

fn chunk_key(cx: int, cy: int, cz: int) -> string:
    return str(cx) + "," + str(cy) + "," + str(cz)

fn world_find_chunk_idx(w: World, cx: int, cy: int, cz: int) -> int:
    key := chunk_key(cx, cy, cz)
    i := 0
    n := w.chunk_keys.len()
    while i < n:
        if w.chunk_keys[i] == key:
            return i
        i = i + 1
    return -1

fn world_get_or_create_chunk(&w: World, cx: int, cy: int, cz: int) -> int:
    idx := world_find_chunk_idx(w, cx, cy, cz)
    if idx != -1:
        return idx
    new_block := mb::mapblock_new(cx, cy, cz)
    key := chunk_key(cx, cy, cz)
    w.chunk_keys.push(key)
    w.chunk_blocks.push(new_block)
    return w.chunk_keys.len() - 1

fn floor_div(a: int, b: int) -> int:
    res := a / b
    rem := a % b
    if rem != 0:
        if a < 0 and b > 0:
            res = res - 1
        elif a > 0 and b < 0:
            res = res - 1
    return res

fn mod_pos(a: int, b: int) -> int:
    r := a % b
    if r < 0:
        r = r + b
    return r

fn world_get_node(w: World, gx: int, gy: int, gz: int) -> int:
    cx := floor_div(gx, 16)
    cy := floor_div(gy, 16)
    cz := floor_div(gz, 16)
    idx := world_find_chunk_idx(w, cx, cy, cz)
    if idx == -1:
        return 127 // CONTENT_IGNORE
    lx := mod_pos(gx, 16)
    ly := mod_pos(gy, 16)
    lz := mod_pos(gz, 16)
    return mb::mapblock_get_node(w.chunk_blocks[idx], lx, ly, lz)

fn world_set_node(&w: World, gx: int, gy: int, gz: int, c: int):
    cx := floor_div(gx, 16)
    cy := floor_div(gy, 16)
    cz := floor_div(gz, 16)
    idx := world_get_or_create_chunk(w, cx, cy, cz)
    lx := mod_pos(gx, 16)
    ly := mod_pos(gy, 16)
    lz := mod_pos(gz, 16)
    mb::mapblock_set_node(w.chunk_blocks[idx], lx, ly, lz, c)
