// Luanti Pure Cluster Port
// guiEngine: Main menu coordinator, scripting interface and visual presentation

import "gui/guiFormSpecMenu" as fs_menu
import "gui/guiMainMenu" as main_menu

struct GUIEngine:
    menu_data: main_menu.MainMenuData
    current_formspec: fs_menu.FormSpec
    script_dir: string
    take_screenshot: bool
    cloud_density: float
    is_running: bool

fn create_gui_engine(script_dir: string) -> GUIEngine:
    return GUIEngine(
        menu_data: main_menu.create_main_menu_data(),
        current_formspec: fs_menu.create_empty_formspec("main"),
        script_dir: script_dir,
        take_screenshot: false,
        cloud_density: 0.4,
        is_running: true
    )

fn gui_engine_set_formspec(eng: mut GUIEngine, form_str: string):
    eng.current_formspec = fs_menu.parse_formspec("main", form_str)

fn gui_engine_step(eng: mut GUIEngine, dt: float):
    if not eng.is_running:
        return
    // Process formspec if submitted
    if eng.current_formspec.submitted:
        eng.is_running = false

fn gui_engine_stop(eng: mut GUIEngine):
    eng.is_running = false
