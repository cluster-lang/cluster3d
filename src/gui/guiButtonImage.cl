// Luanti / Minetest Image Button in Pure Cluster Language (.cl)

import "gui/guiButton" as btn

struct GUIButtonImage:
    base_btn: btn::GUIButton
    image_texture: string
    hover_texture: string
    pressed_texture: string

fn gui_button_image_new(id: int, name: string, tex: string, x: int, y: int, w: int, h: int) -> GUIButtonImage:
    b := btn::gui_button_new(id, name, "", x, y, w, h)
    return GUIButtonImage(
        base_btn: b,
        image_texture: tex,
        hover_texture: tex,
        pressed_texture: tex
    )
