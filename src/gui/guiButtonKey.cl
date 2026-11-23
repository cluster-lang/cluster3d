// Luanti / Minetest Keybind Button in Pure Cluster Language (.cl)

import "gui/guiButton" as btn

struct GUIButtonKey:
    base_btn: btn::GUIButton
    key_name: string
    key_code: int
    is_listening: bool

fn gui_button_key_new(id: int, name: string, key_name: string, key_code: int, x: int, y: int, w: int, h: int) -> GUIButtonKey:
    b := btn::gui_button_new(id, name, key_name, x, y, w, h)
    return GUIButtonKey(
        base_btn: b,
        key_name: key_name,
        key_code: key_code,
        is_listening: false
    )

fn gui_button_key_set_key(bk: mut GUIButtonKey, key_name: string, key_code: int):
    bk.key_name = key_name
    bk.key_code = key_code
    bk.base_btn.text = key_name
    bk.is_listening = false
