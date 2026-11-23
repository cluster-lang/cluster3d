// Pure Cluster MainMenu Scripting Coordinator
// Translated from Luanti src/script/scripting_mainmenu.h and scripting_mainmenu.cpp

struct MainMenuScripting:
    is_initialized: bool = false
    active_dialog: string = ""
    world_selection: int = 0
    formspec_submitted: bool = false

fn mainmenu_scripting_new() -> MainMenuScripting:
    let mut ms: MainMenuScripting = MainMenuScripting()
    ms.is_initialized = true
    return ms

fn mainmenu_scripting_set_dialog(&ms: MainMenuScripting, dialog_name: string) -> void:
    ms.active_dialog = dialog_name

fn mainmenu_scripting_select_world(&ms: MainMenuScripting, index: int) -> void:
    ms.world_selection = index

fn mainmenu_scripting_submit_formspec(&ms: MainMenuScripting, formname: string, fields: string) -> void:
    ms.formspec_submitted = true
