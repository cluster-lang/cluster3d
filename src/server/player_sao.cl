// Luanti / Minetest Player Server Active Object in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "server/serveractiveobject" as sao
import "server/unit_sao" as unit

struct PlayerSAO:
    unit_obj: unit::UnitSAO
    peer_id: int
    name: string
    breath: int
    wield_index: int
    speed_factor: float
    jump_factor: float
    gravity_factor: float

fn player_sao_new(id: int, peer_id: int, name: string, pos: vec::V3s16) -> PlayerSAO:
    u := unit::unit_sao_new(id, pos)
    u.base_obj.obj_type = sao::ACTIVEOBJECT_TYPE_PLAYER
    return PlayerSAO(
        unit_obj: u,
        peer_id: peer_id,
        name: name,
        breath: 10,
        wield_index: 0,
        speed_factor: 1.0,
        jump_factor: 1.0,
        gravity_factor: 1.0
    )

fn player_sao_set_breath(p: mut PlayerSAO, breath: int):
    p.breath = breath

fn player_sao_set_wield_index(p: mut PlayerSAO, idx: int):
    p.wield_index = idx
