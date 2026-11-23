// Luanti / Minetest Mapgen v6 Classic Generator in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenV6:
    params: mg::MapgenParams

fn mapgen_v6_new(params: mg::MapgenParams) -> MapgenV6:
    return MapgenV6(params: params)

fn mapgen_v6_get_ground_height(v6: MapgenV6, x: int, z: int) -> int:
    // Classic 2D combined noise surface
    h1 := (x * 12345 + z * 67890 + v6.params.seed) % 15
    return 8 + h1

fn mapgen_v6_sample_node(v6: MapgenV6, pos: vec::V3s16) -> string:
    surface_y := mapgen_v6_get_ground_height(v6, pos.x, pos.z)
    if pos.y <= surface_y:
        if pos.y == surface_y:
            return "default:dirt_with_grass"
        elif pos.y >= surface_y - 3:
            return "default:dirt"
        return "default:stone"
    elif pos.y <= v6.params.water_level:
        return "default:water_source"
    return "air"
