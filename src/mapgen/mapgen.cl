// Luanti / Minetest Mapgen Parameters & Chunk Math in Pure Cluster Language (.cl)

import "math/vector3" as vec

const MAPGEN_V5         := 1
const MAPGEN_V6         := 2
const MAPGEN_V7         := 3
const MAPGEN_VALLEYS    := 4
const MAPGEN_CARPATHIAN := 5
const MAPGEN_FLAT       := 6
const MAPGEN_FRACTAL    := 7
const MAPGEN_SINGLENODE := 8

const CHUNKSIZE := 5

struct MapgenParams:
    mg_type: int
    seed: int
    water_level: int
    chunksize: int
    flags: int

fn mapgen_params_new(mg_type: int, seed: int, water_level: int) -> MapgenParams:
    return MapgenParams(
        mg_type: mg_type,
        seed: seed,
        water_level: water_level,
        chunksize: CHUNKSIZE,
        flags: 0
    )

fn mapgen_get_chunk_min(block_pos: vec::V3s16) -> vec::V3s16:
    cx := (block_pos.x / CHUNKSIZE) * CHUNKSIZE
    cy := (block_pos.y / CHUNKSIZE) * CHUNKSIZE
    cz := (block_pos.z / CHUNKSIZE) * CHUNKSIZE
    return vec::v3s16_new(cx, cy, cz)

fn mapgen_get_chunk_max(block_pos: vec::V3s16) -> vec::V3s16:
    min_p := mapgen_get_chunk_min(block_pos)
    return vec::v3s16_new(min_p.x + CHUNKSIZE - 1, min_p.y + CHUNKSIZE - 1, min_p.z + CHUNKSIZE - 1)
