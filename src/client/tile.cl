// Pure Cluster Tile and Material Definitions
// Translated from Luanti src/client/tile.h

const TILE_MATERIAL_BASIC: int = 0
const TILE_MATERIAL_ALPHA: int = 1
const TILE_MATERIAL_LIQUID_TRANSPARENT: int = 2
const TILE_MATERIAL_LIQUID_OPAQUE: int = 3
const TILE_MATERIAL_WAVING_LEAVES: int = 4
const TILE_MATERIAL_WAVING_PLANTS: int = 5
const TILE_MATERIAL_OPAQUE: int = 6
const TILE_MATERIAL_WAVING_LIQUID_BASIC: int = 7
const TILE_MATERIAL_WAVING_LIQUID_TRANSPARENT: int = 8
const TILE_MATERIAL_WAVING_LIQUID_OPAQUE: int = 9
const TILE_MATERIAL_PLAIN: int = 10
const TILE_MATERIAL_PLAIN_ALPHA: int = 11

const MATERIAL_FLAG_BACKFACE_CULLING: int = 1
const MATERIAL_FLAG_CRACK: int = 2
const MATERIAL_FLAG_ANIMATION: int = 8
const MATERIAL_FLAG_TILEABLE_HORIZONTAL: int = 32

struct TileLayer:
    texture_name: string = ""
    texture_layer_idx: int = 0
    material_type: int = 0
    material_flags: int = 1
    color_r: int = 255
    color_g: int = 255
    color_b: int = 255
    color_a: int = 255
    animation_frame_length_ms: int = 0
    animation_frame_count: int = 1

struct TileSpec:
    layers: vector[TileLayer]

fn tile_layer_new(tex: string, mat: int) -> TileLayer:
    let tl: TileLayer = TileLayer()
    tl.texture_name = tex
    tl.material_type = mat
    return tl

fn tile_spec_new(tex: string) -> TileSpec:
    let spec: TileSpec = TileSpec()
    let tl: TileLayer = tile_layer_new(tex, TILE_MATERIAL_OPAQUE)
    spec.layers.push(tl)
    return spec

fn tile_spec_add_layer(&spec: TileSpec, layer: TileLayer) -> void:
    spec.layers.push(layer)
