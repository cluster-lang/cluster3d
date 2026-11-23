// Luanti / Minetest LevelDB Database Backend Model & Key-Value Iterator in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "database/database" as db_base
import "util/serialize" as ser

struct LevelDBDatabase:
    db_path: string
    is_open: bool
    kvs: map[string, string]
    keys_list: vector[string]

fn leveldb_new(path: string) -> LevelDBDatabase:
    m: map[string, string] := {}
    k: vector[string] := []
    return LevelDBDatabase(
        db_path: path,
        is_open: true,
        kvs: m,
        keys_list: k
    )

fn leveldb_block_key(pos: vec::V3s16) -> string:
    int_key := db_base::get_block_as_integer(pos)
    return ser::write_s32(int_key)

fn leveldb_save_block(ldb: mut LevelDBDatabase, pos: vec::V3s16, val_bytes: string) -> bool:
    if ldb.is_open == false:
        return false
    k := leveldb_block_key(pos)
    if k not in ldb.kvs:
        ldb.keys_list.push(k)
    ldb.kvs[k] = val_bytes
    return true

fn leveldb_load_block(ldb: LevelDBDatabase, pos: vec::V3s16) -> string:
    if ldb.is_open == false:
        return ""
    k := leveldb_block_key(pos)
    if k in ldb.kvs:
        return ldb.kvs[k]
    return ""

fn leveldb_delete_block(ldb: mut LevelDBDatabase, pos: vec::V3s16) -> bool:
    if ldb.is_open == false:
        return false
    k := leveldb_block_key(pos)
    if k in ldb.kvs and ldb.kvs[k].len() > 0:
        ldb.kvs[k] = ""
        return true
    return false

fn leveldb_count(ldb: LevelDBDatabase) -> int:
    cnt := 0
    i := 0
    while i < ldb.keys_list.len():
        k := ldb.keys_list[i]
        if k in ldb.kvs and ldb.kvs[k].len() > 0:
            cnt = cnt + 1
        i = i + 1
    return cnt
