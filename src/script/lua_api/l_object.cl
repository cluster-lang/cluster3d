// Pure Cluster Lua API Object Reference Bindings
// Translated from Luanti src/script/lua_api/l_object.h and l_object.cpp

struct LuaObjectRef:
    id: int = 0
    is_player: bool = false
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    vel_x: float = 0.0
    vel_y: float = 0.0
    vel_z: float = 0.0
    hp: int = 20
    name: string = ""

fn lua_object_ref_new(id: int, is_player: bool, name: string) -> LuaObjectRef:
    let mut obj: LuaObjectRef = LuaObjectRef()
    obj.id = id
    obj.is_player = is_player
    obj.name = name
    return obj

fn lua_object_get_pos_x(&obj: LuaObjectRef) -> float:
    return obj.pos_x

fn lua_object_get_pos_y(&obj: LuaObjectRef) -> float:
    return obj.pos_y

fn lua_object_get_pos_z(&obj: LuaObjectRef) -> float:
    return obj.pos_z

fn lua_object_set_pos(&obj: LuaObjectRef, x: float, y: float, z: float) -> void:
    obj.pos_x = x
    obj.pos_y = y
    obj.pos_z = z

fn lua_object_set_velocity(&obj: LuaObjectRef, vx: float, vy: float, vz: float) -> void:
    obj.vel_x = vx
    obj.vel_y = vy
    obj.vel_z = vz

fn lua_object_get_hp(&obj: LuaObjectRef) -> int:
    return obj.hp

fn lua_object_set_hp(&obj: LuaObjectRef, hp: int) -> void:
    obj.hp = hp

fn lua_object_punch(&obj: LuaObjectRef, damage: int) -> int:
    obj.hp = obj.hp - damage
    if obj.hp < 0:
        obj.hp = 0
    return obj.hp
