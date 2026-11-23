// Pure Cluster SSCSM Environment
// Translated from Luanti src/script/sscsm/sscsm_environment.h and sscsm_environment.cpp

struct SSCSMEnvironment:
    is_running: bool = false
    has_fatal_error: bool = false
    error_message: string = ""
    processed_events_count: int = 0
    loaded_csm_mods: vector[string]

fn sscsm_environment_new() -> SSCSMEnvironment:
    let env_obj: SSCSMEnvironment = SSCSMEnvironment()
    return env_obj

fn sscsm_environment_start(&env_obj: SSCSMEnvironment) -> void:
    env_obj.is_running = true

fn sscsm_environment_stop(&env_obj: SSCSMEnvironment) -> void:
    env_obj.is_running = false

fn sscsm_environment_load_mod(&env_obj: SSCSMEnvironment, mod_name: string) -> bool:
    env_obj.loaded_csm_mods.push(mod_name)
    return true

fn sscsm_environment_handle_event(&env_obj: SSCSMEnvironment, ev_type: int) -> bool:
    if not env_obj.is_running:
        return false
    env_obj.processed_events_count = env_obj.processed_events_count + 1
    return true

fn sscsm_environment_set_error(&env_obj: SSCSMEnvironment, err: string) -> void:
    env_obj.has_fatal_error = true
    env_obj.error_message = err
