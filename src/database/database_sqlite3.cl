// Luanti / Minetest SQLite3 Database Backend Model & Statements in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "database/database" as db_base

struct SQLite3Database:
    db_path: string
    is_open: bool
    blocks_table: map[int, string]
    all_positions: vector[int]

fn sqlite3_db_new(path: string) -> SQLite3Database:
    tbl: map[int, string] := {}
    pos: vector[int] := []
    return SQLite3Database(
        db_path: path,
        is_open: true,
        blocks_table: tbl,
        all_positions: pos
    )

fn sqlite3_get_schema_query() -> string:
    return "CREATE TABLE IF NOT EXISTS blocks (`pos` INT PRIMARY KEY, `data` BLOB);"

fn sqlite3_save_block(db_inst: mut SQLite3Database, pos: vec::V3s16, data_blob: string) -> bool:
    if db_inst.is_open == false:
        return false
    key := db_base::get_block_as_integer(pos)
    if key not in db_inst.blocks_table:
        db_inst.all_positions.push(key)
    db_inst.blocks_table[key] = data_blob
    return true

fn sqlite3_load_block(db_inst: SQLite3Database, pos: vec::V3s16) -> string:
    if db_inst.is_open == false:
        return ""
    key := db_base::get_block_as_integer(pos)
    if key in db_inst.blocks_table:
        return db_inst.blocks_table[key]
    return ""

fn sqlite3_delete_block(db_inst: mut SQLite3Database, pos: vec::V3s16) -> bool:
    if db_inst.is_open == false:
        return false
    key := db_base::get_block_as_integer(pos)
    if key in db_inst.blocks_table:
        db_inst.blocks_table[key] = ""
        return true
    return false

fn sqlite3_list_all_blocks(db_inst: SQLite3Database) -> vector[vec::V3s16]:
    res: vector[vec::V3s16] := []
    i := 0
    while i < db_inst.all_positions.len():
        pos_int := db_inst.all_positions[i]
        if pos_int in db_inst.blocks_table and db_inst.blocks_table[pos_int].len() > 0:
            res.push(db_base::get_integer_as_block(pos_int))
        i = i + 1
    return res

fn sqlite3_close(db_inst: mut SQLite3Database):
    db_inst.is_open = false
