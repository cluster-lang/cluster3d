// Pure Cluster Lua API NodeMeta Bindings
// Translated from Luanti src/script/lua_api/l_nodemeta.h and l_nodemeta.cpp

struct LuaNodeMeta:
    pos_key: string = "0,0,0"
    keys: vector[string]
    values: vector[string]

fn lua_nodemeta_new(pos: string) -> LuaNodeMeta:
    let mut meta: LuaNodeMeta = LuaNodeMeta()
    meta.pos_key = pos
    return meta

fn lua_nodemeta_set_string(&meta: LuaNodeMeta, key: string, val: string) -> void:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            meta.values[i] = val
            return
        i = i + 1
    meta.keys.push(key)
    meta.values.push(val)

fn lua_nodemeta_get_string(&meta: LuaNodeMeta, key: string) -> string:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            return meta.values[i]
        i = i + 1
    return ""

fn lua_nodemeta_contains(&meta: LuaNodeMeta, key: string) -> bool:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            return true
        i = i + 1
    return false
