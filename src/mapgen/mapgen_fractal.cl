// Luanti / Minetest 3D Fractal Mapgen in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenFractal:
    params: mg::MapgenParams
    max_iterations: int
    scale: float

fn mapgen_fractal_new(params: mg::MapgenParams) -> MapgenFractal:
    return MapgenFractal(params: params, max_iterations: 8, scale: 0.05)

fn mapgen_fractal_sample(f: MapgenFractal, pos: vec::V3s16) -> bool:
    // 3D Quaternion Mandelbrot / Julia estimation
    cx := float(pos.x) * f.scale
    cy := float(pos.y) * f.scale
    cz := float(pos.z) * f.scale

    x := cx
    y := cy
    z := cz
    iter := 0
    while iter < f.max_iterations:
        r2 := x * x + y * y + z * z
        if r2 > 4.0:
            return false
        // Fold step
        x = x * x - y * y - z * z + cx
        y = 2.0 * x * y + cy
        z = 2.0 * x * z + cz
        iter = iter + 1
    return true
