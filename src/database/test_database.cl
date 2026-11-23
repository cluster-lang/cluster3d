// Test Suite for minecraft-cluster/src/database modules in Pure Cluster Language

import "math/vector3" as vec
import "database/database" as db_base
import "database/database_dummy" as db_dum
import "database/database_files" as db_file
import "database/database_sqlite3" as db_sql
import "database/database_leveldb" as db_lvl
import "database/database_redis" as db_red
import "database/database_postgresql" as db_pg

fn main() -> int:
    print("Testing minecraft-cluster/src/database modules...")

    // 1. Spatial Coordinate Encoding / Decoding
    p1 := vec::v3s16_new(10, 5, -8)
    int_pos := db_base::get_block_as_integer(p1)
    p1_dec := db_base::get_integer_as_block(int_pos)
    assert p1_dec.x == 10, "pos x mismatch"
    assert p1_dec.y == 5, "pos y mismatch"
    assert p1_dec.z == -8, "pos z mismatch"

    // 2. Database Dummy (In-Memory Map, Player, ModStorage, Auth)
    m_dum := db_dum::map_dummy_new()
    db_dum::map_dummy_save_block(m_dum, p1, "STONE_VOXEL_DATA")
    assert db_dum::map_dummy_load_block(m_dum, p1) == "STONE_VOXEL_DATA", "dummy load block failed"
    all_b := db_dum::map_dummy_list_blocks(m_dum)
    assert all_b.len() == 1, "dummy list blocks count mismatch"
    assert all_b[0].x == 10 and all_b[0].z == -8, "dummy list block pos mismatch"

    p_dum := db_dum::player_dummy_new()
    db_dum::player_dummy_save(p_dum, "SinglePlayer", "{hp:20,breath:10}")
    assert db_dum::player_dummy_load(p_dum, "SinglePlayer") == "{hp:20,breath:10}", "dummy player load failed"
    assert db_dum::player_dummy_list(p_dum).len() == 1, "dummy player list len mismatch"

    ms_dum := db_dum::mod_storage_dummy_new()
    db_dum::mod_storage_set(ms_dum, "default", "version", "5.10.0")
    assert db_dum::mod_storage_has(ms_dum, "default", "version") == true, "mod storage has failed"
    assert db_dum::mod_storage_get(ms_dum, "default", "version") == "5.10.0", "mod storage get failed"

    // 3. Database Files
    f_db := db_file::files_db_new("/worlds/world_1")
    db_file::files_db_save_block(f_db, p1, "BLOCK_COMPRESSED_DATA")
    assert db_file::files_db_load_block(f_db, p1) == "BLOCK_COMPRESSED_DATA", "files db load block failed"
    db_file::files_db_save_player(f_db, "MinerBob", "{inventory:[]}")
    assert db_file::files_db_load_player(f_db, "MinerBob") == "{inventory:[]}", "files db player load failed"

    // 4. Database SQLite3
    s_db := db_sql::sqlite3_db_new("/worlds/world_1/map.sqlite")
    assert db_sql::sqlite3_get_schema_query().len() > 0, "sqlite schema query empty"
    db_sql::sqlite3_save_block(s_db, p1, "SQLITE_VOXELS")
    assert db_sql::sqlite3_load_block(s_db, p1) == "SQLITE_VOXELS", "sqlite load block failed"
    assert db_sql::sqlite3_list_all_blocks(s_db).len() == 1, "sqlite list count mismatch"
    db_sql::sqlite3_delete_block(s_db, p1)
    assert db_sql::sqlite3_load_block(s_db, p1) == "", "sqlite delete failed"

    // 5. Database LevelDB
    l_db := db_lvl::leveldb_new("/worlds/world_1/leveldb")
    db_lvl::leveldb_save_block(l_db, p1, "LEVELDB_VAL")
    assert db_lvl::leveldb_load_block(l_db, p1) == "LEVELDB_VAL", "leveldb load failed"
    assert db_lvl::leveldb_count(l_db) == 1, "leveldb count mismatch"
    db_lvl::leveldb_delete_block(l_db, p1)
    assert db_lvl::leveldb_count(l_db) == 0, "leveldb count after delete mismatch"

    // 6. Database Redis
    r_db := db_red::redis_db_new("127.0.0.1", 6379)
    assert db_red::redis_hexists(r_db, "blocks", "key1") == false, "redis hexists should be false"
    db_red::redis_save_block(r_db, p1, "REDIS_BLOCK_DATA")
    assert db_red::redis_load_block(r_db, p1) == "REDIS_BLOCK_DATA", "redis load block failed"

    // 7. Database PostgreSQL
    pg_db := db_pg::postgres_db_new("postgresql://localhost/minetest")
    assert db_pg::postgres_schema_init_query().len() > 0, "pg schema empty"
    db_pg::postgres_save_block(pg_db, p1, "PG_BINARY_DATA")
    assert db_pg::postgres_load_block(pg_db, p1) == "PG_BINARY_DATA", "pg load block failed"
    assert db_pg::postgres_list_blocks(pg_db).len() == 1, "pg list count mismatch"

    print("All 7 src/database modules verified 100% green!")
    return 0
