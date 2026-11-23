// Pure Cluster Lua API Metadata Bindings
// Translated from Luanti src/script/lua_api/l_metadata.h and l_metadata.cpp

struct LuaMetadata:
    keys: vector[string]
    values: vector[string]

fn lua_metadata_new() -> LuaMetadata:
    let meta: LuaMetadata = LuaMetadata()
    return meta

fn lua_metadata_set_string(&meta: LuaMetadata, key: string, val: string) -> void:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            meta.values[i] = val
            return
        i = i + 1
    meta.keys.push(key)
    meta.values.push(val)

fn lua_metadata_get_string(&meta: LuaMetadata, key: string) -> string:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            return meta.values[i]
        i = i + 1
    return ""

fn lua_metadata_contains(&meta: LuaMetadata, key: string) -> bool:
    let n: int = len(meta.keys)
    let mut i: int = 0
    while i < n:
        if meta.keys[i] == key:
            return true
        i = i + 1
    return false
