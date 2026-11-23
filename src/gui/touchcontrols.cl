// Luanti Pure Cluster Port
// touchcontrols: Mobile touchscreen input handler, virtual joystick and camera controls

import "gui/touchscreenlayout" as tlayout

fn approx_sqrt(val: float) -> float:
    if val <= 0.0:
        return 0.0
    let cur_x: float = val
    let cur_y: float = 1.0
    let i: int = 0
    while i < 8:
        cur_x = (cur_x + cur_y) / 2.0
        cur_y = val / cur_x
        i = i + 1
    return cur_x

struct VirtualJoystick:
    center_x: int
    center_y: int
    current_x: int
    current_y: int
    radius: int
    is_active: bool
    dir_x: float
    dir_y: float

struct TouchControls:
    layout: tlayout.ButtonLayout
    joystick: VirtualJoystick
    yaw_change: float
    pitch_change: float
    is_visible: bool
    screen_w: int
    screen_h: int

fn create_touch_controls(screen_w: int, screen_h: int) -> TouchControls:
    let js: VirtualJoystick = VirtualJoystick(
        center_x: 120,
        center_y: screen_h - 120,
        current_x: 120,
        current_y: screen_h - 120,
        radius: 64,
        is_active: false,
        dir_x: 0.0,
        dir_y: 0.0
    )
    return TouchControls(
        layout: tlayout.create_default_button_layout(),
        joystick: js,
        yaw_change: 0.0,
        pitch_change: 0.0,
        is_visible: true,
        screen_w: screen_w,
        screen_h: screen_h
    )

fn touch_controls_start_joystick(tc: mut TouchControls, px: int, py: int):
    tc.joystick.is_active = true
    tc.joystick.current_x = px
    tc.joystick.current_y = py
    let dx: float = float(px - tc.joystick.center_x)
    let dy: float = float(py - tc.joystick.center_y)
    let dist: float = approx_sqrt(dx * dx + dy * dy)
    if dist > float(tc.joystick.radius) and dist > 0.0:
        tc.joystick.dir_x = dx / dist
        tc.joystick.dir_y = dy / dist
    elif dist > 0.0:
        tc.joystick.dir_x = dx / float(tc.joystick.radius)
        tc.joystick.dir_y = dy / float(tc.joystick.radius)
    else:
        tc.joystick.dir_x = 0.0
        tc.joystick.dir_y = 0.0

fn touch_controls_stop_joystick(tc: mut TouchControls):
    tc.joystick.is_active = false
    tc.joystick.current_x = tc.joystick.center_x
    tc.joystick.current_y = tc.joystick.center_y
    tc.joystick.dir_x = 0.0
    tc.joystick.dir_y = 0.0

fn touch_controls_drag_camera(tc: mut TouchControls, dx: float, dy: float, sens: float):
    tc.yaw_change = tc.yaw_change + dx * sens
    tc.pitch_change = tc.pitch_change + dy * sens

fn touch_controls_consume_camera(tc: mut TouchControls) -> vector[float]:
    res: vector[float] := [tc.yaw_change, tc.pitch_change]
    tc.yaw_change = 0.0
    tc.pitch_change = 0.0
    return res

fn touch_controls_set_visible(tc: mut TouchControls, vis: bool):
    tc.is_visible = vis
