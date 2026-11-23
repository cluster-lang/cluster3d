// Pure Cluster Lua API ModStorage Bindings
// Translated from Luanti src/script/lua_api/l_storage.h and l_storage.cpp

struct LuaModStorage:
    mod_name: string = ""
    keys: vector[string]
    values: vector[string]

fn lua_mod_storage_new(mod_name: string) -> LuaModStorage:
    let mut storage: LuaModStorage = LuaModStorage()
    storage.mod_name = mod_name
    return storage

fn lua_mod_storage_set_string(&storage: LuaModStorage, key: string, val: string) -> void:
    let n: int = len(storage.keys)
    let mut i: int = 0
    while i < n:
        if storage.keys[i] == key:
            storage.values[i] = val
            return
        i = i + 1
    storage.keys.push(key)
    storage.values.push(val)

fn lua_mod_storage_get_string(&storage: LuaModStorage, key: string) -> string:
    let n: int = len(storage.keys)
    let mut i: int = 0
    while i < n:
        if storage.keys[i] == key:
            return storage.values[i]
        i = i + 1
    return ""

fn lua_mod_storage_contains(&storage: LuaModStorage, key: string) -> bool:
    let n: int = len(storage.keys)
    let mut i: int = 0
    while i < n:
        if storage.keys[i] == key:
            return true
        i = i + 1
    return false
