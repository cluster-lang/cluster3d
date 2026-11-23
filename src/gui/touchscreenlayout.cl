// Luanti Pure Cluster Port
// touchscreenlayout: Touchscreen button IDs, layout positions and configuration

const TOUCH_BTN_DIG: int = 0
const TOUCH_BTN_PLACE: int = 1
const TOUCH_BTN_JUMP: int = 2
const TOUCH_BTN_SNEAK: int = 3
const TOUCH_BTN_ZOOM: int = 4
const TOUCH_BTN_AUX1: int = 5
const TOUCH_BTN_OVERFLOW: int = 6
const TOUCH_BTN_CHAT: int = 7
const TOUCH_BTN_INVENTORY: int = 8
const TOUCH_BTN_DROP: int = 9
const TOUCH_BTN_EXIT: int = 10
const TOUCH_BTN_FLY: int = 11
const TOUCH_BTN_FAST: int = 12
const TOUCH_BTN_NOCLIP: int = 13
const TOUCH_BTN_DEBUG: int = 14
const TOUCH_BTN_CAMERA: int = 15
const TOUCH_BTN_JOYSTICK: int = 16
const TOUCH_BTN_COUNT: int = 17

struct ButtonMeta:
    pos_pct_x: float
    pos_pct_y: float
    offset_x: float
    offset_y: float

fn calculate_button_pixel_center(meta: ButtonMeta, screen_w: int, screen_h: int, button_size: int) -> vector[int]:
    let base_x: int = int(float(screen_w) * meta.pos_pct_x)
    let base_y: int = int(float(screen_h) * meta.pos_pct_y)
    let px: int = base_x + int(meta.offset_x * float(button_size))
    let py: int = base_y + int(meta.offset_y * float(button_size))
    res: vector[int] := [px, py]
    return res

struct ButtonLayout:
    buttons: map[string, ButtonMeta]

fn create_default_button_layout() -> ButtonLayout:
    d: map[string, ButtonMeta] := {}
    // Jump button: bottom right
    d[str(TOUCH_BTN_JUMP)] = ButtonMeta(pos_pct_x: 1.0, pos_pct_y: 1.0, offset_x: -1.5, offset_y: -1.5)
    // Sneak button
    d[str(TOUCH_BTN_SNEAK)] = ButtonMeta(pos_pct_x: 1.0, pos_pct_y: 1.0, offset_x: -0.5, offset_y: -1.5)
    // Dig
    d[str(TOUCH_BTN_DIG)] = ButtonMeta(pos_pct_x: 1.0, pos_pct_y: 0.5, offset_x: -1.0, offset_y: 0.0)
    // Place
    d[str(TOUCH_BTN_PLACE)] = ButtonMeta(pos_pct_x: 1.0, pos_pct_y: 0.5, offset_x: -2.0, offset_y: 0.0)
    // Inventory: top right
    d[str(TOUCH_BTN_INVENTORY)] = ButtonMeta(pos_pct_x: 1.0, pos_pct_y: 0.0, offset_x: -1.0, offset_y: 1.0)
    // Chat: top left
    d[str(TOUCH_BTN_CHAT)] = ButtonMeta(pos_pct_x: 0.0, pos_pct_y: 0.0, offset_x: 1.0, offset_y: 1.0)
    return ButtonLayout(buttons: d)

fn button_layout_set(layout: mut ButtonLayout, btn_id: int, meta: ButtonMeta):
    layout.buttons[str(btn_id)] = meta

fn button_layout_has(layout: ButtonLayout, btn_id: int) -> bool:
    return str(btn_id) in layout.buttons
