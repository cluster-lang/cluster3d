// Pure Cluster Base Map Interface
// Translated from Luanti src/map.h and map.cpp

import "mapnode" as mn
import "mapblock" as mb
import "mapsector" as ms

struct Map:
    sectors: vector[ms.MapSector]
    total_blocks_count: int = 0

fn map_new() -> Map:
    let m: Map = Map()
    return m

fn map_get_sector_index(&m: Map, sx: int, sz: int) -> int:
    let n: int = len(m.sectors)
    let mut i: int = 0
    while i < n:
        if m.sectors[i].pos_x == sx and m.sectors[i].pos_z == sz:
            return i
        i = i + 1
    return -1

fn map_get_or_create_sector(&m: Map, sx: int, sz: int) -> int:
    let idx: int = map_get_sector_index(m, sx, sz)
    if idx >= 0:
        return idx
    let mut sec: ms.MapSector = ms.mapsector_new(sx, sz)
    m.sectors.push(sec)
    return len(m.sectors) - 1

fn map_set_block(&m: Map, block: mb.MapBlock) -> void:
    let sec_idx: int = map_get_or_create_sector(m, block.pos_x, block.pos_z)
    ms.mapsector_insert_block(m.sectors[sec_idx], block)
    m.total_blocks_count = m.total_blocks_count + 1

fn map_get_block_count(m: Map) -> int:
    return m.total_blocks_count
