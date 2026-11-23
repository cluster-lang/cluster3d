// Pure Cluster Lua API LocalPlayer CSM Bindings
// Translated from Luanti src/script/lua_api/l_localplayer.h and l_localplayer.cpp

struct LuaLocalPlayer:
    name: string = "singleplayer"
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    yaw: float = 0.0
    pitch: float = 0.0
    hp: int = 20
    is_sneaking: bool = false
    is_jumping: bool = false

fn lua_local_player_new(name: string) -> LuaLocalPlayer:
    let mut lp: LuaLocalPlayer = LuaLocalPlayer()
    lp.name = name
    return lp

fn lua_local_player_get_pos_x(&lp: LuaLocalPlayer) -> float:
    return lp.pos_x

fn lua_local_player_get_pos_y(&lp: LuaLocalPlayer) -> float:
    return lp.pos_y

fn lua_local_player_get_pos_z(&lp: LuaLocalPlayer) -> float:
    return lp.pos_z

fn lua_local_player_set_pos(&lp: LuaLocalPlayer, x: float, y: float, z: float) -> void:
    lp.pos_x = x
    lp.pos_y = y
    lp.pos_z = z

fn lua_local_player_get_hp(&lp: LuaLocalPlayer) -> int:
    return lp.hp

fn lua_local_player_is_sneaking(&lp: LuaLocalPlayer) -> bool:
    return lp.is_sneaking

fn lua_local_player_set_control(&lp: LuaLocalPlayer, sneaking: bool, jumping: bool) -> void:
    lp.is_sneaking = sneaking
    lp.is_jumping = jumping
