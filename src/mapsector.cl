// Pure Cluster MapSector Representation
// Translated from Luanti src/mapsector.h and mapsector.cpp

import "mapblock" as mb

struct MapSector:
    pos_x: int = 0
    pos_z: int = 0
    blocks: vector[mb.MapBlock]

fn mapsector_new(sx: int, sz: int) -> MapSector:
    let mut ms: MapSector = MapSector()
    ms.pos_x = sx
    ms.pos_z = sz
    return ms

fn mapsector_insert_block(&ms: MapSector, block: mb.MapBlock) -> void:
    let n: int = len(ms.blocks)
    let mut i: int = 0
    while i < n:
        if ms.blocks[i].pos_y == block.pos_y:
            ms.blocks[i] = block
            return
        i = i + 1
    ms.blocks.push(block)

fn mapsector_get_block(&ms: MapSector, by: int) -> int:
    let n: int = len(ms.blocks)
    let mut i: int = 0
    while i < n:
        if ms.blocks[i].pos_y == by:
            return i
        i = i + 1
    return -1

fn mapsector_block_count(ms: MapSector) -> int:
    return len(ms.blocks)
