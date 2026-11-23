// Pure Cluster Inventory Script Callbacks
// Translated from Luanti src/script/cpp_api/s_inventory.h and s_inventory.cpp

struct ScriptApiInventory:
    allow_take_override: int = -1

fn script_api_inventory_new() -> ScriptApiInventory:
    let sai: ScriptApiInventory = ScriptApiInventory()
    return sai

fn script_api_inventory_allow_move(sai: ScriptApiInventory, from_list: string, from_i: int, to_list: string, to_i: int, count: int) -> int:
    return count

fn script_api_inventory_allow_take(sai: ScriptApiInventory, listname: string, index: int, count: int) -> int:
    if sai.allow_take_override >= 0:
        return sai.allow_take_override
    return count
