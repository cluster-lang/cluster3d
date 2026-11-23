// Luanti / Minetest Server Mod Coordinator in Pure Cluster Language (.cl)

import "content/mods" as cmods

struct ServerModManager:
    loaded_mods: vector[cmods::ModSpec]
    mod_status: map[string, bool]

fn server_mod_mgr_new() -> ServerModManager:
    m: vector[cmods::ModSpec] := []
    s: map[string, bool] := {}
    return ServerModManager(loaded_mods: m, mod_status: s)

fn server_mod_mgr_load(mgr: mut ServerModManager, spec: cmods::ModSpec):
    mgr.loaded_mods.push(spec)
    mgr.mod_status[spec.name] = true

fn server_mod_mgr_is_loaded(mgr: ServerModManager, modname: string) -> bool:
    return modname in mgr.mod_status and mgr.mod_status[modname] == true
