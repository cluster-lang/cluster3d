// Pure Cluster Server Script Callbacks
// Translated from Luanti src/script/cpp_api/s_server.h and s_server.cpp

struct ScriptApiServer:
    shutdown_requested: bool = false
    mods_loaded: bool = false

fn script_api_server_new() -> ScriptApiServer:
    let sas: ScriptApiServer = ScriptApiServer()
    return sas

fn script_api_server_on_mods_loaded(&sas: ScriptApiServer) -> void:
    sas.mods_loaded = true

fn script_api_server_on_shutdown(&sas: ScriptApiServer) -> void:
    sas.shutdown_requested = true
