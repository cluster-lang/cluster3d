// Luanti / Minetest Mod Dependency Resolution & Configuration in Pure Cluster Language (.cl)

import "content/mods" as mods

struct ModConfiguration:
    mods_list: vector[mods::ModSpec]
    sorted_mods: vector[mods::ModSpec]
    unsatisfied_mods: vector[mods::ModSpec]

fn mod_config_new() -> ModConfiguration:
    m_list: vector[mods::ModSpec] := []
    s_list: vector[mods::ModSpec] := []
    u_list: vector[mods::ModSpec] := []
    return ModConfiguration(
        mods_list: m_list,
        sorted_mods: s_list,
        unsatisfied_mods: u_list
    )

fn mod_config_add_mod(cfg: mut ModConfiguration, mod: mods::ModSpec):
    cfg.mods_list.push(mod)

fn mod_config_resolve(cfg: mut ModConfiguration) -> bool:
    satisfied: map[string, bool] := {}
    remaining: vector[mods::ModSpec] := []
    i := 0
    while i < cfg.mods_list.len():
        remaining.push(cfg.mods_list[i])
        i = i + 1

    sorted: vector[mods::ModSpec] := []
    changed := true
    while changed and remaining.len() > 0:
        changed = false
        next_remaining: vector[mods::ModSpec] := []
        j := 0
        while j < remaining.len():
            cur_mod := remaining[j]
            can_load := true
            d := 0
            while d < cur_mod.depends.len():
                dep := cur_mod.depends[d]
                if dep not in satisfied:
                    can_load = false
                    break
                d = d + 1

            if can_load:
                sorted.push(cur_mod)
                satisfied[cur_mod.name] = true
                changed = true
            else:
                next_remaining.push(cur_mod)
            j = j + 1
        remaining = next_remaining

    cfg.sorted_mods = sorted
    cfg.unsatisfied_mods = remaining
    return remaining.len() == 0

fn mod_config_is_consistent(cfg: ModConfiguration) -> bool:
    return cfg.unsatisfied_mods.len() == 0

fn mod_config_get_sorted_count(cfg: ModConfiguration) -> int:
    return cfg.sorted_mods.len()
