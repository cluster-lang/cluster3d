// Pure Cluster Script Environment Base
// Translated from Luanti src/script/cpp_api/s_base.h and s_base.cpp

struct ScriptApiBase:
    is_client: bool = false
    error_message: string = ""
    has_error: bool = false
    loaded_scripts: vector[string]

fn script_api_base_new(is_client: bool) -> ScriptApiBase:
    let mut base: ScriptApiBase = ScriptApiBase()
    base.is_client = is_client
    return base

fn script_api_base_set_error(&base: ScriptApiBase, err: string) -> void:
    base.error_message = err
    base.has_error = true

fn script_api_base_clear_error(&base: ScriptApiBase) -> void:
    base.error_message = ""
    base.has_error = false

fn script_api_base_load_script(&base: ScriptApiBase, script_path: string) -> bool:
    base.loaded_scripts.push(script_path)
    return true
