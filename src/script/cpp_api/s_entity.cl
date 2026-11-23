// Pure Cluster LuaEntity Script Hooks
// Translated from Luanti src/script/cpp_api/s_entity.h and s_entity.cpp

struct ScriptApiEntity:
    registered_entities: map[string, string]

fn script_api_entity_new() -> ScriptApiEntity:
    let sae: ScriptApiEntity = ScriptApiEntity()
    return sae

fn script_api_entity_register(&sae: ScriptApiEntity, name: string, def_json: string) -> void:
    sae.registered_entities[name] = def_json

fn script_api_entity_on_step(sae: ScriptApiEntity, id: int, dtime: float) -> bool:
    return true

fn script_api_entity_on_punch(sae: ScriptApiEntity, id: int, puncher_name: string, damage: int) -> bool:
    return true
