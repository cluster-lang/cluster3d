// Test Suite for minecraft-cluster/src/server modules in Pure Cluster Language

import "math/vector3" as vec
import "network/address" as addr
import "server/ban" as ban
import "server/serverlist" as sl
import "server/serveractiveobject" as sao
import "server/unit_sao" as unit
import "server/player_sao" as psao
import "server/luaentity_sao" as lsao
import "server/activeobjectmgr" as aomgr
import "server/blockmodifier" as bm
import "server/clientiface" as ciface
import "server/rollback" as rb
import "server/serverinventorymgr" as sinv
import "server/server_mods" as smods
import "content/mods" as cmods

fn main() -> int:
    print("Testing minecraft-cluster/src/server modules...")

    // 1. Ban Manager
    bmgr := ban::ban_manager_new()
    ban::ban_manager_add(bmgr, "192.168.1.50", "Griefer")
    assert ban::ban_manager_is_ip_banned(bmgr, "192.168.1.50") == true, "ip should be banned"
    assert ban::ban_manager_is_name_banned(bmgr, "Griefer") == true, "name should be banned"
    ban::ban_manager_remove(bmgr, "192.168.1.50")
    assert ban::ban_manager_is_ip_banned(bmgr, "192.168.1.50") == false, "ip should not be banned after removal"

    // 2. Server List
    entry := sl::server_list_entry_new("Cluster Sandbox", "Pure Cluster Engine Server", "play.cluster.local", 30000)
    assert entry.name == "Cluster Sandbox", "server name mismatch"
    json_str := sl::server_list_serialize_json(entry)
    assert json_str.len() > 10, "json serialization failed"

    // 3. Server Active Object (SAO)
    obj := sao::sao_new(1, sao::ACTIVEOBJECT_TYPE_GENERIC, vec::v3s16_new(10, 20, 30))
    assert obj.id == 1, "sao id mismatch"
    assert obj.hp == 20, "sao hp mismatch"
    sao::sao_set_hp(obj, 15)
    assert obj.hp == 15, "sao updated hp mismatch"
    sao::sao_mark_for_removal(obj)
    assert obj.marked_for_removal == true, "marked for removal should be true"

    // 4. Unit SAO
    u := unit::unit_sao_new(2, vec::v3s16_new(0, 0, 0))
    unit::unit_sao_set_animation(u, 10, 20, 30.0)
    assert u.animation_range_start == 10, "anim start mismatch"
    assert u.animation_range_end == 20, "anim end mismatch"

    // 5. Player SAO
    p_sao := psao::player_sao_new(3, 1, "ClusterMiner", vec::v3s16_new(5, 5, 5))
    assert p_sao.name == "ClusterMiner", "player name mismatch"
    assert p_sao.breath == 10, "player breath mismatch"
    psao::player_sao_set_breath(p_sao, 8)
    assert p_sao.breath == 8, "updated breath mismatch"
    psao::player_sao_set_wield_index(p_sao, 2)
    assert p_sao.wield_index == 2, "wield index mismatch"

    // 6. Lua Entity SAO
    l_sao := lsao::luaentity_sao_new(4, "mobs:sheep", vec::v3s16_new(12, 10, 15), "{\"color\":\"white\"}")
    assert l_sao.init_name == "mobs:sheep", "entity name mismatch"
    lsao::luaentity_set_velocity(l_sao, 1.5, 0.0, 2.5)
    assert l_sao.velocity_x == 1.5 and l_sao.velocity_z == 2.5, "velocity mismatch"

    // 7. Active Object Manager
    ao_mgr := aomgr::sao_mgr_new()
    fresh_obj := sao::sao_new(0, sao::ACTIVEOBJECT_TYPE_GENERIC, vec::v3s16_new(0, 0, 0))
    registered_id := aomgr::sao_mgr_register(ao_mgr, fresh_obj)
    assert registered_id == 1, "ao mgr register id mismatch"
    assert aomgr::sao_mgr_count(ao_mgr) == 1, "ao mgr count mismatch"
    assert aomgr::sao_mgr_get(ao_mgr, 1).hp == 20, "ao mgr get hp mismatch"
    aomgr::sao_mgr_remove(ao_mgr, 1)
    assert aomgr::sao_mgr_count(ao_mgr) == 0, "ao mgr count after remove mismatch"

    // 8. Block Modifiers (ABM / LBM)
    abm := bm::abm_new("grass_spread", "default:dirt", 2.0, 20)
    assert bm::abm_matches_node(abm, "default:dirt") == true, "abm should match dirt"
    assert bm::abm_matches_node(abm, "default:stone") == false, "abm should not match stone"
    lbm := bm::lbm_new("nodetimer_start", "default:furnace", false)
    assert lbm.run_at_every_load == false, "lbm every_load mismatch"

    // 9. Client Interface
    ci := ciface::client_interface_new()
    cli_addr := addr::address_new_ipv4("127.0.0.1", 40001)
    ciface::client_iface_create_client(ci, 10, cli_addr)
    assert ciface::client_iface_get_state(ci, 10) == ciface::CS_CREATED, "client initial state mismatch"
    ciface::client_iface_set_state(ci, 10, ciface::CS_ACTIVE)
    assert ciface::client_iface_get_state(ci, 10) == ciface::CS_ACTIVE, "client updated state mismatch"

    // 10. Rollback Action Logger
    rb_mgr := rb::rollback_manager_new()
    rb::rollback_log_node_set(rb_mgr, "Player1", vec::v3s16_new(10, 5, 20), "default:stone", "default:air", 16000000)
    p1_actions := rb::rollback_get_actions_by_actor(rb_mgr, "Player1")
    assert p1_actions.len() == 1, "actions count mismatch"
    assert p1_actions[0].old_node == "default:stone", "old node mismatch"
    assert p1_actions[0].new_node == "default:air", "new node mismatch"

    // 11. Server Inventory Manager
    sinv_mgr := sinv::server_inventory_mgr_new()
    items: vector[string] := ["default:pick_steel 1", "default:torch 64"]
    sinv::server_inv_set(sinv_mgr, "player:Player1", items)
    assert sinv::server_inv_has(sinv_mgr, "player:Player1") == true, "should have player inv"
    loaded_items := sinv::server_inv_get(sinv_mgr, "player:Player1")
    assert loaded_items.len() == 2, "items length mismatch"
    assert loaded_items[0] == "default:pick_steel 1", "item 0 mismatch"

    // 12. Server Mod Coordinator
    mod_mgr := smods::server_mod_mgr_new()
    spec := cmods::mod_spec_new("mobs_animal", "/mods/mobs_animal")
    smods::server_mod_mgr_load(mod_mgr, spec)
    assert smods::server_mod_mgr_is_loaded(mod_mgr, "mobs_animal") == true, "mod should be loaded"
    assert smods::server_mod_mgr_is_loaded(mod_mgr, "non_existent") == false, "non existent mod should not be loaded"

    print("All 12 src/server modules verified 100% green!")
    return 0
