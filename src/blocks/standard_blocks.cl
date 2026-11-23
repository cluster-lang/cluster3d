// Cluster3D: Standard Block Library & Registration
// 100% Pure Cluster Language - Native Block Catalog
// Replaces all legacy third-party game definitions

import "blocks/block_def" as bd

struct StandardBlockCatalog:
    count: int = 0

fn register_all_standard_blocks() -> int:
    // Core Natural Blocks
    let mut b_air: bd.BlockDef = bd.block_def_new(0, "Air", "environment")
    b_air.is_solid = false

    let mut b_grass: bd.BlockDef = bd.block_def_new(1, "Grass", "natural")
    bd.block_set_colors(b_grass, 0.35, 0.75, 0.28, 0.48, 0.36, 0.24, 0.48, 0.36, 0.24)
    bd.block_set_pbr(b_grass, 0.85, 0.0, 0)

    let mut b_dirt: bd.BlockDef = bd.block_def_new(2, "Dirt", "natural")
    bd.block_set_colors(b_dirt, 0.48, 0.36, 0.24, 0.48, 0.36, 0.24, 0.48, 0.36, 0.24)
    bd.block_set_pbr(b_dirt, 0.90, 0.0, 0)

    let mut b_stone: bd.BlockDef = bd.block_def_new(3, "Stone", "natural")
    bd.block_set_colors(b_stone, 0.55, 0.58, 0.62, 0.50, 0.53, 0.57, 0.45, 0.48, 0.52)
    bd.block_set_pbr(b_stone, 0.70, 0.05, 0)

    let mut b_bedrock: bd.BlockDef = bd.block_def_new(4, "Bedrock", "natural")
    bd.block_set_colors(b_bedrock, 0.15, 0.15, 0.18, 0.12, 0.12, 0.15, 0.10, 0.10, 0.12)
    bd.block_set_pbr(b_bedrock, 0.95, 0.1, 0)

    let mut b_sand: bd.BlockDef = bd.block_def_new(5, "Sand", "natural")
    bd.block_set_colors(b_sand, 0.88, 0.82, 0.60, 0.85, 0.78, 0.55, 0.82, 0.75, 0.50)
    bd.block_set_pbr(b_sand, 0.90, 0.0, 0)

    let mut b_wood: bd.BlockDef = bd.block_def_new(6, "Wood_Planks", "building")
    bd.block_set_colors(b_wood, 0.65, 0.48, 0.30, 0.62, 0.45, 0.28, 0.58, 0.42, 0.25)
    bd.block_set_pbr(b_wood, 0.60, 0.0, 0)

    let mut b_glass: bd.BlockDef = bd.block_def_new(7, "Glass", "architectural")
    bd.block_set_colors(b_glass, 0.75, 0.88, 0.95, 0.70, 0.85, 0.92, 0.65, 0.80, 0.90)
    b_glass.is_transparent = true
    bd.block_set_pbr(b_glass, 0.10, 0.2, 0)

    let mut b_brick: bd.BlockDef = bd.block_def_new(8, "Red_Brick", "architectural")
    bd.block_set_colors(b_brick, 0.75, 0.32, 0.25, 0.70, 0.28, 0.22, 0.65, 0.25, 0.20)
    bd.block_set_pbr(b_brick, 0.80, 0.0, 0)

    let mut b_leaves: bd.BlockDef = bd.block_def_new(9, "Leaves", "vegetation")
    bd.block_set_colors(b_leaves, 0.22, 0.58, 0.20, 0.20, 0.54, 0.18, 0.18, 0.50, 0.16)
    b_leaves.is_transparent = true
    bd.block_set_pbr(b_leaves, 0.85, 0.0, 0)

    let mut b_road: bd.BlockDef = bd.block_def_new(10, "Road_Asphalt", "infrastructure")
    bd.block_set_colors(b_road, 0.20, 0.22, 0.25, 0.18, 0.20, 0.22, 0.15, 0.17, 0.19)
    bd.block_set_pbr(b_road, 0.75, 0.0, 0)

    let mut b_concrete: bd.BlockDef = bd.block_def_new(11, "Concrete", "architectural")
    bd.block_set_colors(b_concrete, 0.78, 0.80, 0.82, 0.74, 0.76, 0.78, 0.70, 0.72, 0.74)
    bd.block_set_pbr(b_concrete, 0.65, 0.0, 0)

    let mut b_water: bd.BlockDef = bd.block_def_new(12, "Water", "fluid")
    bd.block_set_colors(b_water, 0.18, 0.45, 0.85, 0.15, 0.40, 0.80, 0.12, 0.35, 0.75)
    b_water.is_solid = false
    b_water.is_transparent = true
    bd.block_set_pbr(b_water, 0.05, 0.1, 0)

    let mut b_light: bd.BlockDef = bd.block_def_new(13, "Street_Lamp", "light")
    bd.block_set_colors(b_light, 0.98, 0.95, 0.65, 0.95, 0.90, 0.60, 0.90, 0.85, 0.55)
    bd.block_set_pbr(b_light, 0.20, 0.0, 15)

    return 14

fn get_standard_block_name(id: int) -> string:
    if id == 0: return "Air"
    if id == 1: return "Grass"
    if id == 2: return "Dirt"
    if id == 3: return "Stone"
    if id == 4: return "Bedrock"
    if id == 5: return "Sand"
    if id == 6: return "Wood_Planks"
    if id == 7: return "Glass"
    if id == 8: return "Red_Brick"
    if id == 9: return "Leaves"
    if id == 10: return "Road_Asphalt"
    if id == 11: return "Concrete"
    if id == 12: return "Water"
    if id == 13: return "Street_Lamp"
    return "Custom_Block"
