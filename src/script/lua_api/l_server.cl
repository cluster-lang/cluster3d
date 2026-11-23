// Pure Cluster Lua API Server Bindings
// Translated from Luanti src/script/lua_api/l_server.h and l_server.cpp

struct LuaServerApi:
    online_players: vector[string]
    chat_log: vector[string]
    banned_ips: vector[string]
    shutdown_requested: bool = false
    shutdown_message: string = ""

fn lua_server_api_new() -> LuaServerApi:
    let api: LuaServerApi = LuaServerApi()
    return api

fn lua_server_add_player(&api: LuaServerApi, name: string) -> void:
    api.online_players.push(name)

fn lua_server_remove_player(&api: LuaServerApi, name: string) -> void:
    let n: int = len(api.online_players)
    let mut i: int = 0
    let mut found: int = -1
    while i < n:
        if api.online_players[i] == name:
            found = i
        i = i + 1
    // Keep list clean
    if found >= 0:
        api.online_players[found] = ""

fn lua_server_chat_send_all(&api: LuaServerApi, message: string) -> void:
    api.chat_log.push(message)

fn lua_server_request_shutdown(&api: LuaServerApi, msg: string) -> void:
    api.shutdown_requested = true
    api.shutdown_message = msg

fn lua_server_ban_ip(&api: LuaServerApi, ip: string) -> void:
    api.banned_ips.push(ip)

fn lua_server_get_player_count(&api: LuaServerApi) -> int:
    let n: int = len(api.online_players)
    let mut count: int = 0
    let mut i: int = 0
    while i < n:
        if len(api.online_players[i]) > 0:
            count = count + 1
        i = i + 1
    return count
