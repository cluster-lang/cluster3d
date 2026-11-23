// Pure Cluster Pause Menu Scripting Coordinator
// Translated from Luanti src/script/scripting_pause_menu.h and scripting_pause_menu.cpp

struct PauseMenuScripting:
    is_open: bool = false
    selected_option: int = 0

fn pause_menu_scripting_new() -> PauseMenuScripting:
    let ps: PauseMenuScripting = PauseMenuScripting()
    return ps

fn pause_menu_scripting_open(&ps: PauseMenuScripting) -> void:
    ps.is_open = true

fn pause_menu_scripting_close(&ps: PauseMenuScripting) -> void:
    ps.is_open = false

fn pause_menu_scripting_select(&ps: PauseMenuScripting, opt: int) -> void:
    ps.selected_option = opt
