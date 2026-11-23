// Luanti / Minetest Carpathian Mapgen in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenCarpathian:
    params: mg::MapgenParams
    ridge_scale: float

fn mapgen_carpathian_new(params: mg::MapgenParams) -> MapgenCarpathian:
    return MapgenCarpathian(params: params, ridge_scale: 1.5)

fn mapgen_carpathian_get_height(c: MapgenCarpathian, x: int, z: int) -> int:
    // Carpathian multi-octave stepped ridges
    ridge := ((x * 43 + z * 89) % 25)
    step := (ridge * ridge) / 30
    return 8 + step
