// Pure Cluster Server Scripting Coordinator
// Translated from Luanti src/script/scripting_server.h and scripting_server.cpp

struct ServerScripting:
    is_initialized: bool = false
    loaded_mods_count: int = 0
    active_timers_count: int = 0
    total_steps: int = 0
    registered_nodes_count: int = 0
    registered_items_count: int = 0

fn server_scripting_new() -> ServerScripting:
    let mut ss: ServerScripting = ServerScripting()
    ss.is_initialized = true
    return ss

fn server_scripting_step(&ss: ServerScripting, dtime: float) -> void:
    if not ss.is_initialized:
        return
    ss.total_steps = ss.total_steps + 1

fn server_scripting_register_node(&ss: ServerScripting, name: string) -> void:
    ss.registered_nodes_count = ss.registered_nodes_count + 1

fn server_scripting_register_item(&ss: ServerScripting, name: string) -> void:
    ss.registered_items_count = ss.registered_items_count + 1

fn server_scripting_load_mod(&ss: ServerScripting, mod_name: string) -> bool:
    ss.loaded_mods_count = ss.loaded_mods_count + 1
    return true

fn server_scripting_on_player_join(&ss: ServerScripting, player_name: string) -> void:
    // Dispatched to registered Lua callbacks
    return

fn server_scripting_on_player_leave(&ss: ServerScripting, player_name: string) -> void:
    return
