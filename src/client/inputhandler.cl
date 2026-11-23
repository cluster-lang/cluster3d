// Pure Cluster Client Input Handler
// Translated from Luanti src/client/inputhandler.h

import "keycode" as kc

struct InputHandler:
    key_down: map[int, bool]
    key_pressed: map[int, bool]
    key_released: map[int, bool]
    axis_values: map[int, float]
    mouse_pos_x: float = 0.0
    mouse_pos_y: float = 0.0
    mouse_delta_x: float = 0.0
    mouse_delta_y: float = 0.0
    left_click: bool = false
    right_click: bool = false

fn input_handler_new() -> InputHandler:
    let ih: InputHandler = InputHandler()
    return ih

fn input_handler_set_key_down(&ih: InputHandler, key: int, down: bool) -> void:
    let prev: bool = false
    if ih.key_down.contains(key):
        prev = ih.key_down[key]
    if down and not prev:
        ih.key_pressed[key] = true
    if not down and prev:
        ih.key_released[key] = true
    ih.key_down[key] = down

fn input_handler_is_key_down(ih: InputHandler, key: int) -> bool:
    if ih.key_down.contains(key):
        return ih.key_down[key]
    return false

fn input_handler_was_key_pressed(ih: InputHandler, key: int) -> bool:
    if ih.key_pressed.contains(key):
        return ih.key_pressed[key]
    return false

fn input_handler_was_key_released(ih: InputHandler, key: int) -> bool:
    if ih.key_released.contains(key):
        return ih.key_released[key]
    return false

fn input_handler_clear_events(&ih: InputHandler) -> void:
    ih.key_pressed.clear()
    ih.key_released.clear()
    ih.mouse_delta_x = 0.0
    ih.mouse_delta_y = 0.0
    ih.left_click = false
    ih.right_click = false

fn input_handler_update_mouse(&ih: InputHandler, new_x: float, new_y: float) -> void:
    ih.mouse_delta_x = new_x - ih.mouse_pos_x
    ih.mouse_delta_y = new_y - ih.mouse_pos_y
    ih.mouse_pos_x = new_x
    ih.mouse_pos_y = new_y
