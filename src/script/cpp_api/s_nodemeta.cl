// Pure Cluster Node Metadata Script Callbacks
// Translated from Luanti src/script/cpp_api/s_nodemeta.h and s_nodemeta.cpp

struct ScriptApiNodemeta:
    receive_fields_count: int = 0

fn script_api_nodemeta_new() -> ScriptApiNodemeta:
    let san: ScriptApiNodemeta = ScriptApiNodemeta()
    return san

fn script_api_nodemeta_on_receive_fields(&san: ScriptApiNodemeta, x: int, y: int, z: int, formname: string, sender: string) -> bool:
    san.receive_fields_count = san.receive_fields_count + 1
    return true
