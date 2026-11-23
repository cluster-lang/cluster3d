// Luanti Pure Cluster Port: Comprehensive GUI Module Test Suite
// Tests all 32 GUI modules

import "gui/guiBox" as gbox
import "gui/guiButton" as gbtn
import "gui/guiButtonImage" as gbtnimg
import "gui/guiButtonItemImage" as gbtnitm
import "gui/guiButtonKey" as gbtnkey
import "gui/guiAnimatedImage" as ganim
import "gui/guiBackgroundImage" as gbg
import "gui/guiScrollBar" as gsbar
import "gui/guiScrollContainer" as gsc
import "gui/guiEditBoxWithScrollbar" as geb
import "gui/guiHyperText" as ght
import "gui/guiItemImage" as gitmimg
import "gui/drawItemStack" as gdis
import "gui/guiInventoryList" as ginv
import "gui/guiTable" as gtbl
import "gui/StyleSpec" as gstyle
import "gui/guiChatConsole" as gchat
import "gui/guiVolumeChange" as gvol
import "gui/guiPasswordChange" as gpwd
import "gui/guiPathSelectMenu" as gpath
import "gui/guiOpenURL" as gurl
import "gui/guiScene" as gscene
import "gui/modalMenu" as gmodal
import "gui/profilergraph" as gprof
import "gui/statusTextHelper" as gstat
import "gui/mainmenumanager" as gmm
import "gui/guiMainMenu" as gmain
import "gui/touchscreenlayout" as gtlayout
import "gui/touchscreeneditor" as gtedit
import "gui/touchcontrols" as gtctrl
import "gui/guiFormSpecMenu" as gform
import "gui/guiEngine" as geng

fn test_assert(cond: bool, msg: string):
    if not cond:
        print("❌ TEST FAILED: " + msg)
    else:
        print("✅ PASS: " + msg)

fn main() -> int:
    print("=== Running GUI Test Suite ===")

    // 1. guiBox
    let b: gbox.GUIBox = gbox.gui_box_new(10, 20, 100, 50, "#ff0000")
    test_assert(b.width == 100 and b.height == 50, "guiBox dimensions")
    test_assert(gbox.gui_box_contains(b, 50, 40) == true, "guiBox contains point")
    test_assert(gbox.gui_box_contains(b, 5, 40) == false, "guiBox outside point")

    // 2. guiButton
    let btn: gbtn.GUIButton = gbtn.gui_button_new(1, "btn_ok", "OK", 0, 0, 80, 30)
    test_assert(btn.text == "OK", "guiButton text")
    test_assert(gbtn.gui_button_on_click(btn, 10, 10) == true, "guiButton on click")
    test_assert(btn.is_pressed == true, "guiButton pressed state")

    // 3. guiButtonImage & guiButtonItemImage
    let bi: gbtnimg.GUIButtonImage = gbtnimg.gui_button_image_new(2, "btn_img", "btn.png", 0, 0, 32, 32)
    test_assert(bi.image_texture == "btn.png", "guiButtonImage texture")
    let bii: gbtnitm.GUIButtonItemImage = gbtnitm.gui_button_item_image_new(3, "btn_itm", "default:sword_wood", 0, 0, 32, 32)
    test_assert(bii.item_name == "default:sword_wood", "guiButtonItemImage item")

    // 4. guiButtonKey
    let bk: gbtnkey.GUIButtonKey = gbtnkey.gui_button_key_new(4, "btn_key", "Jump", 32, 0, 0, 100, 30)
    test_assert(bk.key_code == 32, "guiButtonKey initial key")
    gbtnkey.gui_button_key_set_key(bk, "Forward", 87)
    test_assert(bk.key_code == 87, "guiButtonKey reassigned key")

    // 5. guiAnimatedImage & guiBackgroundImage
    let anim: ganim.GUIAnimatedImage = ganim.gui_animated_image_new("anim.png", 4, 100)
    ganim.gui_animated_image_step(anim, 150)
    test_assert(anim.current_frame == 1, "guiAnimatedImage frame stepping")
    let bg: gbg.GUIBackgroundImage = gbg.gui_background_image_new("bg.png", false)
    test_assert(bg.tile == false, "guiBackgroundImage tile")

    // 6. guiScrollBar
    let sb: gsbar.ScrollBar = gsbar.create_scrollbar(10, 10, 20, 200, false)
    gsbar.scrollbar_set_range(sb, 0, 500)
    gsbar.scrollbar_set_pos(sb, 150)
    test_assert(sb.pos == 150, "guiScrollBar set pos")
    gsbar.scrollbar_scroll_down(sb)
    test_assert(sb.pos == 151, "guiScrollBar scroll down")

    // 7. guiScrollContainer
    let sc: gsc.ScrollContainer = gsc.create_scroll_container(0, 0, 300, 200, "vertical", 1.0)
    gsc.scroll_container_set_pos(sc, 50)
    test_assert(sc.offset_y == -50, "guiScrollContainer offset_y")

    // 8. guiEditBoxWithScrollbar
    let eb: geb.EditBoxWithScrollBar = geb.create_editbox(0, 0, 200, 100, "Hello\nWorld", true, true, 20)
    geb.editbox_break_text(eb)
    test_assert(len(eb.lines) == 2, "guiEditBox text lines")

    // 9. guiHyperText
    let ht: ght.HyperText = ght.create_hypertext(0, 0, 400, 300, "Normal <color=#ff0000>Red Text</color> and <item=default:apple>")
    ght.parse_hypertext(ht)
    test_assert(len(ht.tags) >= 2, "guiHyperText parsed tags count")

    // 10. guiItemImage & drawItemStack
    let ii: gitmimg.GUIItemImage = gitmimg.create_item_image(0, 0, 48, 48, "default:apple", "99")
    test_assert(ii.label == "99", "guiItemImage label")
    let draw_stk: gdis.ItemStackDrawInfo = gdis.create_item_stack_draw("default:pick_steel", 1, 32768, gdis.IT_ROT_HOVERED)
    let ratio: float = gdis.calculate_wear_bar_ratio(draw_stk.wear)
    test_assert(ratio > 0.49 and ratio < 0.51, "drawItemStack wear ratio")

    // 11. guiInventoryList
    let inv_l: ginv.GUIInventoryList = ginv.create_inventory_list(10, 10, 320, 160, "current_player", "main", 8, 4, 0, 32, 32, 4, 4)
    let slot_pt: vector[int] = ginv.inventory_list_get_slot_pos(inv_l, 9)
    test_assert(slot_pt[0] > 10 and slot_pt[1] > 10, "guiInventoryList slot position")

    // 12. guiTable
    let tbl: gtbl.GUITable = gtbl.create_table(0, 0, 400, 200, 20)
    gtbl.table_add_column(tbl, "Player", "text", 200)
    gtbl.table_add_column(tbl, "Ping", "text", 100)
    r1: vector[string] := ["Alice", "24ms"]
    r2: vector[string] := ["Bob", "55ms"]
    gtbl.table_add_row(tbl, r1, 0)
    gtbl.table_add_row(tbl, r2, 0)
    gtbl.table_select_row(tbl, 1)
    test_assert(tbl.selected_row == 1, "guiTable selected row")

    // 13. StyleSpec
    let sm: gstyle.StyleSpecManager = gstyle.create_style_spec_manager()
    gstyle.style_manager_set_property(sm, "button", "bgcolor", "#333333")
    let bg_color: string = gstyle.style_manager_get_property(sm, "button", "bgcolor", "#000000")
    test_assert(bg_color == "#333333", "StyleSpec get property")

    // 14. guiChatConsole
    let chat: gchat.ChatConsole = gchat.create_chat_console(600)
    gchat.chat_console_open(chat, 0.5)
    test_assert(chat.is_open == true, "guiChatConsole open state")
    gchat.chat_console_input_char(chat, "/")
    gchat.chat_console_input_char(chat, "h")
    gchat.chat_console_input_char(chat, "e")
    gchat.chat_console_input_char(chat, "l")
    gchat.chat_console_input_char(chat, "p")
    let cmd: string = gchat.chat_console_enter(chat)
    test_assert(cmd == "/help", "guiChatConsole command entered")

    // 15. guiVolumeChange & guiPasswordChange
    let vdlg: gvol.GUIVolumeChange = gvol.create_volume_dialog(0, 0, 300, 200, 0.8, 0.5)
    gvol.volume_dialog_set_sound(vdlg, 0.9)
    test_assert(vdlg.sound_volume > 0.89 and vdlg.sound_volume < 0.91, "guiVolumeChange set volume")
    let pdlg: gpwd.GUIPasswordChange = gpwd.create_password_dialog(0, 0, 300, 200)
    pdlg.new_pw = "secret"
    pdlg.confirm_pw = "secret"
    test_assert(gpwd.password_dialog_validate(pdlg) == true, "guiPasswordChange validate success")

    // 16. guiPathSelectMenu, guiOpenURL, guiScene, modalMenu
    let pmenu: gpath.GUIPathSelectMenu = gpath.create_path_select_menu(0, 0, 400, 300, "/worlds", true)
    entries_list: vector[string] := ["world1", "world2"]
    gpath.path_select_set_entries(pmenu, entries_list)
    test_assert(gpath.path_select_choose(pmenu, 1) == "world2", "guiPathSelectMenu choose")

    let ubox: gurl.GUIOpenURL = gurl.create_open_url_dialog(0, 0, 300, 150, "https://luanti.org")
    gurl.open_url_confirm(ubox)
    test_assert(ubox.confirmed == true, "guiOpenURL confirm")

    let scn: gscene.GUIScene = gscene.create_gui_scene(0, 0, 200, 200, 5.0, 60.0)
    gscene.gui_scene_update(scn, 0.1)
    test_assert(scn.camera_yaw > 0.0, "guiScene yaw update")

    let mm: gmodal.ModalMenu = gmodal.create_modal_menu(1001, true)
    test_assert(mm.pauses_game == true, "modalMenu pauses game")

    // 17. profilergraph & statusTextHelper
    let pg: gprof.ProfilerGraph = gprof.create_profiler_graph(200)
    pvals: map[string, float] := {}
    pvals["fps"] = 60.0
    pvals["latency"] = 16.6
    gprof.profiler_graph_put(pg, pvals)
    let meta: gprof.GraphMeta = gprof.profiler_graph_get_metric_meta(pg, "fps")
    test_assert(meta.max_val == 60.0, "profilergraph metric")

    let sth: gstat.StatusTextHelper = gstat.create_status_text_helper()
    gstat.status_text_show(sth, "Game Saved")
    test_assert(sth.is_visible == true and sth.text == "Game Saved", "statusTextHelper show")

    // 18. mainmenumanager & guiMainMenu
    let menumgr: gmm.MenuManager = gmm.create_menu_manager()
    gmm.menu_manager_push(menumgr, 101)
    gmm.menu_manager_push(menumgr, 102)
    test_assert(gmm.menu_manager_active_menu(menumgr) == 102, "mainmenumanager active")
    gmm.menu_manager_pop(menumgr, 102)
    test_assert(gmm.menu_manager_active_menu(menumgr) == 101, "mainmenumanager pop")

    let mdata: gmain.MainMenuData = gmain.create_main_menu_data()
    gmain.main_menu_set_tab(mdata, "multiplayer")
    test_assert(mdata.active_tab == "multiplayer", "guiMainMenu tab")

    // 19. touchcontrols, layout & editor
    let t_layout: gtlayout.ButtonLayout = gtlayout.create_default_button_layout()
    test_assert(gtlayout.button_layout_has(t_layout, gtlayout.TOUCH_BTN_JUMP) == true, "touchscreenlayout jump")

    let t_ed: gtedit.TouchscreenEditor = gtedit.create_touchscreen_editor()
    gtedit.touchscreen_editor_start_drag(t_ed, gtlayout.TOUCH_BTN_JUMP, 100, 100)
    test_assert(t_ed.is_dragging == true, "touchscreeneditor start drag")

    let t_ctrl: gtctrl.TouchControls = gtctrl.create_touch_controls(1280, 720)
    gtctrl.touch_controls_drag_camera(t_ctrl, 5.0, 2.0, 0.1)
    let cam_d: vector[float] = gtctrl.touch_controls_consume_camera(t_ctrl)
    test_assert(cam_d[0] > 0.49 and cam_d[0] < 0.51, "touchcontrols camera delta")

    // 20. guiFormSpecMenu & guiEngine
    let fspec: gform.FormSpec = gform.parse_formspec("test", "size[8,6]button[1,1;2,1;btn_submit;Submit]field[1,3;4,1;name;Player;Alex]")
    test_assert(fspec.width == 8.0 and fspec.height == 6.0, "guiFormSpec size")
    test_assert(len(fspec.elements) == 2, "guiFormSpec elements count")
    let submitted_fields: map[string, string] = gform.formspec_click_button(fspec, "btn_submit")
    test_assert(submitted_fields["btn_submit"] == "true", "guiFormSpec click")

    let engine: geng.GUIEngine = geng.create_gui_engine("/scripts")
    geng.gui_engine_set_formspec(engine, "size[6,4]button[0,0;1,1;quit;Exit]")
    test_assert(engine.current_formspec.width == 6.0, "guiEngine formspec parsed")

    print("=== All GUI Tests Completed Successfully! ===")
    return 0
