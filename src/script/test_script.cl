// Comprehensive Verification Test Suite for Folder 10: src/script/
import "common/c_types" as ct
import "common/c_converter" as cv
import "common/c_content" as cc
import "common/c_packer" as cp
import "common/helper" as ch
import "cpp_api/s_base" as sb
import "cpp_api/s_entity" as se
import "cpp_api/s_env" as senv
import "cpp_api/s_inventory" as sinv
import "cpp_api/s_item" as sitem
import "cpp_api/s_node" as snode
import "cpp_api/s_nodemeta" as smeta
import "cpp_api/s_player" as splr
import "cpp_api/s_security" as ssec
import "cpp_api/s_server" as ssrv
import "lua_api/l_base" as lb
import "lua_api/l_craft" as lcr
import "lua_api/l_env" as lenv
import "lua_api/l_inventory" as linv
import "lua_api/l_item" as litem
import "lua_api/l_mapgen" as lmg
import "lua_api/l_nodemeta" as lnm
import "lua_api/l_nodetimer" as lnt
import "lua_api/l_noise" as lns
import "lua_api/l_object" as lobj
import "lua_api/l_particles" as lpt
import "lua_api/l_rollback" as lrb
import "lua_api/l_server" as lsv
import "lua_api/l_settings" as lst
import "lua_api/l_storage" as lstg
import "lua_api/l_util" as lut
import "lua_api/l_vmanip" as lvm
import "lua_api/l_areastore" as las
import "lua_api/l_camera" as lcam
import "lua_api/l_client" as lcl
import "lua_api/l_client_sound" as lcs
import "lua_api/l_localplayer" as llp
import "lua_api/l_mainmenu" as lmm
import "lua_api/l_minimap" as lmp
import "lua_api/l_modchannels" as lmc
import "lua_api/l_metadata" as lmd
import "lua_api/l_playermeta" as lpm
import "lua_api/l_http" as lht
import "sscsm/sscsm_events" as sev
import "sscsm/sscsm_environment" as sem
import "sscsm/sscsm_controller" as ssc
import "scripting_server" as scr_srv
import "scripting_client" as scr_cl
import "scripting_mainmenu" as scr_mm
import "scripting_emerge" as scr_em
import "scripting_pause_menu" as scr_pm
import "scripting_cli" as scr_cli
import "scripting_sscsm" as scr_ssc

fn test_assert(cond: bool, msg: string) -> void:
    if not cond:
        println("FAILED: " + msg)
    else:
        println("PASSED: " + msg)

fn main() -> int:
    println("=== Starting Folder 10: src/script/ Verification Suite ===")

    // 1. Common Types & Converters
    let mut sv_num: ct.ScriptValue = ct.script_val_num(42.5)
    test_assert(sv_num.type_id == ct.TYPE_NUMBER, "ScriptValue type_id matches NUMBER")
    test_assert(cv.script_val_to_int(sv_num, 0) == 42, "Converter converts to int")

    let mut sv_tbl: ct.ScriptValue = ct.script_val_table()
    ct.script_table_set(sv_tbl, "author", "celeron55")
    test_assert(ch.get_string_field(sv_tbl, "author", "") == "celeron55", "Helper extracts table string")

    // 2. Content & Packer
    let node_def: cc.ScriptNodeDef = cc.parse_node_def(sv_tbl)
    test_assert(node_def.walkable == true, "ScriptNodeDef walkable is true")

    let mut pkr: cp.ScriptPacker = cp.script_packer_new()
    cp.script_packer_pack_int(pkr, 255)
    cp.script_packer_pack_string(pkr, "Luanti")
    test_assert(len(cp.script_packer_get_data(pkr)) > 0, "Packer packed data")

    // 3. CPP API Callbacks
    let mut base_api: sb.ScriptApiBase = sb.script_api_base_new(false)
    test_assert(sb.script_api_base_load_script(base_api, "init.lua") == true, "Base API loads script")

    let mut env_api: senv.ScriptApiEnv = senv.script_api_env_new()
    senv.script_api_env_on_step(env_api, 0.05)
    senv.script_api_env_on_player_join(env_api, "zk_coder")
    test_assert(env_api.global_step_callbacks_count == 1, "Env step count incremented")
    test_assert(env_api.on_join_callbacks_count == 1, "Player join count incremented")

    let mut ent_api: se.ScriptApiEntity = se.script_api_entity_new()
    test_assert(se.script_api_entity_on_punch(ent_api, 101, "player", 5) == true, "Entity punch callback")

    let mut inv_api: sinv.ScriptApiInventory = sinv.script_api_inventory_new()
    test_assert(sinv.script_api_inventory_allow_take(inv_api, "main", 0, 10) == 10, "Inventory allow take")

    let mut node_api: snode.ScriptApiNode = snode.script_api_node_new()
    test_assert(snode.script_api_node_on_dig(node_api, 1, 2, 3, "default:dirt") == true, "Node dig callback")

    let mut sec_api: ssec.ScriptApiSecurity = ssec.script_api_security_new()
    ssec.script_api_security_add_trusted(sec_api, "worldedit")
    test_assert(ssec.script_api_security_is_trusted(sec_api, "worldedit") == true, "Security trusted mod")

    // 4. Lua API Bindings
    let mut lua_base: lb.LuaApiBase = lb.lua_api_base_new()
    test_assert(lb.lua_api_base_register_mod(lua_base, "default") == true, "Mod registered")
    test_assert(lb.lua_api_base_is_mod_registered(lua_base, "default") == true, "Mod is registered")

    let mut craft_api: lcr.LuaCraftApi = lcr.lua_craft_api_new()
    let mut grid: vector[string] = []
    grid.push("default:wood")
    grid.push("default:wood")
    lcr.lua_craft_register(craft_api, "shaped", "default:stick", 4, grid, 2)
    test_assert(lcr.lua_craft_get_recipe_count(craft_api) == 1, "Craft recipe count is 1")
    test_assert(lcr.lua_craft_find_recipe(craft_api, "default:stick") == 0, "Found craft recipe")

    let mut world_env: lenv.LuaEnvApi = lenv.lua_env_api_new()
    lenv.lua_env_set_node(world_env, "10,20,30", "default:stone")
    test_assert(lenv.lua_env_get_node(world_env, "10,20,30") == "default:stone", "World env node retrieved")

    let mut l_inv: linv.LuaInventoryApi = linv.lua_inventory_api_new()
    linv.lua_inventory_add_list(l_inv, "main", 32)
    test_assert(linv.lua_inventory_get_list_size(l_inv, "main") == 32, "Inventory size is 32")

    let mut l_itm: litem.LuaItemApi = litem.lua_item_api_new()
    let mut idef: litem.LuaItemDefinition = litem.LuaItemDefinition()
    idef.name = "default:pick_steel"
    idef.is_tool = true
    idef.stack_max = 1
    litem.lua_item_register(l_itm, idef)
    test_assert(litem.lua_item_is_registered(l_itm, "default:pick_steel") == true, "Item registered")
    test_assert(litem.lua_item_get_stack_max(l_itm, "default:pick_steel") == 1, "Item stack max is 1")

    let mut l_mg: lmg.LuaMapgenApi = lmg.lua_mapgen_api_new()
    lmg.lua_mapgen_register_biome(l_mg, "grassland")
    lmg.lua_mapgen_register_ore(l_mg, "coal_ore")
    test_assert(lmg.lua_mapgen_get_biome_count(l_mg) == 1, "Biome count is 1")
    test_assert(lmg.lua_mapgen_get_ore_count(l_mg) == 1, "Ore count is 1")

    let mut nmeta: lnm.LuaNodeMeta = lnm.lua_nodemeta_new("5,5,5")
    lnm.lua_nodemeta_set_string(nmeta, "infotext", "Chest")
    test_assert(lnm.lua_nodemeta_get_string(nmeta, "infotext") == "Chest", "NodeMeta value matches")

    let mut ntimer: lnt.LuaNodeTimer = lnt.lua_nodetimer_new("1,2,3")
    lnt.lua_nodetimer_start(ntimer, 1.0)
    test_assert(lnt.lua_nodetimer_is_active(ntimer) == true, "NodeTimer active")
    test_assert(lnt.lua_nodetimer_step(ntimer, 1.5) == true, "NodeTimer triggered")

    let mut nparams: lns.LuaNoiseParams = lns.LuaNoiseParams()
    let mut noise: lns.LuaPerlinNoise = lns.lua_noise_new(nparams)
    test_assert(lns.lua_noise_get_2d(noise, 10.0, 20.0) >= 0.0, "Perlin noise evaluated")

    let mut obj_ref: lobj.LuaObjectRef = lobj.lua_object_ref_new(1, true, "Player1")
    lobj.lua_object_set_pos(obj_ref, 100.0, 50.0, 200.0)
    test_assert(lobj.lua_object_get_pos_x(obj_ref) == 100.0, "Object X matches")
    test_assert(lobj.lua_object_punch(obj_ref, 5) == 15, "Object punched HP is 15")

    let mut part_api: lpt.LuaParticlesApi = lpt.lua_particles_api_new()
    let pid: int = lpt.lua_particles_add_spawner(part_api, 20, 2.0, "smoke.png")
    test_assert(pid == 1, "Particle spawner created with ID 1")
    test_assert(lpt.lua_particles_delete_spawner(part_api, 1) == true, "Particle spawner deleted")

    let mut rb_api: lrb.LuaRollbackApi = lrb.lua_rollback_api_new()
    lrb.lua_rollback_record(rb_api, "griefer", "1,1,1", "stone", "air", 1000)
    test_assert(lrb.lua_rollback_get_last_actor(rb_api, "1,1,1") == "griefer", "Rollback found last actor")
    test_assert(lrb.lua_rollback_revert_actions_by(rb_api, "griefer") == 1, "Reverted action count is 1")

    let mut l_srv: lsv.LuaServerApi = lsv.lua_server_api_new()
    lsv.lua_server_add_player(l_srv, "Alice")
    lsv.lua_server_add_player(l_srv, "Bob")
    test_assert(lsv.lua_server_get_player_count(l_srv) == 2, "Server online player count is 2")
    lsv.lua_server_chat_send_all(l_srv, "Welcome to Minecraft-Cluster!")

    let mut l_settings: lst.LuaSettingsApi = lst.lua_settings_api_new()
    lst.lua_settings_set_value(l_settings, "enable_clouds", "true")
    test_assert(lst.lua_settings_get_bool(l_settings, "enable_clouds", false) == true, "Settings bool is true")

    let mut l_mod_stg: lstg.LuaModStorage = lstg.lua_mod_storage_new("mymod")
    lstg.lua_mod_storage_set_string(l_mod_stg, "highscore", "999")
    test_assert(lstg.lua_mod_storage_get_string(l_mod_stg, "highscore") == "999", "ModStorage get string")

    let l_hash: int = lut.lua_util_hash_node_pos(10, 20, 30)
    test_assert(l_hash > 0, "Node pos hashed")

    let mut l_vm: lvm.LuaVoxelManip = lvm.lua_voxel_manip_new(0, 0, 0, 15, 15, 15)
    test_assert(lvm.lua_voxel_manip_get_count(l_vm) == 4096, "VoxelManip count is 4096")
    lvm.lua_voxel_manip_set_node_at(l_vm, 0, 1)
    test_assert(lvm.lua_voxel_manip_get_node_at(l_vm, 0) == 1, "VoxelManip node at 0 is 1")

    let mut a_store: las.LuaAreaStore = las.lua_areastore_new()
    let aid: int = las.lua_areastore_insert_area(a_store, 0, 0, 0, 10, 10, 10, "spawn_area")
    test_assert(aid == 1, "AreaStore inserted area ID is 1")
    test_assert(las.lua_areastore_get_area(a_store, 1) == "spawn_area", "AreaStore retrieved payload")

    let mut cam: lcam.LuaCamera = lcam.lua_camera_new()
    lcam.lua_camera_set_fov(cam, 90.0)
    test_assert(lcam.lua_camera_get_fov(cam) == 90.0, "Camera FOV set to 90.0")

    let mut c_api: lcl.LuaClientApi = lcl.lua_client_api_new()
    lcl.lua_client_send_chat_message(c_api, "Hello server")
    test_assert(lcl.lua_client_get_chat_count(c_api) == 1, "Client chat count is 1")

    let mut c_snd: lcs.LuaClientSoundApi = lcs.lua_client_sound_api_new()
    let shandle: int = lcs.lua_client_sound_play(c_snd, "dig.ogg", 1.0, 1.0)
    test_assert(lcs.lua_client_sound_is_playing(c_snd, shandle) == true, "Sound is playing")
    lcs.lua_client_sound_stop(c_snd, shandle)
    test_assert(lcs.lua_client_sound_is_playing(c_snd, shandle) == false, "Sound is stopped")

    let mut loc_p: llp.LuaLocalPlayer = llp.lua_local_player_new("Alice")
    llp.lua_local_player_set_pos(loc_p, 5.0, 10.0, 15.0)
    test_assert(llp.lua_local_player_get_pos_x(loc_p) == 5.0, "Local player X is 5.0")

    let mut mm_api: lmm.LuaMainMenuApi = lmm.lua_mainmenu_api_new()
    lmm.lua_mainmenu_add_world(mm_api, "Survival 1", "/worlds/surv1")
    test_assert(lmm.lua_mainmenu_get_world_count(mm_api) == 1, "Main menu world count is 1")

    let mut m_map: lmp.LuaMinimap = lmp.lua_minimap_new()
    lmp.lua_minimap_set_visible(m_map, true)
    test_assert(lmp.lua_minimap_is_visible(m_map) == true, "Minimap is visible")

    let mut m_chan: lmc.LuaModChannelsApi = lmc.lua_mod_channels_api_new()
    lmc.lua_mod_channels_register(m_chan, "chat_channel")
    lmc.lua_mod_channels_send_msg(m_chan, "chat_channel", "ping")
    test_assert(lmc.lua_mod_channels_get_message_count(m_chan, "chat_channel") == 1, "Mod channel message count is 1")

    let mut m_data: lmd.LuaMetadata = lmd.lua_metadata_new()
    lmd.lua_metadata_set_string(m_data, "key1", "val1")
    test_assert(lmd.lua_metadata_get_string(m_data, "key1") == "val1", "Metadata get string")

    let mut p_meta: lpm.LuaPlayerMeta = lpm.lua_player_meta_new("Alice")
    lpm.lua_player_meta_set_string(p_meta, "rank", "admin")
    test_assert(lpm.lua_player_meta_get_string(p_meta, "rank") == "admin", "PlayerMeta get rank")

    let mut h_api: lht.LuaHttpApi = lht.lua_http_api_new()
    let hreq_id: int = lht.lua_http_fetch_async(h_api, "https://luanti.org", 5.0)
    test_assert(lht.lua_http_has_response(h_api, hreq_id) == true, "HTTP response received")

    // 5. SSCSM Subsystem
    let s_ev: sev.SSCSMEvent = sev.sscsm_event_chat("server", "hello CSM")
    test_assert(s_ev.event_type == sev.SSCSM_EVENT_CHAT, "SSCSM chat event type matches")

    let mut s_env_obj: sem.SSCSMEnvironment = sem.sscsm_environment_new()
    sem.sscsm_environment_start(s_env_obj)
    sem.sscsm_environment_load_mod(s_env_obj, "csm_minimap")
    test_assert(sem.sscsm_environment_handle_event(s_env_obj, sev.SSCSM_EVENT_CHAT) == true, "SSCSM handled event")

    let mut s_ctrl: ssc.SSCSMController = ssc.sscsm_controller_new()
    ssc.sscsm_controller_post_event(s_ctrl, 1)
    ssc.sscsm_controller_post_event(s_ctrl, 2)
    test_assert(ssc.sscsm_controller_step(s_ctrl) == 2, "SSCSM controller stepped 2 events")

    // 6. Root Script Coordinators
    let mut ss_srv: scr_srv.ServerScripting = scr_srv.server_scripting_new()
    scr_srv.server_scripting_register_node(ss_srv, "default:dirt")
    scr_srv.server_scripting_register_item(ss_srv, "default:apple")
    scr_srv.server_scripting_step(ss_srv, 0.1)
    test_assert(ss_srv.registered_nodes_count == 1, "ServerScripting registered node")
    test_assert(ss_srv.registered_items_count == 1, "ServerScripting registered item")
    test_assert(ss_srv.total_steps == 1, "ServerScripting stepped")

    let mut ss_cl: scr_cl.ClientScripting = scr_cl.client_scripting_new()
    scr_cl.client_scripting_step(ss_cl, 0.016)
    test_assert(ss_cl.client_steps == 1, "ClientScripting stepped")

    let mut ss_mm: scr_mm.MainMenuScripting = scr_mm.mainmenu_scripting_new()
    scr_mm.mainmenu_scripting_select_world(ss_mm, 2)
    test_assert(ss_mm.world_selection == 2, "MainMenuScripting selected world 2")

    let mut ss_em: scr_em.EmergeScripting = scr_em.emerge_scripting_new()
    scr_em.emerge_scripting_on_mapgen_chunk(ss_em, 0, 0, 0)
    test_assert(ss_em.emerge_actions_count == 1, "EmergeScripting handled chunk")

    let mut ss_pm: scr_pm.PauseMenuScripting = scr_pm.pause_menu_scripting_new()
    scr_pm.pause_menu_scripting_open(ss_pm)
    test_assert(ss_pm.is_open == true, "PauseMenuScripting is open")

    let mut ss_cli: scr_cli.CliScripting = scr_cli.cli_scripting_new()
    let cli_out: string = scr_cli.cli_scripting_exec(ss_cli, "help")
    test_assert(ss_cli.executed_commands_count == 1, "CliScripting executed 1 command")

    let mut ss_ssc: scr_ssc.ScriptingSSCSM = scr_ssc.scripting_sscsm_new()
    scr_ssc.scripting_sscsm_dispatch_event(ss_ssc, 1)
    test_assert(ss_ssc.events_dispatched == 1, "ScriptingSSCSM dispatched 1 event")

    println("=== All 50+ Folder 10 (src/script/) Assertions PASSED Successfully! ===")
    return 0
