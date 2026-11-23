// Pure Cluster Server Map
// Translated from Luanti src/servermap.h and servermap.cpp

import "map" as map_base
import "mapblock" as mb

struct ServerMap:
    base_map: map_base.Map
    saved_blocks_count: int = 0
    loaded_blocks_count: int = 0
    is_database_connected: bool = false

fn servermap_new() -> ServerMap:
    let mut sm: ServerMap = ServerMap()
    sm.base_map = map_base.map_new()
    sm.is_database_connected = true
    return sm

fn servermap_save_block(&sm: ServerMap, block: mb.MapBlock) -> bool:
    map_base.map_set_block(sm.base_map, block)
    sm.saved_blocks_count = sm.saved_blocks_count + 1
    return true

fn servermap_load_block(&sm: ServerMap, bx: int, by: int, bz: int) -> mb.MapBlock:
    sm.loaded_blocks_count = sm.loaded_blocks_count + 1
    let blk: mb.MapBlock = mb.mapblock_new(bx, by, bz)
    return blk

fn servermap_get_saved_count(sm: ServerMap) -> int:
    return sm.saved_blocks_count

fn servermap_get_loaded_count(sm: ServerMap) -> int:
    return sm.loaded_blocks_count
