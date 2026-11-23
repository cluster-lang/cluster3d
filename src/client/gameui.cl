// Pure Cluster Core Game UI State
// Translated from Luanti src/client/gameui.h and gameui.cpp

struct GameUIFlags:
    show_chat: bool = true
    show_hud: bool = true
    show_minimal_debug: bool = false
    show_basic_debug: bool = false
    show_profiler_graph: bool = false

struct GameUI:
    flags: GameUIFlags = GameUIFlags()
    status_text: string = ""
    status_timer: float = 0.0
    debug_text: string = ""
    chat_entries: vector[string]

fn game_ui_new() -> GameUI:
    let gui: GameUI = GameUI()
    return gui

fn game_ui_set_status_text(&gui: GameUI, text: string, duration: float) -> void:
    gui.status_text = text
    gui.status_timer = duration

fn game_ui_update_status_text(&gui: GameUI, dtime: float) -> void:
    if gui.status_timer > 0.0:
        gui.status_timer = gui.status_timer - dtime
        if gui.status_timer <= 0.0:
            gui.status_text = ""
