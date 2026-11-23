// Luanti / Minetest Lua Scripted Entity SAO in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "server/serveractiveobject" as sao
import "server/unit_sao" as unit

struct LuaEntitySAO:
    unit_obj: unit::UnitSAO
    init_name: string
    static_data: string
    velocity_x: float
    velocity_y: float
    velocity_z: float

fn luaentity_sao_new(id: int, entity_name: string, pos: vec::V3s16, staticdata: string) -> LuaEntitySAO:
    u := unit::unit_sao_new(id, pos)
    u.base_obj.obj_type = sao::ACTIVEOBJECT_TYPE_LUAENTITY
    return LuaEntitySAO(
        unit_obj: u,
        init_name: entity_name,
        static_data: staticdata,
        velocity_x: 0.0,
        velocity_y: 0.0,
        velocity_z: 0.0
    )

fn luaentity_set_velocity(ent: mut LuaEntitySAO, vx: float, vy: float, vz: float):
    ent.velocity_x = vx
    ent.velocity_y = vy
    ent.velocity_z = vz
