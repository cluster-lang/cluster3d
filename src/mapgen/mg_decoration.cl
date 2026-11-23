// Luanti / Minetest Ground Decoration Engine in Pure Cluster Language (.cl)

const DECO_SIMPLE    := 1
const DECO_SCHEMATIC := 2
const DECO_LSYSTEM   := 3

struct DecorationSpec:
    id: int
    deco_type: int
    place_on: string
    fill_ratio: float
    y_min: int
    y_max: int
    decoration_node: string
    height: int

fn deco_spec_new(id: int, deco_node: string, place_on: string, fill_ratio: float) -> DecorationSpec:
    return DecorationSpec(
        id: id,
        deco_type: DECO_SIMPLE,
        place_on: place_on,
        fill_ratio: fill_ratio,
        y_min: 1,
        y_max: 31000,
        decoration_node: deco_node,
        height: 1
    )

fn deco_should_place(deco: DecorationSpec, y: int, noise_val: float) -> bool:
    if y < deco.y_min or y > deco.y_max:
        return false
    return noise_val <= deco.fill_ratio
