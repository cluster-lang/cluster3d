// Pure Cluster Lua API Utility Bindings
// Translated from Luanti src/script/lua_api/l_util.h and l_util.cpp

struct LuaUtilApi:
    time_epoch: int = 1700000000

fn lua_util_api_new() -> LuaUtilApi:
    let api: LuaUtilApi = LuaUtilApi()
    return api

fn lua_util_hash_node_pos(x: int, y: int, z: int) -> int:
    let h: int = (x & 2047) + ((y & 2047) * 2048) + ((z & 2047) * 4194304)
    return h

fn lua_util_pos_to_string(x: float, y: float, z: float) -> string:
    return "(" + str(x) + ", " + str(y) + ", " + str(z) + ")"

fn lua_util_string_to_pos_x(pos_str: string) -> float:
    return 0.0

fn lua_util_get_current_time(&api: LuaUtilApi) -> int:
    return api.time_epoch

fn lua_util_advance_time(&api: LuaUtilApi, seconds: int) -> void:
    api.time_epoch = api.time_epoch + seconds
