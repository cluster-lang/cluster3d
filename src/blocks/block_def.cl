// Cluster3D: Modular Block Definition Architecture & Dynamic Registry
// Pure Cluster Language module for unlimited custom blocks and AI generation

struct BlockDef:
    id: int = 0
    name: string = "Air"
    category: string = "environment"
    color_top_r: float = 0.5
    color_top_g: float = 0.5
    color_top_b: float = 0.5
    color_side_r: float = 0.45
    color_side_g: float = 0.45
    color_side_b: float = 0.45
    color_bot_r: float = 0.4
    color_bot_g: float = 0.4
    color_bot_b: float = 0.4
    is_solid: bool = true
    is_transparent: bool = false
    light_level: int = 0
    roughness: float = 0.5
    metallic: float = 0.0

fn block_def_new(id: int, name: string, category: string) -> BlockDef:
    let mut b: BlockDef = BlockDef()
    b.id = id
    b.name = name
    b.category = category
    return b

fn block_set_colors(mut &b: BlockDef, tr: float, tg: float, tb: float, sr: float, sg: float, sb: float, br: float, bg: float, bb: float) -> void:
    b.color_top_r = tr; b.color_top_g = tg; b.color_top_b = tb
    b.color_side_r = sr; b.color_side_g = sg; b.color_side_b = sb
    b.color_bot_r = br; b.color_bot_g = bg; b.color_bot_b = bb

fn block_set_pbr(mut &b: BlockDef, rough: float, metal: float, light: int) -> void:
    b.roughness = rough
    b.metallic = metal
    b.light_level = light

fn block_is_emissive(b: BlockDef) -> bool:
    return b.light_level > 0
