// Luanti / Minetest Valleys Mapgen in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenValleys:
    params: mg::MapgenParams
    river_depth: int

fn mapgen_valleys_new(params: mg::MapgenParams) -> MapgenValleys:
    return MapgenValleys(params: params, river_depth: 5)

fn mapgen_valleys_get_river_distance(v: MapgenValleys, x: int, z: int) -> int:
    // River channel centered at x % 64 == 0
    dx := (x % 64) - 32
    return dx if dx >= 0 else -dx

fn mapgen_valleys_get_surface(v: MapgenValleys, x: int, z: int) -> int:
    dist := mapgen_valleys_get_river_distance(v, x, z)
    if dist < 4:
        return v.params.water_level - v.river_depth
    return 12 + dist / 2
