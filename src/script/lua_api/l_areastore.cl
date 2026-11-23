// Pure Cluster Lua API AreaStore Bindings
// Translated from Luanti src/script/lua_api/l_areastore.h and l_areastore.cpp

struct LuaArea:
    id: int = 0
    min_x: int = 0
    min_y: int = 0
    min_z: int = 0
    max_x: int = 0
    max_y: int = 0
    max_z: int = 0
    mdata: string = ""

struct LuaAreaStore:
    next_id: int = 1
    areas: vector[LuaArea]

fn lua_areastore_new() -> LuaAreaStore:
    let store: LuaAreaStore = LuaAreaStore()
    return store

fn lua_areastore_insert_area(&store: LuaAreaStore, min_x: int, min_y: int, min_z: int, max_x: int, max_y: int, max_z: int, payload: string) -> int:
    let id: int = store.next_id
    store.next_id = store.next_id + 1
    let mut a: LuaArea = LuaArea()
    a.id = id
    a.min_x = min_x
    a.min_y = min_y
    a.min_z = min_z
    a.max_x = max_x
    a.max_y = max_y
    a.max_z = max_z
    a.mdata = payload
    store.areas.push(a)
    return id

fn lua_areastore_get_area(&store: LuaAreaStore, id: int) -> string:
    let n: int = len(store.areas)
    let mut i: int = 0
    while i < n:
        if store.areas[i].id == id:
            return store.areas[i].mdata
        i = i + 1
    return ""

fn lua_areastore_count(&store: LuaAreaStore) -> int:
    return len(store.areas)
