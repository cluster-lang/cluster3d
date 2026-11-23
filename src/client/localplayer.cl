// Pure Cluster Local Player
// Translated from Luanti src/client/localplayer.h

struct PlayerSettings:
    free_move: bool = false
    pitch_move: bool = false
    fast_move: bool = false
    continuous_forward: bool = false
    noclip: bool = false
    autojump: bool = false

struct LocalPlayer:
    name: string = ""
    hp: int = 20
    breath: int = 10
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    speed_x: float = 0.0
    speed_y: float = 0.0
    speed_z: float = 0.0
    pitch: float = 0.0
    yaw: float = 0.0
    eye_offset_y: float = 1.625
    touching_ground: bool = false
    in_liquid: bool = false
    is_climbing: bool = false
    selected_hotbar_slot: int = 0
    settings: PlayerSettings = PlayerSettings()

fn local_player_new(name: string) -> LocalPlayer:
    let lp: LocalPlayer = LocalPlayer()
    lp.name = name
    return lp

fn local_player_apply_movement(&lp: LocalPlayer, dtime: float) -> void:
    if lp.settings.noclip:
        lp.pos_x = lp.pos_x + lp.speed_x * dtime
        lp.pos_y = lp.pos_y + lp.speed_y * dtime
        lp.pos_z = lp.pos_z + lp.speed_z * dtime
    else:
        if not lp.touching_ground and not lp.in_liquid:
            lp.speed_y = lp.speed_y - 9.81 * dtime
        lp.pos_x = lp.pos_x + lp.speed_x * dtime
        lp.pos_y = lp.pos_y + lp.speed_y * dtime
        lp.pos_z = lp.pos_z + lp.speed_z * dtime

fn local_player_jump(&lp: LocalPlayer) -> void:
    if lp.touching_ground or lp.settings.free_move:
        lp.speed_y = 6.5
        lp.touching_ground = false

fn local_player_select_hotbar(&lp: LocalPlayer, slot: int) -> void:
    if slot >= 0 and slot < 9:
        lp.selected_hotbar_slot = slot
