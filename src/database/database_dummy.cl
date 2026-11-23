// Luanti / Minetest In-Memory Dummy Database in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "database/database" as db_base

struct MapDatabaseDummy:
    blocks: map[int, string]
    block_keys: vector[int]

fn map_dummy_new() -> MapDatabaseDummy:
    b: map[int, string] := {}
    k: vector[int] := []
    return MapDatabaseDummy(blocks: b, block_keys: k)

fn map_dummy_save_block(m: mut MapDatabaseDummy, pos: vec::V3s16, data_str: string) -> bool:
    key := db_base::get_block_as_integer(pos)
    if key not in m.blocks:
        m.block_keys.push(key)
    m.blocks[key] = data_str
    return true

fn map_dummy_load_block(m: MapDatabaseDummy, pos: vec::V3s16) -> string:
    key := db_base::get_block_as_integer(pos)
    if key in m.blocks:
        return m.blocks[key]
    return ""

fn map_dummy_delete_block(m: mut MapDatabaseDummy, pos: vec::V3s16) -> bool:
    key := db_base::get_block_as_integer(pos)
    if key in m.blocks:
        m.blocks[key] = ""
        return true
    return false

fn map_dummy_list_blocks(m: MapDatabaseDummy) -> vector[vec::V3s16]:
    res: vector[vec::V3s16] := []
    i := 0
    while i < m.block_keys.len():
        k := m.block_keys[i]
        if k in m.blocks and m.blocks[k].len() > 0:
            res.push(db_base::get_integer_as_block(k))
        i = i + 1
    return res

struct PlayerDatabaseDummy:
    players: map[string, string]
    player_names: vector[string]

fn player_dummy_new() -> PlayerDatabaseDummy:
    p: map[string, string] := {}
    n: vector[string] := []
    return PlayerDatabaseDummy(players: p, player_names: n)

fn player_dummy_save(p: mut PlayerDatabaseDummy, name: string, data_str: string):
    if name not in p.players:
        p.player_names.push(name)
    p.players[name] = data_str

fn player_dummy_load(p: PlayerDatabaseDummy, name: string) -> string:
    if name in p.players:
        return p.players[name]
    return ""

fn player_dummy_remove(p: mut PlayerDatabaseDummy, name: string) -> bool:
    if name in p.players and p.players[name].len() > 0:
        p.players[name] = ""
        return true
    return false

fn player_dummy_list(p: PlayerDatabaseDummy) -> vector[string]:
    res: vector[string] := []
    i := 0
    while i < p.player_names.len():
        name := p.player_names[i]
        if name in p.players and p.players[name].len() > 0:
            res.push(name)
        i = i + 1
    return res

struct ModStorageDummy:
    entries: map[string, string]

fn mod_storage_dummy_new() -> ModStorageDummy:
    e: map[string, string] := {}
    return ModStorageDummy(entries: e)

fn mod_storage_key(modname: string, key: string) -> string:
    return modname + ":" + key

fn mod_storage_set(m: mut ModStorageDummy, modname: string, key: string, val: string):
    full_k := mod_storage_key(modname, key)
    m.entries[full_k] = val

fn mod_storage_get(m: ModStorageDummy, modname: string, key: string) -> string:
    full_k := mod_storage_key(modname, key)
    if full_k in m.entries:
        return m.entries[full_k]
    return ""

fn mod_storage_has(m: ModStorageDummy, modname: string, key: string) -> bool:
    full_k := mod_storage_key(modname, key)
    return full_k in m.entries and m.entries[full_k].len() > 0

fn mod_storage_remove(m: mut ModStorageDummy, modname: string, key: string) -> bool:
    full_k := mod_storage_key(modname, key)
    if full_k in m.entries and m.entries[full_k].len() > 0:
        m.entries[full_k] = ""
        return true
    return false

struct AuthDatabaseDummy:
    auth_map: map[string, string]
    auth_names: vector[string]

fn auth_dummy_new() -> AuthDatabaseDummy:
    m: map[string, string] := {}
    n: vector[string] := []
    return AuthDatabaseDummy(auth_map: m, auth_names: n)

fn auth_dummy_save(a: mut AuthDatabaseDummy, name: string, password_hash: string):
    if name not in a.auth_map:
        a.auth_names.push(name)
    a.auth_map[name] = password_hash

fn auth_dummy_get(a: AuthDatabaseDummy, name: string) -> string:
    if name in a.auth_map:
        return a.auth_map[name]
    return ""

fn auth_dummy_delete(a: mut AuthDatabaseDummy, name: string) -> bool:
    if name in a.auth_map and a.auth_map[name].len() > 0:
        a.auth_map[name] = ""
        return true
    return false
