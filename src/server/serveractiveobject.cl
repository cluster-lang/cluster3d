// Luanti / Minetest Server Active Object Base Model in Pure Cluster Language (.cl)

import "math/vector3" as vec

const ACTIVEOBJECT_TYPE_GENERIC    := 1
const ACTIVEOBJECT_TYPE_PLAYER     := 2
const ACTIVEOBJECT_TYPE_LUAENTITY  := 3

struct ServerActiveObject:
    id: int
    obj_type: int
    pos: vec::V3s16
    yaw: float
    pitch: float
    hp: int
    is_active: bool
    marked_for_removal: bool

fn sao_new(id: int, obj_type: int, pos: vec::V3s16) -> ServerActiveObject:
    return ServerActiveObject(
        id: id,
        obj_type: obj_type,
        pos: pos,
        yaw: 0.0,
        pitch: 0.0,
        hp: 20,
        is_active: true,
        marked_for_removal: false
    )

fn sao_set_pos(obj: mut ServerActiveObject, pos: vec::V3s16):
    obj.pos = pos

fn sao_set_hp(obj: mut ServerActiveObject, hp: int):
    obj.hp = hp

fn sao_mark_for_removal(obj: mut ServerActiveObject):
    obj.marked_for_removal = true
    obj.is_active = false
