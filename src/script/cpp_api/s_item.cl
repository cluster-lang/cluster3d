// Pure Cluster Item Script Callbacks
// Translated from Luanti src/script/cpp_api/s_item.h and s_item.cpp

struct ScriptApiItem:
    registered_items: map[string, string]

fn script_api_item_new() -> ScriptApiItem:
    let sai: ScriptApiItem = ScriptApiItem()
    return sai

fn script_api_item_register(&sai: ScriptApiItem, name: string, def_json: string) -> void:
    sai.registered_items[name] = def_json

fn script_api_item_on_use(sai: ScriptApiItem, item_name: string, user_name: string) -> string:
    return item_name

fn script_api_item_on_place(sai: ScriptApiItem, item_name: string, placer_name: string, pos_x: int, pos_y: int, pos_z: int) -> string:
    return item_name
