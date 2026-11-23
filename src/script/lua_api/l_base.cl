// Pure Cluster Lua API Base
// Translated from Luanti src/script/lua_api/l_base.h and l_base.cpp

struct LuaApiBase:
    engine_name: string = "Minecraft-Cluster"
    version_major: int = 5
    version_minor: int = 10
    version_patch: int = 0
    registered_mods: vector[string]
    mod_load_order: vector[string]

fn lua_api_base_new() -> LuaApiBase:
    let base: LuaApiBase = LuaApiBase()
    return base

fn lua_api_base_register_mod(&base: LuaApiBase, mod_name: string) -> bool:
    let n: int = len(base.registered_mods)
    let mut i: int = 0
    while i < n:
        if base.registered_mods[i] == mod_name:
            return false
        i = i + 1
    base.registered_mods.push(mod_name)
    base.mod_load_order.push(mod_name)
    return true

fn lua_api_base_is_mod_registered(&base: LuaApiBase, mod_name: string) -> bool:
    let n: int = len(base.registered_mods)
    let mut i: int = 0
    while i < n:
        if base.registered_mods[i] == mod_name:
            return true
        i = i + 1
    return false

fn lua_api_base_get_mod_count(&base: LuaApiBase) -> int:
    return len(base.registered_mods)
