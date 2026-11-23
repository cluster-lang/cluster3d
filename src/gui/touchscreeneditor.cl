// Luanti Pure Cluster Port
// touchscreeneditor: Interactive editor for touchscreen controls and layout repositioning

import "gui/touchscreenlayout" as tlayout

const EDITOR_MODE_DEFAULT: int = 0
const EDITOR_MODE_DRAGGING: int = 1
const EDITOR_MODE_ADD: int = 2

struct TouchscreenEditor:
    layout: tlayout.ButtonLayout
    mode: int
    selected_btn: int
    is_dragging: bool
    drag_start_x: int
    drag_start_y: int
    is_open: bool

fn create_touchscreen_editor() -> TouchscreenEditor:
    return TouchscreenEditor(
        layout: tlayout.create_default_button_layout(),
        mode: EDITOR_MODE_DEFAULT,
        selected_btn: -1,
        is_dragging: false,
        drag_start_x: 0,
        drag_start_y: 0,
        is_open: true
    )

fn touchscreen_editor_start_drag(ed: mut TouchscreenEditor, btn_id: int, mx: int, my: int):
    if tlayout.button_layout_has(ed.layout, btn_id):
        ed.selected_btn = btn_id
        ed.mode = EDITOR_MODE_DRAGGING
        ed.is_dragging = true
        ed.drag_start_x = mx
        ed.drag_start_y = my

fn touchscreen_editor_update_drag(ed: mut TouchscreenEditor, mx: int, my: int, screen_w: int, screen_h: int):
    if not ed.is_dragging or ed.selected_btn == -1:
        return
    let new_pct_x: float = float(mx) / float(screen_w)
    let new_pct_y: float = float(my) / float(screen_h)
    let meta: tlayout.ButtonMeta = tlayout.ButtonMeta(
        pos_pct_x: new_pct_x,
        pos_pct_y: new_pct_y,
        offset_x: 0.0,
        offset_y: 0.0
    )
    tlayout.button_layout_set(ed.layout, ed.selected_btn, meta)

fn touchscreen_editor_end_drag(ed: mut TouchscreenEditor):
    ed.is_dragging = false
    ed.mode = EDITOR_MODE_DEFAULT
    ed.selected_btn = -1
