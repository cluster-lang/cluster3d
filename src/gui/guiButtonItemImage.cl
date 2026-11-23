// Luanti / Minetest 3D Item Icon Button in Pure Cluster Language (.cl)

import "gui/guiButton" as btn

struct GUIButtonItemImage:
    base_btn: btn::GUIButton
    item_name: string

fn gui_button_item_image_new(id: int, name: string, item: string, x: int, y: int, w: int, h: int) -> GUIButtonItemImage:
    b := btn::gui_button_new(id, name, "", x, y, w, h)
    return GUIButtonItemImage(base_btn: b, item_name: item)
