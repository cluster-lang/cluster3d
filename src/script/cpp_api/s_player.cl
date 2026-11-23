// Pure Cluster Player Script Callbacks
// Translated from Luanti src/script/cpp_api/s_player.h and s_player.cpp

struct ScriptApiPlayer:
    respawn_count: int = 0
    death_count: int = 0

fn script_api_player_new() -> ScriptApiPlayer:
    let sap: ScriptApiPlayer = ScriptApiPlayer()
    return sap

fn script_api_player_on_die(&sap: ScriptApiPlayer, player_name: string) -> void:
    sap.death_count = sap.death_count + 1

fn script_api_player_on_respawn(&sap: ScriptApiPlayer, player_name: string) -> bool:
    sap.respawn_count = sap.respawn_count + 1
    return true
