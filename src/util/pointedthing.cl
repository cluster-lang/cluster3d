// Luanti / Minetest PointedThing Target Selection in Pure Cluster Language (.cl)

import "math/vector3" as vec

const POINTEDTHING_NOTHING := 0
const POINTEDTHING_NODE := 1
const POINTEDTHING_OBJECT := 2

const POINTABLE_NOT := 0
const POINTABLE_BLOCKING := 1
const POINTABLE_POINTABLE := 2

struct PointedThing:
    target_type: int
    pointability: int
    node_undersurface: vec::V3s16
    node_abovesurface: vec::V3s16
    node_real_undersurface: vec::V3s16
    object_id: int
    box_id: int
    intersection_point: vec::V3f32
    intersection_normal: vec::V3s16

fn pointedthing_nothing() -> PointedThing:
    zero16 := vec::v3s16_new(0, 0, 0)
    zero32 := vec::v3f32_new(0.0, 0.0, 0.0)
    return PointedThing(
        target_type: POINTEDTHING_NOTHING,
        pointability: POINTABLE_NOT,
        node_undersurface: zero16,
        node_abovesurface: zero16,
        node_real_undersurface: zero16,
        object_id: 0,
        box_id: 0,
        intersection_point: zero32,
        intersection_normal: zero16
    )

fn pointedthing_node(under: vec::V3s16, above: vec::V3s16, normal: vec::V3s16) -> PointedThing:
    zero32 := vec::v3f32_new(under.x * 1.0, under.y * 1.0, under.z * 1.0)
    return PointedThing(
        target_type: POINTEDTHING_NODE,
        pointability: POINTABLE_POINTABLE,
        node_undersurface: under,
        node_abovesurface: above,
        node_real_undersurface: under,
        object_id: 0,
        box_id: 0,
        intersection_point: zero32,
        intersection_normal: normal
    )

fn pointedthing_object(obj_id: int, hit_pos: vec::V3f32) -> PointedThing:
    zero16 := vec::v3s16_new(0, 0, 0)
    return PointedThing(
        target_type: POINTEDTHING_OBJECT,
        pointability: POINTABLE_POINTABLE,
        node_undersurface: zero16,
        node_abovesurface: zero16,
        node_real_undersurface: zero16,
        object_id: obj_id,
        box_id: 0,
        intersection_point: hit_pos,
        intersection_normal: zero16
    )
