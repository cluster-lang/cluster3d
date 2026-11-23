// Luanti / Minetest Mapgen v5 (3D Noise Density) in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenV5:
    params: mg::MapgenParams

fn mapgen_v5_new(params: mg::MapgenParams) -> MapgenV5:
    return MapgenV5(params: params)

fn mapgen_v5_get_density(v5: MapgenV5, pos: vec::V3s16) -> float:
    // Base gradient: positive below ground, negative above
    grad := float(10 - pos.y)
    // Coarse 3D pseudo-noise modulation
    noise := float((pos.x * 73856093 ^ pos.y * 19349663 ^ pos.z * 83492791) % 100) / 10.0
    return grad + noise

fn mapgen_v5_sample_node(v5: MapgenV5, pos: vec::V3s16) -> string:
    d := mapgen_v5_get_density(v5, pos)
    if d > 0.0:
        if d < 1.5:
            return "default:dirt_with_grass"
        elif d < 4.0:
            return "default:dirt"
        return "default:stone"
    elif pos.y <= v5.params.water_level:
        return "default:water_source"
    return "air"
