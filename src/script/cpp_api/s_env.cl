// Pure Cluster Environment Script Callbacks
// Translated from Luanti src/script/cpp_api/s_env.h and s_env.cpp

struct ScriptApiEnv:
    global_step_callbacks_count: int = 0
    on_join_callbacks_count: int = 0
    on_leave_callbacks_count: int = 0

fn script_api_env_new() -> ScriptApiEnv:
    let sae: ScriptApiEnv = ScriptApiEnv()
    return sae

fn script_api_env_on_step(&sae: ScriptApiEnv, dtime: float) -> void:
    sae.global_step_callbacks_count = sae.global_step_callbacks_count + 1

fn script_api_env_on_player_join(&sae: ScriptApiEnv, player_name: string) -> void:
    sae.on_join_callbacks_count = sae.on_join_callbacks_count + 1

fn script_api_env_on_player_leave(&sae: ScriptApiEnv, player_name: string) -> void:
    sae.on_leave_callbacks_count = sae.on_leave_callbacks_count + 1
