// Pure Cluster Game FormSpec Manager
// Translated from Luanti src/client/game_formspec.h and game_formspec.cpp

struct GameFormSpec:
    active_formspec: string = ""
    active_formname: string = ""
    is_open: bool = false
    is_pause_menu: bool = false

fn game_formspec_new() -> GameFormSpec:
    let gfs: GameFormSpec = GameFormSpec()
    return gfs

fn game_formspec_show_pause_menu(&gfs: GameFormSpec) -> void:
    gfs.active_formspec = "size[6,4]button[1,1;4,1;resume;Resume Game]button[1,2.5;4,1;quit;Exit to Menu]"
    gfs.active_formname = "pause_menu"
    gfs.is_open = true
    gfs.is_pause_menu = true

fn game_formspec_close(&gfs: GameFormSpec) -> void:
    gfs.active_formspec = ""
    gfs.active_formname = ""
    gfs.is_open = false
    gfs.is_pause_menu = false
