// Pure Cluster Client Event System
// Translated from Luanti src/client/clientevent.h

const CE_NONE: int = 0
const CE_PLAYER_DAMAGE: int = 1
const CE_PLAYER_FORCE_MOVE: int = 2
const CE_DEATHSCREEN_LEGACY: int = 3
const CE_SHOW_FORMSPEC: int = 4
const CE_SHOW_CSM_FORMSPEC: int = 5
const CE_SHOW_PAUSE_MENU_FORMSPEC: int = 6
const CE_SPAWN_PARTICLE: int = 7
const CE_ADD_PARTICLESPAWNER: int = 8
const CE_DELETE_PARTICLESPAWNER: int = 9
const CE_HUDADD: int = 10
const CE_HUDRM: int = 11
const CE_HUDCHANGE: int = 12
const CE_SET_SKY: int = 13
const CE_SET_SUN: int = 14
const CE_SET_MOON: int = 15
const CE_SET_STARS: int = 16
const CE_OVERRIDE_DAY_NIGHT_RATIO: int = 17
const CE_CLOUD_PARAMS: int = 18
const CE_UPDATE_CAMERA: int = 19

struct ClientEventHudAdd:
    server_id: int = 0
    type_id: int = 0
    pos_x: float = 0.0
    pos_y: float = 0.0
    scale_x: float = 1.0
    scale_y: float = 1.0
    name: string = ""
    text: string = ""
    text2: string = ""
    number: int = 0
    item: int = 0
    dir: int = 0
    style: int = 0
    align_x: float = 0.0
    align_y: float = 0.0
    offset_x: float = 0.0
    offset_y: float = 0.0
    world_pos_x: float = 0.0
    world_pos_y: float = 0.0
    world_pos_z: float = 0.0
    size_x: float = 0.0
    size_y: float = 0.0
    z_index: int = 0
    hideable: bool = true

struct ClientEventHudChange:
    id: int = 0
    stat: int = 0
    v2_x: float = 0.0
    v2_y: float = 0.0
    sdata: string = ""
    event_data: int = 0
    v3_x: float = 0.0
    v3_y: float = 0.0
    v3_z: float = 0.0

struct ClientEvent:
    event_type: int = 0
    damage_amount: int = 0
    damage_effect: bool = false
    pitch: float = 0.0
    yaw: float = 0.0
    formspec_str: string = ""
    formname: string = ""
    spawner_id: int = 0
    spawner_attached_id: int = 0
    hud_id: int = 0
    hud_data: ClientEventHudAdd = ClientEventHudAdd()
    hud_change: ClientEventHudChange = ClientEventHudChange()
    day_night_ratio: float = 1.0
    day_night_override: bool = false

fn create_damage_event(amount: int, effect: bool) -> ClientEvent:
    let ev: ClientEvent = ClientEvent()
    ev.event_type = CE_PLAYER_DAMAGE
    ev.damage_amount = amount
    ev.damage_effect = effect
    return ev

fn create_force_move_event(pitch: float, yaw: float) -> ClientEvent:
    let ev: ClientEvent = ClientEvent()
    ev.event_type = CE_PLAYER_FORCE_MOVE
    ev.pitch = pitch
    ev.yaw = yaw
    return ev

fn create_formspec_event(formspec: string, name: string) -> ClientEvent:
    let ev: ClientEvent = ClientEvent()
    ev.event_type = CE_SHOW_FORMSPEC
    ev.formspec_str = formspec
    ev.formname = name
    return ev

fn create_hud_rm_event(hud_id: int) -> ClientEvent:
    let ev: ClientEvent = ClientEvent()
    ev.event_type = CE_HUDRM
    ev.hud_id = hud_id
    return ev
