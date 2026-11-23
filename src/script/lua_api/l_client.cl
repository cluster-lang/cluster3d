// Pure Cluster Lua API Client CSM Bindings
// Translated from Luanti src/script/lua_api/l_client.h and l_client.cpp

struct LuaClientApi:
    server_address: string = "localhost"
    server_port: int = 30000
    protocol_version: int = 42
    is_connected: bool = true
    chat_history: vector[string]

fn lua_client_api_new() -> LuaClientApi:
    let api: LuaClientApi = LuaClientApi()
    return api

fn lua_client_send_chat_message(&api: LuaClientApi, msg: string) -> void:
    api.chat_history.push(msg)

fn lua_client_get_server_info(&api: LuaClientApi) -> string:
    return api.server_address + ":" + str(api.server_port)

fn lua_client_disconnect(&api: LuaClientApi) -> void:
    api.is_connected = false

fn lua_client_get_chat_count(&api: LuaClientApi) -> int:
    return len(api.chat_history)
