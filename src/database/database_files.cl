// Luanti / Minetest File-Based Database Backend in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "database/database" as db_base
import "util/hex" as hex

struct FilesDatabase:
    savedir: string
    files_map: map[string, string]
    all_keys: vector[string]

fn files_db_new(savedir: string) -> FilesDatabase:
    f: map[string, string] := {}
    k: vector[string] := []
    return FilesDatabase(savedir: savedir, files_map: f, all_keys: k)

fn files_db_sector_path(pos: vec::V3s16) -> string:
    // Format sector path e.g. "sectors2/xxxx/zzzz/yyyy"
    return "sectors2/" + hex::hex_encode(str(pos.x)) + "/" + hex::hex_encode(str(pos.z)) + "/" + str(pos.y)

fn files_db_save_block(f: mut FilesDatabase, pos: vec::V3s16, data_str: string) -> bool:
    rel_path := files_db_sector_path(pos)
    if rel_path not in f.files_map:
        f.all_keys.push(rel_path)
    f.files_map[rel_path] = data_str
    return true

fn files_db_load_block(f: FilesDatabase, pos: vec::V3s16) -> string:
    rel_path := files_db_sector_path(pos)
    if rel_path in f.files_map:
        return f.files_map[rel_path]
    return ""

fn files_db_save_player(f: mut FilesDatabase, name: string, player_data: string):
    rel_path := "players/" + name
    if rel_path not in f.files_map:
        f.all_keys.push(rel_path)
    f.files_map[rel_path] = player_data

fn files_db_load_player(f: FilesDatabase, name: string) -> string:
    rel_path := "players/" + name
    if rel_path in f.files_map:
        return f.files_map[rel_path]
    return ""

fn files_db_save_auth(f: mut FilesDatabase, name: string, password_hash: string, privs: string):
    auth_line := name + ":" + password_hash + ":" + privs
    f.files_map["auth.txt:" + name] = auth_line
    if ("auth.txt:" + name) not in f.files_map:
        f.all_keys.push("auth.txt:" + name)

fn files_db_get_auth(f: FilesDatabase, name: string) -> string:
    k := "auth.txt:" + name
    if k in f.files_map:
        return f.files_map[k]
    return ""
