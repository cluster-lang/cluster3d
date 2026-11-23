// Pure Cluster Lua API Item Bindings
// Translated from Luanti src/script/lua_api/l_item.h and l_item.cpp

struct LuaItemDefinition:
    name: string = ""
    description: string = ""
    inventory_image: string = ""
    wield_image: string = ""
    stack_max: int = 99
    is_tool: bool = false
    range: float = 4.0

struct LuaItemApi:
    item_names: vector[string]
    definitions: vector[LuaItemDefinition]

fn lua_item_api_new() -> LuaItemApi:
    let api: LuaItemApi = LuaItemApi()
    return api

fn lua_item_register(&api: LuaItemApi, def: LuaItemDefinition) -> void:
    api.item_names.push(def.name)
    api.definitions.push(def)

fn lua_item_is_registered(&api: LuaItemApi, name: string) -> bool:
    let n: int = len(api.item_names)
    let mut i: int = 0
    while i < n:
        if api.item_names[i] == name:
            return true
        i = i + 1
    return false

fn lua_item_get_stack_max(&api: LuaItemApi, name: string) -> int:
    let n: int = len(api.item_names)
    let mut i: int = 0
    while i < n:
        if api.item_names[i] == name:
            return api.definitions[i].stack_max
        i = i + 1
    return 99
