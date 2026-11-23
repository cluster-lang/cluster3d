// Luanti / Minetest Mapgen v7 Mountain & River Generator in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenV7:
    params: mg::MapgenParams
    mountain_height: int

fn mapgen_v7_new(params: mg::MapgenParams) -> MapgenV7:
    return MapgenV7(params: params, mountain_height: 35)

fn mapgen_v7_get_ground_height(v7: MapgenV7, x: int, z: int) -> int:
    base_h := 10 + (x * 54321 + z * 98765 + v7.params.seed) % 12
    return base_h

fn mapgen_v7_is_mountain(v7: MapgenV7, pos: vec::V3s16) -> bool:
    if pos.y > 20 and pos.y <= v7.mountain_height:
        return ((pos.x * 31 + pos.z * 17) % 7) > 2
    return false

fn mapgen_v7_sample_node(v7: MapgenV7, pos: vec::V3s16) -> string:
    ground_y := mapgen_v7_get_ground_height(v7, pos.x, pos.z)
    if pos.y <= ground_y:
        if pos.y == ground_y:
            return "default:dirt_with_grass"
        elif pos.y >= ground_y - 2:
            return "default:dirt"
        return "default:stone"
    elif mapgen_v7_is_mountain(v7, pos):
        return "default:stone"
    elif pos.y <= v7.params.water_level:
        return "default:water_source"
    return "air"
