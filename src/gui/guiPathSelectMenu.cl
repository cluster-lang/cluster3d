// Luanti Pure Cluster Port
// guiPathSelectMenu: File and directory selection modal menu

struct GUIPathSelectMenu:
    x: int
    y: int
    w: int
    h: int
    current_path: string
    entries: vector[string]
    selected_index: int
    is_dir_only: bool
    is_open: bool

fn create_path_select_menu(x: int, y: int, w: int, h: int, initial_path: string, dir_only: bool) -> GUIPathSelectMenu:
    e: vector[string] := []
    return GUIPathSelectMenu(
        x: x,
        y: y,
        w: w,
        h: h,
        current_path: initial_path,
        entries: e,
        selected_index: -1,
        is_dir_only: dir_only,
        is_open: true
    )

fn path_select_set_entries(menu: mut GUIPathSelectMenu, entries: vector[string]):
    menu.entries = entries
    menu.selected_index = -1

fn path_select_choose(menu: mut GUIPathSelectMenu, index: int) -> string:
    if index >= 0 and index < len(menu.entries):
        menu.selected_index = index
        let sel: string = menu.entries[index]
        return sel
    return ""
