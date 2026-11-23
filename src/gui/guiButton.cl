// Luanti / Minetest GUI Button in Pure Cluster Language (.cl)

struct GUIButton:
    id: int
    name: string
    text: string
    x: int
    y: int
    width: int
    height: int
    is_pressed: bool
    is_hovered: bool
    is_enabled: bool

fn gui_button_new(id: int, name: string, text: string, x: int, y: int, w: int, h: int) -> GUIButton:
    return GUIButton(
        id: id,
        name: name,
        text: text,
        x: x,
        y: y,
        width: w,
        height: h,
        is_pressed: false,
        is_hovered: false,
        is_enabled: true
    )

fn gui_button_contains(b: GUIButton, px: int, py: int) -> bool:
    return px >= b.x and px < (b.x + b.width) and py >= b.y and py < (b.y + b.height)

fn gui_button_on_click(b: mut GUIButton, px: int, py: int) -> bool:
    if b.is_enabled and gui_button_contains(b, px, py):
        b.is_pressed = true
        return true
    return false
