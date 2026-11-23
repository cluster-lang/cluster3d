// Luanti / Minetest GUI Box / Rectangle Widget in Pure Cluster Language (.cl)

struct GUIBox:
    x: int
    y: int
    width: int
    height: int
    color_hex: string
    visible: bool

fn gui_box_new(x: int, y: int, w: int, h: int, color_hex: string) -> GUIBox:
    return GUIBox(
        x: x,
        y: y,
        width: w,
        height: h,
        color_hex: color_hex,
        visible: true
    )

fn gui_box_contains(b: GUIBox, px: int, py: int) -> bool:
    return px >= b.x and px < (b.x + b.width) and py >= b.y and py < (b.y + b.height)
