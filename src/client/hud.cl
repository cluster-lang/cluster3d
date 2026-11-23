// Pure Cluster Heads-Up Display (HUD) System
// Translated from Luanti src/client/hud.h and hud.cpp

struct HudElement:
    id: int = 0
    type_id: int = 0
    pos_x: float = 0.5
    pos_y: float = 0.5
    name: string = ""
    text: string = ""
    number: int = 0
    item: int = 0
    dir: int = 0
    scale_x: float = 1.0
    scale_y: float = 1.0

struct Hud:
    crosshair_enabled: bool = true
    crosshair_r: int = 255
    crosshair_g: int = 255
    crosshair_b: int = 255
    crosshair_a: int = 255
    hotbar_slots: int = 9
    selected_hotbar_slot: int = 0
    player_hp: int = 20
    player_breath: int = 10
    custom_elements: map[int, HudElement]

fn hud_new() -> Hud:
    let h: Hud = Hud()
    return h

fn hud_set_player_stats(&h: Hud, hp: int, breath: int) -> void:
    h.player_hp = hp
    h.player_breath = breath

fn hud_get_hotbar_item_rect(h: Hud, slot: int, screen_w: int, screen_h: int) -> vector[int]:
    let total_w: int = h.hotbar_slots * 48
    let start_x: int = (screen_w - total_w) / 2
    let y: int = screen_h - 64
    let x: int = start_x + slot * 48
    let rect: vector[int] = [x, y, 48, 48]
    return rect
