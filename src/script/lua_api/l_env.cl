// Pure Cluster Lua API Environment Bindings
// Translated from Luanti src/script/lua_api/l_env.h and l_env.cpp

struct LuaNode:
    name: string = "air"
    param1: int = 0
    param2: int = 0

struct LuaEnvApi:
    time_of_day: float = 0.5
    day_count: int = 1
    node_cache_names: vector[string]
    node_cache_values: vector[string]

fn lua_env_api_new() -> LuaEnvApi:
    let api: LuaEnvApi = LuaEnvApi()
    return api

fn lua_env_get_time_of_day(&api: LuaEnvApi) -> float:
    return api.time_of_day

fn lua_env_set_time_of_day(&api: LuaEnvApi, time: float) -> void:
    api.time_of_day = time

fn lua_env_get_day_count(&api: LuaEnvApi) -> int:
    return api.day_count

fn lua_env_set_node(&api: LuaEnvApi, pos_str: string, node_name: string) -> void:
    api.node_cache_names.push(pos_str)
    api.node_cache_values.push(node_name)

fn lua_env_get_node(&api: LuaEnvApi, pos_str: string) -> string:
    let n: int = len(api.node_cache_names)
    let mut i: int = n - 1
    while i >= 0:
        if api.node_cache_names[i] == pos_str:
            return api.node_cache_values[i]
        i = i - 1
    return "air"

fn lua_env_remove_node(&api: LuaEnvApi, pos_str: string) -> bool:
    lua_env_set_node(api, pos_str, "air")
    return true
