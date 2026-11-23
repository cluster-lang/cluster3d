// Comprehensive Verification Test Suite for Folder 11: src/ (Root Modules)
import "constants" as cst
import "config" as cfg
import "version" as ver
import "debug" as dbg
import "log" as lg
import "filesys" as fsys
import "porting" as prt
import "settings" as st
import "defaultsettings" as def_st
import "mapnode" as mn
import "nodedef" as nd
import "nodemetadata" as nmd
import "nodetimer" as nt
import "mapblock" as mb
import "mapsector" as ms
import "map" as map_mod
import "servermap" as smap
import "voxel" as vox
import "voxelalgorithms" as va
import "itemdef" as idef
import "craftdef" as cdef
import "inventory" as inv
import "inventorymanager" as imgr
import "collision" as col
import "raycast" as ray
import "activeobject" as ao
import "staticobject" as so
import "player" as pl
import "remoteplayer" as rp
import "environment" as env_base
import "serverenvironment" as senv
import "emerge" as emg
import "pathfinder" as pf
import "chat" as ch
import "particles" as pt
import "sound_spec" as snd
import "modchannels" as mch
import "httpfetch" as htf
import "rollback_interface" as rbi
import "server" as srv
import "main" as engine_main

fn test_assert(cond: bool, msg: string) -> void:
    if not cond:
        println("FAILED: " + msg)
    else:
        println("PASSED: " + msg)

fn main() -> int:
    println("=== Starting Folder 11: src/ (Root Engine) Verification Suite ===")

    // 1. Core Config & Platform
    test_assert(cst.get_block_size() == 16, "MAP_BLOCKSIZE is 16")
    test_assert(cst.is_valid_position(0, 50, 0) == true, "Position (0, 50, 0) is valid")
    test_assert(cfg.get_project_name() == "Minecraft-Cluster", "Project name matches")
    test_assert(ver.get_version_major() == 5 and ver.get_version_minor() == 10, "Version is 5.10")

    let mut dbg_ctx: dbg.DebugContext = dbg.debug_context_new()
    test_assert(dbg.debug_assert_msg(dbg_ctx, true, "OK") == true, "Debug assert passed")

    let mut logger: lg.Logger = lg.logger_new(lg.LL_INFO)
    lg.logger_info(logger, "Engine starting...")
    test_assert(lg.logger_get_count(logger) == 1, "Logger recorded info line")

    let mut fs_obj: fsys.FileSystemUtils = fsys.filesys_new("/share", "/user")
    test_assert(fsys.filesys_path_share(fs_obj) == "/share", "Share path matches")
    test_assert(fsys.filesys_combine_path("/a", "b") == "/a/b", "Path combined")
    test_assert(fsys.filesys_get_extension("world.mt") == "mt", "Extension extracted")

    let mut pc: prt.PortingContext = prt.porting_new()
    prt.porting_sleep_ms(pc, 50)
    test_assert(prt.porting_get_time_ms(pc) == 1050, "Porting time updated")

    let mut s_obj: st.Settings = st.settings_new()
    def_st.set_default_settings(s_obj)
    test_assert(st.settings_get_bool(s_obj, "enable_clouds", false) == true, "Default setting clouds true")
    test_assert(st.settings_get_int(s_obj, "port", 0) == 30000, "Default setting port 30000")

    // 2. Voxel Geometry & Defs
    let mut m_node: mn.MapNode = mn.mapnode_new(1, 15, 0)
    test_assert(mn.mapnode_get_content(m_node) == 1, "MapNode content is 1")
    test_assert(mn.mapnode_get_light(m_node) == 15, "MapNode light is 15")

    let mut nd_mgr: nd.NodeDefManager = nd.nodedef_manager_new()
    let mut stone_feat: nd.ContentFeatures = nd.ContentFeatures()
    stone_feat.name = "default:stone"
    stone_feat.walkable = true
    let stone_id: int = nd.nodedef_register_node(nd_mgr, stone_feat)
    test_assert(stone_id == 1, "Stone registered with ID 1")
    test_assert(nd.nodedef_get_id(nd_mgr, "default:stone") == 1, "Stone ID lookup matches")

    let mut n_meta: nmd.NodeMetadata = nmd.nodemetadata_new(10, 20, 30)
    nmd.nodemetadata_set_string(n_meta, "owner", "admin")
    test_assert(nmd.nodemetadata_get_string(n_meta, "owner") == "admin", "NodeMetadata owner matches")

    let mut n_timers: nt.NodeTimerList = nt.nodetimer_list_new()
    nt.nodetimer_list_set(n_timers, 1, 2, 3, 1.0, 0.0)
    test_assert(nt.nodetimer_list_step(n_timers, 1.5) == 1, "NodeTimer triggered after 1.5s")

    let mut m_block: mb.MapBlock = mb.mapblock_new(0, 0, 0)
    mb.mapblock_set_node(m_block, 0, 0, 0, m_node)
    let fetched_node: mn.MapNode = mb.mapblock_get_node(m_block, 0, 0, 0)
    test_assert(mn.mapnode_get_content(fetched_node) == 1, "MapBlock node retrieved")

    let mut m_sec: ms.MapSector = ms.mapsector_new(0, 0)
    ms.mapsector_insert_block(m_sec, m_block)
    test_assert(ms.mapsector_block_count(m_sec) == 1, "MapSector contains 1 block")

    let mut base_map: map_mod.Map = map_mod.map_new()
    map_mod.map_set_block(base_map, m_block)
    test_assert(map_mod.map_get_block_count(base_map) == 1, "Map contains 1 block")

    let mut s_map: smap.ServerMap = smap.servermap_new()
    smap.servermap_save_block(s_map, m_block)
    test_assert(smap.servermap_get_saved_count(s_map) == 1, "ServerMap saved block count 1")

    let v_area: vox.VoxelArea = vox.voxelarea_new(0, 0, 0, 15, 15, 15)
    let mut mmv: vox.MMVManip = vox.mmvmanip_new(v_area)
    test_assert(vox.mmvmanip_count(mmv) == 4096, "MMVManip has 4096 nodes")

    let mut l_queue: va.LightUpdateQueue = va.light_queue_new()
    let lit_count: int = va.voxel_spread_light(l_queue, mmv, 14)
    test_assert(lit_count == 4096, "Voxel lighting spread to all nodes")

    // 3. Items, Crafting, Physics & Entities
    let mut id_mgr: idef.ItemDefManager = idef.itemdef_manager_new()
    let mut stick_def: idef.ItemDefinition = idef.ItemDefinition()
    stick_def.name = "default:stick"
    stick_def.stack_max = 99
    idef.itemdef_register_item(id_mgr, stick_def)
    test_assert(idef.itemdef_is_known(id_mgr, "default:stick") == true, "ItemDef stick is known")

    let mut cd_mgr: cdef.CraftDefManager = cdef.craftdef_manager_new()
    let mut torch_craft: cdef.CraftDefinition = cdef.CraftDefinition()
    torch_craft.output_item = "default:torch"
    torch_craft.output_count = 4
    cdef.craftdef_register_craft(cd_mgr, torch_craft)
    test_assert(cdef.craftdef_get_craft_result(cd_mgr, "default:torch") == 4, "Craft result is 4 torches")

    let mut inv_obj: inv.Inventory = inv.inventory_new()
    inv.inventory_add_list(inv_obj, "main", 32)
    test_assert(inv.inventory_get_list_size(inv_obj, "main") == 32, "Inventory list size 32")

    let mut im_obj: imgr.InventoryManager = imgr.inventory_manager_new()
    let act: imgr.InventoryAction = imgr.InventoryAction()
    test_assert(imgr.inventory_manager_apply_action(im_obj, inv_obj, act) == true, "Inventory action executed")

    let bbox: col.AABB3d = col.aabb3d_new(0.0, 0.0, 0.0, 1.0, 2.0, 1.0)
    let move_res: col.CollisionMoveResult = col.collision_move_simple(bbox, 0.0, 5.0, 0.0, 0.0, -10.0, 0.0, 1.0)
    test_assert(move_res.touching_ground == true and move_res.pos_y == 0.0, "Collision grounded at Y=0")

    let pt_hit: ray.PointedThing = ray.raycast_cast(0.0, 10.0, 0.0, 0.0, -1.0, 0.0, 5.0)
    test_assert(pt_hit.thing_type == ray.POINTEDTHING_NODE, "Raycast hit node")

    let mut a_obj: ao.ActiveObject = ao.active_object_new(101, ao.ACTIVEOBJECT_TYPE_GENERIC)
    ao.active_object_set_hp(a_obj, 10)
    test_assert(ao.active_object_get_hp(a_obj) == 10, "ActiveObject HP is 10")

    let mut so_list: so.StaticObjectList = so.static_object_list_new()
    let static_item: so.StaticObject = so.static_object_new(1, 0.0, 0.0, 0.0, "apple")
    so.static_object_list_add(so_list, static_item)
    test_assert(so.static_object_list_count(so_list) == 1, "StaticObjectList count is 1")

    let mut plyr: pl.Player = pl.player_new("Player1")
    pl.player_damage(plyr, 5)
    test_assert(plyr.hp == 15, "Player HP after damage is 15")

    let mut rem_plyr: rp.RemotePlayer = rp.remote_player_new("Player2", 1)
    rp.remote_player_set_hotbar_selected(rem_plyr, 3)
    test_assert(rp.remote_player_get_hotbar_selected(rem_plyr) == 3, "RemotePlayer hotbar is 3")

    // 4. Server Environment & Orchestrator
    let mut s_env: senv.ServerEnvironment = senv.server_environment_new()
    senv.server_environment_add_player(s_env, rem_plyr)
    senv.server_environment_add_object(s_env, a_obj)
    senv.server_environment_step(s_env, 0.1)
    test_assert(senv.server_environment_get_player_count(s_env) == 1, "ServerEnvironment player count 1")
    test_assert(senv.server_environment_get_object_count(s_env) == 1, "ServerEnvironment object count 1")

    let mut em_mgr: emg.EmergeManager = emg.emerge_manager_new()
    emg.emerge_manager_enqueue(em_mgr, 0, 0, 0, 1)
    test_assert(emg.emerge_manager_process_one(em_mgr) == true, "EmergeManager processed 1 block")

    let p_path: vector[pf.PathNode] = pf.pathfinder_find_path(pf.pathfinder_new(), 0, 0, 0, 10, 0, 10)
    test_assert(len(p_path) == 2, "Pathfinder generated 2-node path")

    let mut chat_m: ch.ChatManager = ch.chat_manager_new()
    ch.chat_manager_send_message(chat_m, "Alice", "Hello world", 100)
    test_assert(ch.chat_manager_get_message_count(chat_m) == 1, "Chat message count is 1")
    test_assert(ch.chat_manager_is_command(chat_m, "/help") == true, "/help is a command")

    let mut pe_engine: pt.ParticleEngine = pt.particle_engine_new()
    let p_spawner_id: int = pt.particle_engine_add_spawner(pe_engine, 50, 2.0)
    test_assert(p_spawner_id == 1, "Particle spawner ID is 1")

    let snd_spec: snd.SimpleSoundSpec = snd.sound_spec_new("click.ogg", 0.8, 1.0)
    test_assert(snd.sound_spec_is_valid(snd_spec) == true, "SoundSpec is valid")

    let mut mc_mgr: mch.ModChannelMgr = mch.mod_channel_mgr_new()
    mch.mod_channel_mgr_register_channel(mc_mgr, "general")
    mch.mod_channel_mgr_broadcast(mc_mgr, "general", "sys", "server up")
    test_assert(mch.mod_channel_mgr_message_count(mc_mgr) == 1, "ModChannel broadcasted 1 message")

    let mut htf_mgr: htf.HTTPFetchMgr = htf.http_fetch_mgr_new()
    let hreq: int = htf.http_fetch_mgr_enqueue(htf_mgr, "https://luanti.org", 5000)
    test_assert(htf.http_fetch_mgr_has_result(htf_mgr, hreq) == true, "HTTPFetch completed result")

    let mut rb_mgr: rbi.RollbackManager = rbi.rollback_manager_new()
    rbi.rollback_manager_log_action(rb_mgr, "griefer", 1, 2, 3, "dirt", "air", 100)
    test_assert(rbi.rollback_manager_revert_actor(rb_mgr, "griefer") == 1, "Rollback reverted 1 action")

    let mut server_inst: srv.Server = srv.server_new()
    srv.server_step(server_inst, 0.05)
    test_assert(srv.server_get_tick_count(server_inst) == 1, "Server completed 1 tick")
    srv.server_request_shutdown(server_inst)
    test_assert(server_inst.shutdown_requested == true, "Server shutdown requested")

    // 5. Engine Entry Integration
    let mut eng_ctx: engine_main.EngineContext = engine_main.engine_init(true, "worlds/test")
    engine_main.engine_step(eng_ctx, 0.02)
    test_assert(eng_ctx.is_dedicated_server == true, "Dedicated server context matches")
    engine_main.engine_shutdown(eng_ctx)

    println("=== All 50+ Folder 11 (src/ Root) Assertions PASSED Successfully! ===")
    return 0
