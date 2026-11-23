// minecraft-cluster: 16x16x16 Voxel Chunk Block (MapBlock)
// Ported from Luanti/Minetest (mapblock.h / mapblock.cpp) to 100% Pure Cluster Language

model MapBlock:
    pos_x: int
    pos_y: int
    pos_z: int
    nodes: vector[int]
    lights: vector[int]
    is_modified: bool

fn block_local_index(lx: int, ly: int, lz: int) -> int:
    return lz * 256 + ly * 16 + lx

fn mapblock_new(cx: int, cy: int, cz: int) -> MapBlock:
    n: vector[int] := []
    l: vector[int] := []
    i := 0
    while i < 4096:
        n.push(0)
        l.push(0)
        i = i + 1
    return MapBlock(cx, cy, cz, n, l, false)

fn mapblock_get_node(b: MapBlock, lx: int, ly: int, lz: int) -> int:
    if lx < 0 or lx >= 16 or ly < 0 or ly >= 16 or lz < 0 or lz >= 16:
        return 127
    idx := block_local_index(lx, ly, lz)
    return b.nodes[idx]

fn mapblock_set_node(&b: MapBlock, lx: int, ly: int, lz: int, c: int):
    if lx < 0 or lx >= 16 or ly < 0 or ly >= 16 or lz < 0 or lz >= 16:
        return
    idx := block_local_index(lx, ly, lz)
    b.nodes[idx] = c
    b.is_modified = true

fn mapblock_get_light(b: MapBlock, lx: int, ly: int, lz: int) -> int:
    if lx < 0 or lx >= 16 or ly < 0 or ly >= 16 or lz < 0 or lz >= 16:
        return 0
    idx := block_local_index(lx, ly, lz)
    return b.lights[idx]

fn mapblock_set_light(&b: MapBlock, lx: int, ly: int, lz: int, light_val: int):
    if lx < 0 or lx >= 16 or ly < 0 or ly >= 16 or lz < 0 or lz >= 16:
        return
    idx := block_local_index(lx, ly, lz)
    b.lights[idx] = light_val
    b.is_modified = true
