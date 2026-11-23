// Test Suite for minecraft-cluster/src/util modules in Pure Cluster Language

import "math/vector3" as vec
import "util/directiontables" as dt
import "util/numeric" as num
import "util/string" as str_util
import "util/base64" as b64
import "util/hex" as hex
import "util/sha1" as sha1
import "util/areastore" as as_mod
import "util/pointedthing" as pt
import "util/auth" as auth
import "util/serialize" as ser
import "util/timetaker" as tt
import "util/guid" as guid
import "util/bitmap" as bm
import "util/container" as cont
import "util/strfnd" as sf
import "util/k_d_tree" as kd
import "util/quicktune" as qt
import "util/enum_string" as es
import "util/ieee_float" as ieee

fn main() -> int:
    print("Testing minecraft-cluster/src/util modules...")

    // 1. directiontables
    dirs6 := dt::get_6dirs()
    assert dirs6.len() == 6, "6dirs length mismatch"
    assert dirs6[0].z == 1, "6dirs back z mismatch"
    dirs27 := dt::get_27dirs()
    assert dirs27.len() == 27, "27dirs length mismatch"

    // 2. numeric
    c_pos := num::get_container_pos(-1, 16)
    assert c_pos == -1, "container pos negative mismatch"
    c_pos0 := num::get_container_pos(17, 16)
    assert c_pos0 == 1, "container pos positive mismatch"

    // 3. string
    assert str_util::lowercase("MinetestCluster") == "minetestcluster", "lowercase mismatch"
    assert str_util::uppercase("abc") == "ABC", "uppercase mismatch"
    assert str_util::trim("   hello   ") == "hello", "trim mismatch"
    parts := str_util::str_split("a,b,c", ",")
    assert parts.len() == 3, "str_split len mismatch"
    assert parts[1] == "b", "str_split element mismatch"

    // 4. hex
    h := hex::hex_encode("Cluster")
    assert hex::hex_decode(h) == "Cluster", "hex roundtrip failed"

    // 5. base64
    b_enc := b64::base64_encode("Hello World")
    assert b64::base64_decode(b_enc) == "Hello World", "base64 roundtrip failed"

    // 6. sha1
    dig := sha1::sha1_hex("abc")
    assert dig == "a9993e364706816aba3e25717850c26c9cd0d89d", "sha1 digest mismatch"

    // 7. AreaStore
    store := as_mod::areastore_new()
    a1 := as_mod::area_new(1, vec::v3s16_new(0, 0, 0), vec::v3s16_new(10, 10, 10), "spawn_zone")
    as_mod::areastore_insert(store, a1)
    found_areas := as_mod::areastore_get_areas_for_pos(store, vec::v3s16_new(5, 5, 5))
    assert found_areas.len() == 1, "areastore query failed"
    assert found_areas[0].data_str == "spawn_zone", "areastore data mismatch"

    // 8. PointedThing
    p_thing := pt::pointedthing_node(vec::v3s16_new(0, 5, 0), vec::v3s16_new(0, 6, 0), vec::v3s16_new(0, 1, 0))
    assert p_thing.target_type == pt::POINTEDTHING_NODE, "pointedthing type mismatch"
    assert p_thing.node_undersurface.y == 5, "undersurface mismatch"

    // 9. Auth
    auth_e := auth::auth_entry_new("singleplayer", auth::translate_password("singleplayer", "secret"))
    assert auth::auth_check_password(auth_e, "secret") == true, "auth check failed"

    // 10. Serialize
    s_bin := ser::write_u16(12345)
    assert ser::read_u16(s_bin, 0) == 12345, "u16 roundtrip mismatch"
    s_f := ser::write_f1000(3.141)
    assert ser::read_f1000(s_f, 0) >= 3.140 and ser::read_f1000(s_f, 0) <= 3.142, "f1000 mismatch"

    // 11. Bitmap
    bitm := bm::bitmap_new(16, 16, false)
    assert bm::bitmap_get(bitm, 4, 4) == false, "bitmap init mismatch"
    bm::bitmap_set(bitm, 4, 4, true)
    assert bm::bitmap_get(bitm, 4, 4) == true, "bitmap set mismatch"

    // 12. Container UniqueQueue & LRUCache
    uq := cont::unique_queue_new()
    assert cont::unique_queue_push(uq, "node_1") == true, "unique queue push 1 failed"
    assert cont::unique_queue_push(uq, "node_1") == false, "unique queue duplicate allowed"
    assert cont::unique_queue_pop(uq) == "node_1", "unique queue pop mismatch"

    lru := cont::lru_cache_new(2)
    cont::lru_cache_put(lru, "k1", "v1")
    cont::lru_cache_put(lru, "k2", "v2")
    assert cont::lru_cache_get(lru, "k1") == "v1", "lru get failed"
    cont::lru_cache_put(lru, "k3", "v3") // Evicts k2
    assert cont::lru_cache_get(lru, "k2") == "", "lru eviction failed"

    // 13. Strfnd
    finder := sf::strfnd_new("alpha:beta:gamma")
    assert sf::strfnd_next(finder, ":") == "alpha", "strfnd next failed"
    assert sf::strfnd_next(finder, ":") == "beta", "strfnd next 2 failed"

    // 14. KDTree
    tree := kd::kdtree_new()
    kd::kdtree_insert(tree, kd::kdpoint_new(101, 1.0, 2.0, 3.0))
    kd::kdtree_insert(tree, kd::kdpoint_new(102, 10.0, 20.0, 30.0))
    near := kd::kdtree_nearest(tree, 1.1, 2.1, 2.9)
    assert near.id == 101, "kdtree nearest failed"

    // 15. Quicktune
    q_val := qt::quicktune_new_float("walk_speed", 4.0, 0.0, 20.0)
    qt::quicktune_adjust(q_val, 1.5)
    assert q_val.cur_float == 5.5, "quicktune adjust failed"

    // 16. EnumString
    spec := es::enum_spec_new()
    es::enum_spec_add(spec, 0, "STONE")
    es::enum_spec_add(spec, 1, "DIRT")
    assert es::string_to_enum(spec, "DIRT") == 1, "enum_string string_to_enum failed"
    assert es::enum_to_string(spec, 0) == "STONE", "enum_string enum_to_string failed"

    // 17. IEEE Float
    u_raw := ieee::float_to_raw_u32(12.5)
    assert ieee::raw_u32_to_float(u_raw) == 12.5, "ieee float roundtrip failed"

    print("All 17 src/util modules verified 100% green!")
    return 0
