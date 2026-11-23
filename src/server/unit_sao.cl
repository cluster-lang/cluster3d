// Luanti / Minetest Unit SAO Model in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "server/serveractiveobject" as sao

struct UnitSAO:
    base_obj: sao::ServerActiveObject
    armor_fleshy: int
    animation_range_start: int
    animation_range_end: int
    animation_speed: float

fn unit_sao_new(id: int, pos: vec::V3s16) -> UnitSAO:
    base := sao::sao_new(id, sao::ACTIVEOBJECT_TYPE_GENERIC, pos)
    return UnitSAO(
        base_obj: base,
        armor_fleshy: 100,
        animation_range_start: 0,
        animation_range_end: 1,
        animation_speed: 15.0
    )

fn unit_sao_set_animation(unit: mut UnitSAO, start_f: int, end_f: int, speed: float):
    unit.animation_range_start = start_f
    unit.animation_range_end = end_f
    unit.animation_speed = speed
