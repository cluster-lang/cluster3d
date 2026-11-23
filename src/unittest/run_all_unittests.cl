// Master Luanti/Minetest Unit Test Runner in Pure Cluster
// Translated from Luanti src/unittest/test.cpp

import "test" as t
import "test_utilities" as t_util
import "test_random" as t_rand
import "test_noise" as t_noise
import "test_datastructures" as t_ds
import "test_filesys" as t_fs
import "test_logging" as t_log
import "test_settings" as t_set
import "test_threading" as t_th
import "test_address" as t_addr
import "test_socket" as t_sock
import "test_connection" as t_conn
import "test_compression" as t_comp
import "test_authdatabase" as t_auth
import "test_ban" as t_ban
import "test_mapdatabase" as t_mapdb
import "test_modstoragedatabase" as t_msdb
import "test_modchannels" as t_mch
import "test_mapnode" as t_mn
import "test_mapblock" as t_mb
import "test_mapsector" as t_ms
import "test_map" as t_map
import "test_voxelarea" as t_va
import "test_voxelmanipulator" as t_vm
import "test_voxelalgorithms" as t_va_algo
import "test_mapgen" as t_mg
import "test_schematic" as t_sch
import "test_noderesolver" as t_nr
import "test_collision" as t_col
import "test_activeobject" as t_ao
import "test_sao" as t_sao
import "test_clientactiveobjectmgr" as t_caomgr
import "test_inventory" as t_inv
import "test_craft" as t_craft
import "test_moveaction" as t_move
import "test_scriptapi" as t_sapi
import "test_lua" as t_lua
import "test_servermodmanager" as t_smod
import "test_server_shutdown_state" as t_shut
import "test_eventmanager" as t_em
import "test_gameui" as t_gui
import "test_keycode" as t_kc
import "test_clcity" as t_clc
import "test_export" as t_exp

fn main() -> int:
    println("==================================================")
    println("Cluster3D Complete Unit Test Suite")
    println("100% Pure Cluster Language Engine Verification")
    println("==================================================")

    let mut tr: t.TestRunner = t.test_runner_new()

    // 1. Core Framework & Foundation Tests
    t_util.run_test_utilities(tr)
    t_rand.run_test_random(tr)
    t_noise.run_test_noise(tr)
    t_ds.run_test_datastructures(tr)
    t_fs.run_test_filesys(tr)
    t_log.run_test_logging(tr)
    t_set.run_test_settings(tr)
    t_th.run_test_threading(tr)

    // 2. Network, Database & Security Tests
    t_addr.run_test_address(tr)
    t_sock.run_test_socket(tr)
    t_conn.run_test_connection(tr)
    t_comp.run_test_compression(tr)
    t_auth.run_test_authdatabase(tr)
    t_ban.run_test_ban(tr)
    t_mapdb.run_test_mapdatabase(tr)
    t_msdb.run_test_modstoragedatabase(tr)
    t_mch.run_test_modchannels(tr)

    // 3. Voxel World, Map & Geometry Tests
    t_mn.run_test_mapnode(tr)
    t_mb.run_test_mapblock(tr)
    t_ms.run_test_mapsector(tr)
    t_map.run_test_map(tr)
    t_va.run_test_voxelarea(tr)
    t_vm.run_test_voxelmanipulator(tr)
    t_va_algo.run_test_voxelalgorithms(tr)
    t_mg.run_test_mapgen(tr)
    t_sch.run_test_schematic(tr)
    t_nr.run_test_noderesolver(tr)

    // 4. Entities, Items, Physics & Scripting Tests
    t_col.run_test_collision(tr)
    t_ao.run_test_activeobject(tr)
    t_sao.run_test_sao(tr)
    t_caomgr.run_test_clientactiveobjectmgr(tr)
    t_inv.run_test_inventory(tr)
    t_craft.run_test_craft(tr)
    t_move.run_test_moveaction(tr)
    t_sapi.run_test_scriptapi(tr)
    t_lua.run_test_lua(tr)
    t_smod.run_test_servermodmanager(tr)
    t_shut.run_test_server_shutdown_state(tr)
    t_em.run_test_eventmanager(tr)
    t_gui.run_test_gameui(tr)
    t_kc.run_test_keycode(tr)
    t_clc.run_test_clcity(tr)
    t_exp.run_test_export(tr)

    let all_passed: bool = t.test_runner_summary(tr)
    if all_passed:
        println("SUCCESS: All unit test suites PASSED with 100% green integrity!")
        return 0
    else:
        println("FAILURE: Some unit tests failed.")
        return 1
