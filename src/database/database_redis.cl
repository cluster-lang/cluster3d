// Luanti / Minetest Redis Protocol Database Backend Model in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "database/database" as db_base

struct RedisDatabase:
    host: string
    port: int
    connected: bool
    hash_map: map[string, string]

fn redis_db_new(host: string, port: int) -> RedisDatabase:
    m: map[string, string] := {}
    return RedisDatabase(
        host: host,
        port: port,
        connected: true,
        hash_map: m
    )

fn redis_hset(r: mut RedisDatabase, hash_key: string, field: string, val: string) -> bool:
    if r.connected == false:
        return false
    k := hash_key + "::" + field
    r.hash_map[k] = val
    return true

fn redis_hget(r: RedisDatabase, hash_key: string, field: string) -> string:
    if r.connected == false:
        return ""
    k := hash_key + "::" + field
    if k in r.hash_map:
        return r.hash_map[k]
    return ""

fn redis_hdel(r: mut RedisDatabase, hash_key: string, field: string) -> bool:
    if r.connected == false:
        return false
    k := hash_key + "::" + field
    if k in r.hash_map and r.hash_map[k].len() > 0:
        r.hash_map[k] = ""
        return true
    return false

fn redis_hexists(r: RedisDatabase, hash_key: string, field: string) -> bool:
    k := hash_key + "::" + field
    return k in r.hash_map and r.hash_map[k].len() > 0

fn redis_save_block(r: mut RedisDatabase, pos: vec::V3s16, val: string) -> bool:
    field := str(db_base::get_block_as_integer(pos))
    return redis_hset(r, "blocks", field, val)

fn redis_load_block(r: RedisDatabase, pos: vec::V3s16) -> string:
    field := str(db_base::get_block_as_integer(pos))
    return redis_hget(r, "blocks", field)
