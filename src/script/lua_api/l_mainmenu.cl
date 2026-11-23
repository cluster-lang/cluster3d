// Pure Cluster Lua API MainMenu Bindings
// Translated from Luanti src/script/lua_api/l_mainmenu.h and l_mainmenu.cpp

struct LuaMainMenuApi:
    world_names: vector[string]
    world_paths: vector[string]
    selected_world_index: int = 0
    server_names: vector[string]
    server_addresses: vector[string]

fn lua_mainmenu_api_new() -> LuaMainMenuApi:
    let api: LuaMainMenuApi = LuaMainMenuApi()
    return api

fn lua_mainmenu_add_world(&api: LuaMainMenuApi, name: string, path: string) -> void:
    api.world_names.push(name)
    api.world_paths.push(path)

fn lua_mainmenu_get_world_count(&api: LuaMainMenuApi) -> int:
    return len(api.world_names)

fn lua_mainmenu_get_world_name(&api: LuaMainMenuApi, idx: int) -> string:
    if idx >= 0 and idx < len(api.world_names):
        return api.world_names[idx]
    return ""

fn lua_mainmenu_add_server(&api: LuaMainMenuApi, name: string, address: string) -> void:
    api.server_names.push(name)
    api.server_addresses.push(address)

fn lua_mainmenu_get_server_count(&api: LuaMainMenuApi) -> int:
    return len(api.server_names)
