// Luanti / Minetest PostgreSQL Database Backend Model in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "database/database" as db_base

struct PostgresDatabase:
    connect_str: string
    is_connected: bool
    blocks_table: map[int, string]
    all_keys: vector[int]

fn postgres_db_new(conn: string) -> PostgresDatabase:
    m: map[int, string] := {}
    k: vector[int] := []
    return PostgresDatabase(
        connect_str: conn,
        is_connected: true,
        blocks_table: m,
        all_keys: k
    )

fn postgres_schema_init_query() -> string:
    return "CREATE TABLE IF NOT EXISTS blocks (pos BIGINT PRIMARY KEY, data BYTEA);"

fn postgres_save_block(p: mut PostgresDatabase, pos: vec::V3s16, data_bytes: string) -> bool:
    if p.is_connected == false:
        return false
    key := db_base::get_block_as_integer(pos)
    if key not in p.blocks_table:
        p.all_keys.push(key)
    p.blocks_table[key] = data_bytes
    return true

fn postgres_load_block(p: PostgresDatabase, pos: vec::V3s16) -> string:
    if p.is_connected == false:
        return ""
    key := db_base::get_block_as_integer(pos)
    if key in p.blocks_table:
        return p.blocks_table[key]
    return ""

fn postgres_delete_block(p: mut PostgresDatabase, pos: vec::V3s16) -> bool:
    if p.is_connected == false:
        return false
    key := db_base::get_block_as_integer(pos)
    if key in p.blocks_table and p.blocks_table[key].len() > 0:
        p.blocks_table[key] = ""
        return true
    return false

fn postgres_list_blocks(p: PostgresDatabase) -> vector[vec::V3s16]:
    res: vector[vec::V3s16] := []
    i := 0
    while i < p.all_keys.len():
        k := p.all_keys[i]
        if k in p.blocks_table and p.blocks_table[k].len() > 0:
            res.push(db_base::get_integer_as_block(k))
        i = i + 1
    return res
