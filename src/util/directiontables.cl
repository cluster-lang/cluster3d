// Luanti / Minetest Direction Tables in Pure Cluster Language (.cl)
// 6D, 26D, 27D neighbor directions, wallmounted, facedir, and fourdir lookup vectors

import "math/vector3" as vec

// 6D Format Constants
const D6D_ZP := 0
const D6D_YP := 1
const D6D_XP := 2
const D6D_ZN := 3
const D6D_YN := 4
const D6D_XN := 5

const D6D_BACK   := 0
const D6D_TOP    := 1
const D6D_RIGHT  := 2
const D6D_FRONT  := 3
const D6D_BOTTOM := 4
const D6D_LEFT   := 5

// Wallmounted Direction Constants
const DWM_YP := 0
const DWM_YN := 1
const DWM_XP := 2
const DWM_XN := 3
const DWM_ZP := 4
const DWM_ZN := 5
const DWM_S1 := 6
const DWM_S2 := 7
const DWM_COUNT := 8

// 6 Primary Neighbor Directions (+Z, +Y, +X, -Z, -Y, -X)
fn get_6dirs() -> vector[vec::V3s16]:
    res: vector[vec::V3s16] := []
    res.push(vec::v3s16_new(0, 0, 1))   // back
    res.push(vec::v3s16_new(0, 1, 0))   // top
    res.push(vec::v3s16_new(1, 0, 0))   // right
    res.push(vec::v3s16_new(0, 0, -1))  // front
    res.push(vec::v3s16_new(0, -1, 0))  // bottom
    res.push(vec::v3s16_new(-1, 0, 0))  // left
    return res

// 7 Directions (6 Primary + Self (0, 0, 0))
fn get_7dirs() -> vector[vec::V3s16]:
    res := get_6dirs()
    res.push(vec::v3s16_new(0, 0, 0))   // self
    return res

// 26 Surrounding Voxel Directions (Faces, Edges, Corners)
fn get_26dirs() -> vector[vec::V3s16]:
    res := get_6dirs()
    // 12 Edges
    res.push(vec::v3s16_new(-1, 1, 0))  // top left
    res.push(vec::v3s16_new(1, 1, 0))   // top right
    res.push(vec::v3s16_new(0, 1, 1))   // top back
    res.push(vec::v3s16_new(0, 1, -1))  // top front
    res.push(vec::v3s16_new(-1, 0, 1))  // back left
    res.push(vec::v3s16_new(1, 0, 1))   // back right
    res.push(vec::v3s16_new(-1, 0, -1)) // front left
    res.push(vec::v3s16_new(1, 0, -1))  // front right
    res.push(vec::v3s16_new(-1, -1, 0)) // bottom left
    res.push(vec::v3s16_new(1, -1, 0))  // bottom right
    res.push(vec::v3s16_new(0, -1, 1))  // bottom back
    res.push(vec::v3s16_new(0, -1, -1)) // bottom front
    // 8 Corners
    res.push(vec::v3s16_new(-1, 1, 1))   // top back-left
    res.push(vec::v3s16_new(1, 1, 1))    // top back-right
    res.push(vec::v3s16_new(-1, 1, -1))  // top front-left
    res.push(vec::v3s16_new(1, 1, -1))   // top front-right
    res.push(vec::v3s16_new(-1, -1, 1))  // bottom back-left
    res.push(vec::v3s16_new(1, -1, 1))   // bottom back-right
    res.push(vec::v3s16_new(-1, -1, -1)) // bottom front-left
    res.push(vec::v3s16_new(1, -1, -1))  // bottom front-right
    return res

// 27 Directions (26 Surrounding + Self)
fn get_27dirs() -> vector[vec::V3s16]:
    res := get_26dirs()
    res.push(vec::v3s16_new(0, 0, 0))
    return res

// Wallmounted Directions (8 states)
fn get_wallmounted_dirs() -> vector[vec::V3s16]:
    res: vector[vec::V3s16] := []
    res.push(vec::v3s16_new(0, 1, 0))
    res.push(vec::v3s16_new(0, -1, 0))
    res.push(vec::v3s16_new(1, 0, 0))
    res.push(vec::v3s16_new(-1, 0, 0))
    res.push(vec::v3s16_new(0, 0, 1))
    res.push(vec::v3s16_new(0, 0, -1))
    res.push(vec::v3s16_new(0, 0, 0))
    res.push(vec::v3s16_new(0, 0, 0))
    return res

// Wallmounted to Facedir Mapping
fn get_wallmounted_to_facedir() -> vector[int]:
    res: vector[int] := [20, 0, 17, 15, 8, 6, 21, 1]
    return res

// 4 Planar Horizontal Directions
fn get_fourdir_dirs() -> vector[vec::V3s16]:
    res: vector[vec::V3s16] := []
    res.push(vec::v3s16_new(0, 0, 1))
    res.push(vec::v3s16_new(1, 0, 0))
    res.push(vec::v3s16_new(0, 0, -1))
    res.push(vec::v3s16_new(-1, 0, 0))
    return res
