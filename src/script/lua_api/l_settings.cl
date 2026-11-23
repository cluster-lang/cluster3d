// Pure Cluster Lua API Settings Bindings
// Translated from Luanti src/script/lua_api/l_settings.h and l_settings.cpp

struct LuaSettingsApi:
    keys: vector[string]
    values: vector[string]

fn lua_settings_api_new() -> LuaSettingsApi:
    let api: LuaSettingsApi = LuaSettingsApi()
    return api

fn lua_settings_set_value(&api: LuaSettingsApi, key: string, val: string) -> void:
    let n: int = len(api.keys)
    let mut i: int = 0
    while i < n:
        if api.keys[i] == key:
            api.values[i] = val
            return
        i = i + 1
    api.keys.push(key)
    api.values.push(val)

fn lua_settings_get_value(&api: LuaSettingsApi, key: string) -> string:
    let n: int = len(api.keys)
    let mut i: int = 0
    while i < n:
        if api.keys[i] == key:
            return api.values[i]
        i = i + 1
    return ""

fn lua_settings_get_bool(&api: LuaSettingsApi, key: string, default_val: bool) -> bool:
    let v: string = lua_settings_get_value(api, key)
    if v == "true" or v == "1" or v == "yes":
        return true
    if v == "false" or v == "0" or v == "no":
        return false
    return default_val

fn lua_settings_has_key(&api: LuaSettingsApi, key: string) -> bool:
    let n: int = len(api.keys)
    let mut i: int = 0
    while i < n:
        if api.keys[i] == key:
            return true
        i = i + 1
    return false
