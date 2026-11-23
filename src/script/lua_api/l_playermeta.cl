// Pure Cluster Lua API Player Metadata Bindings
// Translated from Luanti src/script/lua_api/l_playermeta.h and l_playermeta.cpp

struct LuaPlayerMeta:
    player_name: string = ""
    keys: vector[string]
    values: vector[string]

fn lua_player_meta_new(player_name: string) -> LuaPlayerMeta:
    let mut meta: LuaPlayerMeta = LuaPlayerMeta()
    meta.player_name = player_name
    return meta

fn lua_player_meta_set_string(&meta: LuaPlayerMeta, key: string, val: string) -> void:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            meta.values[i] = val
            return
        i = i + 1
    meta.keys.push(key)
    meta.values.push(val)

fn lua_player_meta_get_string(&meta: LuaPlayerMeta, key: string) -> string:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            return meta.values[i]
        i = i + 1
    return ""
