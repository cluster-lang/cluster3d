// Luanti / Minetest Biome Management in Pure Cluster Language (.cl)

struct BiomeSpec:
    id: int
    name: string
    node_top: string
    depth_top: int
    node_filler: string
    depth_filler: int
    node_riverbed: string
    node_dust: string
    heat_point: float
    humidity_point: float
    min_pos_y: int
    max_pos_y: int

fn biome_spec_new(id: int, name: string, top: string, filler: string, heat: float, humidity: float) -> BiomeSpec:
    return BiomeSpec(
        id: id,
        name: name,
        node_top: top,
        depth_top: 1,
        node_filler: filler,
        depth_filler: 3,
        node_riverbed: "default:sand",
        node_dust: "",
        heat_point: heat,
        humidity_point: humidity,
        min_pos_y: -31000,
        max_pos_y: 31000
    )

fn biome_calculate_distance(b: BiomeSpec, heat: float, humidity: float) -> float:
    d_h := b.heat_point - heat
    d_m := b.humidity_point - humidity
    return d_h * d_h + d_m * d_m

struct BiomeManager:
    biomes: vector[BiomeSpec]

fn biome_manager_new() -> BiomeManager:
    b: vector[BiomeSpec] := []
    return BiomeManager(biomes: b)

fn biome_manager_add(mgr: mut BiomeManager, b: BiomeSpec):
    mgr.biomes.push(b)

fn biome_manager_find_biome(mgr: BiomeManager, heat: float, humidity: float, y: int) -> BiomeSpec:
    if mgr.biomes.len() == 0:
        return biome_spec_new(0, "default", "default:dirt_with_grass", "default:dirt", 50.0, 50.0)

    best_idx := 0
    best_dist := 999999.0
    i := 0
    while i < mgr.biomes.len():
        b := mgr.biomes[i]
        if y >= b.min_pos_y and y <= b.max_pos_y:
            dist := biome_calculate_distance(b, heat, humidity)
            if dist < best_dist:
                best_dist = dist
                best_idx = i
        i = i + 1
    return mgr.biomes[best_idx]
