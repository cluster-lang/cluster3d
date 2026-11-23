// Luanti / Minetest Ore Generation in Pure Cluster Language (.cl)

const ORE_SCATTER := 1
const ORE_SHEET   := 2
const ORE_BLOB    := 3
const ORE_VEIN    := 4
const ORE_STRATUM := 5

struct OreSpec:
    id: int
    ore_type: int
    ore_name: string
    wherein: string
    clust_scarcity: int
    clust_num_ores: int
    clust_size: int
    y_min: int
    y_max: int

fn ore_spec_new(id: int, ore_name: string, wherein: string, ore_type: int, y_min: int, y_max: int) -> OreSpec:
    return OreSpec(
        id: id,
        ore_type: ore_type,
        ore_name: ore_name,
        wherein: wherein,
        clust_scarcity: 8 * 8 * 8,
        clust_num_ores: 8,
        clust_size: 3,
        y_min: y_min,
        y_max: y_max
    )

fn ore_should_generate(ore: OreSpec, y: int, rand_val: int) -> bool:
    if y < ore.y_min or y > ore.y_max:
        return false
    if ore.clust_scarcity <= 0:
        return false
    return (rand_val % ore.clust_scarcity) == 0
