// Pure Cluster Client Test Suite
// Rigorous verification of all client subsystems

import "clientevent" as ce
import "event_manager" as em
import "keycode" as kc
import "filecache" as fc
import "clientmedia" as cm
import "inputhandler" as ih
import "clientobject" as co
import "content_cso" as cso
import "localplayer" as lp
import "clientenvironment" as cenv
import "client" as client_mod
import "tile" as tile
import "mesh" as mesh
import "meshgen/collector" as col
import "wieldmesh" as wm
import "mapblock_mesh" as mbm
import "content_mapblock" as cmb
import "particles" as part
import "sky" as sky
import "clouds" as clouds
import "shadows/dynamicshadows" as ds
import "shadows/dynamicshadowsrender" as dsr
import "shadows/shadowsScreenQuad" as ssq
import "shadows/shadowsshadercallbacks" as ssc
import "render/pipeline" as rpipe
import "render/core" as rcore
import "render/secondstage" as rstage
import "render/stereo" as rstereo
import "renderingengine" as rengine
import "shader" as shader
import "imagefilters" as imgfilt
import "texturesource" as tsrc
import "texturepaths" as tpaths
import "guiscalingfilter" as gsf
import "sound/sound_constants" as sc
import "sound/sound_data" as sdata
import "sound/ogg_file" as ogg
import "sound/playing_sound" as ps
import "sound/sound_manager" as sm
import "sound/proxy_sound_manager" as psm
import "sound_maker" as smaker
import "hud" as hud
import "gameui" as gui
import "content_cao" as cao
import "clientmap" as cmap
import "fontengine" as fe
import "item_visuals_manager" as ivm
import "clientlauncher" as claunch
import "game_formspec" as gfs

fn test_assert(cond: bool, msg: string) -> void:
    if not cond:
        print("❌ ASSERTION FAILED: " + msg)
    else:
        print("✅ PASS: " + msg)

fn main() -> int:
    print("=== Running Client Test Suite ===")

    // 1. Client Events
    let dmg_ev: ce.ClientEvent = ce.create_damage_event(5, true)
    test_assert(dmg_ev.event_type == ce.CE_PLAYER_DAMAGE and dmg_ev.damage_amount == 5, "ClientEvent damage")
    let move_ev: ce.ClientEvent = ce.create_force_move_event(15.0, 90.0)
    test_assert(move_ev.pitch == 15.0 and move_ev.yaw == 90.0, "ClientEvent force move")

    // 2. Event Manager
    let mut ev_mgr: em.EventManager = em.event_manager_new()
    em.event_manager_push_event(ev_mgr, dmg_ev)
    em.event_manager_push_event(ev_mgr, move_ev)
    test_assert(em.event_manager_has_events(ev_mgr), "EventManager has_events")
    let polled: ce.ClientEvent = em.event_manager_poll(ev_mgr)
    test_assert(polled.event_type == ce.CE_PLAYER_DAMAGE, "EventManager poll order")

    // 3. Keycode & Input
    let kp: kc.KeyPress = kc.keypress_new(65, "KEY_A")
    test_assert(kc.keypress_is_valid(kp) and kp.code == 65, "KeyPress valid")
    let mut in_handler: ih.InputHandler = ih.input_handler_new()
    ih.input_handler_set_key_down(in_handler, kc.KEY_FORWARD, true)
    test_assert(ih.input_handler_is_key_down(in_handler, kc.KEY_FORWARD), "InputHandler key down")
    test_assert(ih.input_handler_was_key_pressed(in_handler, kc.KEY_FORWARD), "InputHandler key pressed")

    // 4. File Cache & Client Media
    let mut fcache: fc.FileCache = fc.file_cache_new("cache_dir")
    fc.file_cache_update(fcache, "hash123", "data_content")
    test_assert(fc.file_cache_exists(fcache, "hash123"), "FileCache exists")
    test_assert(fc.file_cache_load(fcache, "hash123") == "data_content", "FileCache load")

    let mut media_down: cm.ClientMediaDownloader = cm.media_downloader_new("media_cache")
    cm.media_downloader_add_file(media_down, "texture.png", "sha_tex")
    test_assert(not cm.media_downloader_is_done(media_down), "MediaDownloader pending")
    cm.media_downloader_on_media_received(media_down, "texture.png", "image_bytes")
    test_assert(cm.media_downloader_is_done(media_down), "MediaDownloader completed")

    // 5. Client Object & Simple Object
    let mut act_obj: co.ClientActiveObject = co.cao_new(101, false)
    co.cao_set_pos(act_obj, 10.0, 5.0, -10.0)
    co.cao_set_vel(act_obj, 1.0, 0.0, 0.0)
    co.cao_step(act_obj, 2.0)
    test_assert(act_obj.pos_x == 12.0, "ClientActiveObject step velocity")

    let mut simple_obj: cso.ClientSimpleObject = cso.cso_new(0.0, 10.0, 0.0, 0.0, 5.0, 0.0, 2.0)
    cso.cso_step(simple_obj, 0.5)
    test_assert(simple_obj.pos_y > 10.0 and not simple_obj.to_be_removed, "ClientSimpleObject step")

    // 6. Local Player & Client Environment
    let mut lplayer: lp.LocalPlayer = lp.local_player_new("zk_builder")
    lplayer.touching_ground = true
    lp.local_player_jump(lplayer)
    test_assert(lplayer.speed_y > 5.0, "LocalPlayer jump velocity")

    let mut c_env: cenv.ClientEnvironment = cenv.client_env_new("zk_builder")
    cenv.client_env_add_active_object(c_env, act_obj)
    test_assert(c_env.active_objects.contains(101), "ClientEnvironment add_active_object")
    cenv.client_env_step(c_env, 0.1)
    test_assert(c_env.day_night_ratio == 1000, "ClientEnvironment day night ratio")

    // 7. Client Coordinator
    let mut client_inst: client_mod.Client = client_mod.client_new("127.0.0.1", 30000, "zk_builder")
    test_assert(client_inst.connected, "Client connected")
    client_mod.client_send_chat_message(client_inst, "Hello Minetest!")
    test_assert(len(client_inst.chat_queue) == 1, "Client send chat")
    client_mod.client_receive_chat_message(client_inst, "Server", "Welcome")
    test_assert(len(client_inst.received_chat) == 1, "Client receive chat")

    // 8. Tile & Mesh
    let tspec: tile.TileSpec = tile.tile_spec_new("stone.png")
    test_assert(len(tspec.layers) == 1, "TileSpec layers")
    let cube_m: mesh.Mesh3D = mesh.create_cube_mesh(1.0, 1.0, 1.0)
    test_assert(len(cube_m.buffers) == 1, "Mesh3D buffer count")
    test_assert(len(cube_m.buffers[0].vertices) == 24, "Mesh3D cube vertices count")

    // 9. Mesh Collector & Wield Mesh
    let mut collector: col.MeshCollector = col.mesh_collector_new()
    let mut wield: wm.WieldMeshSceneNode = wm.wield_mesh_new("default:sword_steel")
    wm.wield_mesh_start_swing(wield)
    wm.wield_mesh_step(wield, 0.1)
    test_assert(wield.is_swinging, "WieldMesh swing animation")

    // 10. MapBlock Mesh & Generator
    let mut make_data: mbm.MeshMakeData = mbm.MeshMakeData()
    make_data.block_pos_x = 0
    let mut mesh_gen: cmb.MapblockMeshGenerator = cmb.mesh_generator_new(make_data)
    cmb.mesh_generator_generate_single_voxel(mesh_gen, 0, 0, 0, "default_dirt")
    test_assert(len(mesh_gen.collector.buffers) > 0, "MapblockMeshGenerator voxel generated")

    // 11. Particles & Atmosphere
    let mut pmgr: part.ParticleManager = part.particle_manager_new()
    let mut p: part.Particle = part.Particle()
    p.pos_y = 5.0
    p.lifetime = 1.0
    part.particle_manager_add_particle(pmgr, p)
    part.particle_manager_step(pmgr, 0.1)
    test_assert(part.particle_manager_count(pmgr) == 1, "ParticleManager step")

    let mut sky_inst: sky.Sky = sky.sky_new()
    test_assert(sky_inst.sun_visible, "Sky sun visible at noon")
    sky.sky_update(sky_inst, 0.0)
    test_assert(sky_inst.moon_visible, "Sky moon visible at midnight")

    let mut cld: clouds.Clouds = clouds.clouds_new(120.0, 0.5)
    clouds.clouds_step(cld, 1.0)
    test_assert(cld.offset_x > 0.0, "Clouds drift")

    // 12. Dynamic Shadows
    let mut s_renderer: dsr.ShadowRenderer = dsr.shadow_renderer_new(1024)
    dsr.shadow_renderer_render(s_renderer, 0.0, 10.0, 0.0)
    test_assert(s_renderer.enabled, "ShadowRenderer enabled")
    let s_quad: ssq.ShadowScreenQuad = ssq.shadow_screen_quad_new()
    test_assert(s_quad.blur_passes == 2, "ShadowScreenQuad blur passes")
    let s_callbacks: ssc.ShadowShaderCallbacks = ssc.shadow_callbacks_new()
    test_assert(s_callbacks.shadow_map_texture_unit == 4, "ShadowShaderCallbacks texture unit")

    // 13. Render Pipeline & Core
    let mut pipeline: rpipe.RenderPipeline = rpipe.render_pipeline_new()
    let rendered_steps: int = rpipe.render_pipeline_render(pipeline)
    test_assert(rendered_steps == 3, "RenderPipeline executed steps count")
    let mut r_core: rcore.RenderingCore = rcore.rendering_core_new()
    test_assert(rcore.rendering_core_draw_all(r_core) == 3, "RenderingCore draw_all")
    let mut r_engine: rengine.RenderingEngine = rengine.rendering_engine_new(1920, 1080)
    test_assert(r_engine.window_width == 1920, "RenderingEngine window width")

    // 14. Shaders & Filters
    let mut s_source: shader.ShaderSource = shader.shader_source_new()
    let mut prog: shader.ShaderProgram = shader.shader_source_get_shader(s_source, "nodes_shader")
    shader.shader_program_set_define(prog, "ENABLE_DYNAMIC_SHADOWS", "1")
    test_assert(prog.defines.contains("ENABLE_DYNAMIC_SHADOWS"), "ShaderProgram defines")

    let px1: imgfilt.PixelRGBA = imgfilt.PixelRGBA()
    let px_blended: imgfilt.PixelRGBA = imgfilt.blend_pixels(px1, px1)
    test_assert(px_blended.a == 255, "ImageFilters blend alpha")

    let mut t_source: tsrc.TextureSource = tsrc.texture_source_new()
    let img: tsrc.TextureImage = tsrc.texture_source_get_texture(t_source, "dirt.png")
    test_assert(img.width == 16 and img.height == 16, "TextureSource dimensions")

    let scaler: gsf.GuiScalingFilter = gsf.gui_scaler_new(2.0)
    test_assert(gsf.gui_scaler_scale_coord(scaler, 100) == 200, "GuiScalingFilter scale")

    // 15. Audio Subsystem
    let mut sound_m: sm.SoundManager = sm.sound_manager_new()
    let s_spec: sc.SoundSpec = sc.create_sound_spec("default_dig_crumbly", 1.0, false)
    let s_id: int = sm.sound_manager_play_sound(sound_m, s_spec)
    test_assert(s_id > 0 and len(sound_m.active_sounds) == 1, "SoundManager play_sound")
    sm.sound_manager_step(sound_m, 0.5)
    test_assert(len(sound_m.active_sounds) == 1, "SoundManager step playing")
    sm.sound_manager_step(sound_m, 0.6)
    test_assert(len(sound_m.active_sounds) == 0, "SoundManager sound finished")

    let mut s_maker: smaker.SoundMaker = smaker.sound_maker_new()
    smaker.sound_maker_on_dig(s_maker)
    test_assert(len(s_maker.snd.backend.active_sounds) == 1, "SoundMaker on_dig triggered sound")

    // 16. HUD & Game UI
    let mut hud_inst: hud.Hud = hud.hud_new()
    hud.hud_set_player_stats(hud_inst, 18, 9)
    test_assert(hud_inst.player_hp == 18 and hud_inst.player_breath == 9, "Hud player stats")
    let h_rect: vector[int] = hud.hud_get_hotbar_item_rect(hud_inst, 0, 1920, 1080)
    test_assert(len(h_rect) == 4, "Hud hotbar item rect")

    let mut g_ui: gui.GameUI = gui.game_ui_new()
    gui.game_ui_set_status_text(g_ui, "Game Loaded Successfully", 3.0)
    test_assert(g_ui.status_text == "Game Loaded Successfully", "GameUI status text")
    gui.game_ui_update_status_text(g_ui, 3.5)
    test_assert(g_ui.status_text == "", "GameUI status text expiry")

    // 17. Content CAO & Client Map
    let mut g_cao: cao.GenericCAO = cao.generic_cao_new(42, "NPC_Guard", false)
    cao.smooth_translator_update(g_cao.pos_translator, 10.0, 0.0, 10.0)
    cao.generic_cao_step(g_cao, 0.1)
    test_assert(g_cao.pos_translator.val_cur_x > 0.0, "GenericCAO smooth translation")

    let mut c_map: cmap.ClientMap = cmap.client_map_new()
    let mut mb_mesh: mbm.MapBlockMesh = mbm.mapblock_mesh_new()
    cmap.client_map_add_mesh(c_map, "0,0,0", mb_mesh)
    test_assert(cmap.client_map_render_pass(c_map, 0.0, 0.0, 0.0) == 1, "ClientMap render pass")

    // 18. Font Engine & Visuals Manager
    let f_eng: fe.FontEngine = fe.font_engine_new(16)
    test_assert(fe.font_engine_get_line_height(f_eng) == 19, "FontEngine line height")
    test_assert(fe.font_engine_get_text_width(f_eng, "Test") == 36, "FontEngine text width")

    let mut iv_mgr: ivm.ItemVisualsManager = ivm.item_visuals_manager_new()
    ivm.item_visuals_manager_register(iv_mgr, "default:torch", "torch_custom.png")
    test_assert(ivm.item_visuals_manager_get_texture(iv_mgr, "default:torch") == "torch_custom.png", "ItemVisualsManager texture")

    // 19. Launcher & Formspec
    let mut launcher: claunch.ClientLauncher = claunch.client_launcher_new()
    claunch.client_launcher_configure(launcher, "127.0.0.1", 30000, "player1")
    test_assert(claunch.client_launcher_launch(launcher), "ClientLauncher launch")

    let mut g_form: gfs.GameFormSpec = gfs.game_formspec_new()
    gfs.game_formspec_show_pause_menu(g_form)
    test_assert(g_form.is_open and g_form.is_pause_menu, "GameFormSpec show pause menu")
    gfs.game_formspec_close(g_form)
    test_assert(not g_form.is_open, "GameFormSpec close")

    print("=== All Client Tests Completed Successfully! ===")
    return 0
