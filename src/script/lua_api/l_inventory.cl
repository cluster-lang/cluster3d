// Pure Cluster Lua API Inventory Bindings
// Translated from Luanti src/script/lua_api/l_inventory.h and l_inventory.cpp

struct LuaItemStack:
    name: string = ""
    count: int = 0
    wear: int = 0
    metadata: string = ""

struct LuaInventoryList:
    list_name: string = "main"
    list_size: int = 32
    items: vector[LuaItemStack]

struct LuaInventoryApi:
    inventory_names: vector[string]
    lists: vector[LuaInventoryList]

fn lua_inventory_api_new() -> LuaInventoryApi:
    let api: LuaInventoryApi = LuaInventoryApi()
    return api

fn lua_inventory_add_list(&api: LuaInventoryApi, name: string, sz: int) -> void:
    let mut inv_list: LuaInventoryList = LuaInventoryList()
    inv_list.list_name = name
    inv_list.list_size = sz
    api.inventory_names.push(name)
    api.lists.push(inv_list)

fn lua_inventory_get_list_size(&api: LuaInventoryApi, name: string) -> int:
    let n: int = len(api.inventory_names)
    let mut i: int = 0
    while i < n:
        if api.inventory_names[i] == name:
            return api.lists[i].list_size
        i = i + 1
    return 0

fn lua_inventory_is_empty(&api: LuaInventoryApi, name: string) -> bool:
    let n: int = len(api.inventory_names)
    let mut i: int = 0
    while i < n:
        if api.inventory_names[i] == name:
            return len(api.lists[i].items) == 0
        i = i + 1
    return true
