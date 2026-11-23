// Pure Cluster Active Object Base
// Translated from Luanti src/activeobject.h and activeobject.cpp

const ACTIVEOBJECT_TYPE_TEST: int = 1
const ACTIVEOBJECT_TYPE_ITEM: int = 2
const ACTIVEOBJECT_TYPE_GENERIC: int = 7

struct ActiveObject:
    id: int = 0
    type_id: int = 0
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    yaw: float = 0.0
    pitch: float = 0.0
    hp: int = 20
    is_gone: bool = false

fn active_object_new(id: int, type_id: int) -> ActiveObject:
    let mut obj: ActiveObject = ActiveObject()
    obj.id = id
    obj.type_id = type_id
    return obj

fn active_object_set_pos(&obj: ActiveObject, x: float, y: float, z: float) -> void:
    obj.pos_x = x
    obj.pos_y = y
    obj.pos_z = z

fn active_object_get_id(obj: ActiveObject) -> int:
    return obj.id

fn active_object_get_hp(obj: ActiveObject) -> int:
    return obj.hp

fn active_object_set_hp(&obj: ActiveObject, hp: int) -> void:
    obj.hp = hp
    if obj.hp <= 0:
        obj.is_gone = true
