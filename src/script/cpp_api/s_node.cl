// Pure Cluster Node Script Callbacks
// Translated from Luanti src/script/cpp_api/s_node.h and s_node.cpp

struct ScriptApiNode:
    registered_nodes: map[string, string]

fn script_api_node_new() -> ScriptApiNode:
    let san: ScriptApiNode = ScriptApiNode()
    return san

fn script_api_node_register(&san: ScriptApiNode, name: string, def_json: string) -> void:
    san.registered_nodes[name] = def_json

fn script_api_node_on_construct(san: ScriptApiNode, x: int, y: int, z: int) -> bool:
    return true

fn script_api_node_on_destruct(san: ScriptApiNode, x: int, y: int, z: int) -> bool:
    return true

fn script_api_node_on_dig(san: ScriptApiNode, x: int, y: int, z: int, digger_name: string) -> bool:
    return true
