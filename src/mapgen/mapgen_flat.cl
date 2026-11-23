// Luanti / Minetest Flat Mapgen in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenFlat:
    params: mg::MapgenParams
    ground_level: int
    lake_depth: int

fn mapgen_flat_new(params: mg::MapgenParams, ground_level: int) -> MapgenFlat:
    return MapgenFlat(params: params, ground_level: ground_level, lake_depth: -4)

fn mapgen_flat_get_ground_height(f: MapgenFlat, x: int, z: int) -> int:
    return f.ground_level

fn mapgen_flat_sample_node(f: MapgenFlat, pos: vec::V3s16) -> string:
    if pos.y <= f.ground_level:
        if pos.y == f.ground_level:
            return "default:dirt_with_grass"
        elif pos.y >= f.ground_level - 3:
            return "default:dirt"
        return "default:stone"
    elif pos.y <= f.params.water_level:
        return "default:water_source"
    return "air"
