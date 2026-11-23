// Pure Cluster KeyCode and KeyPress Representation
// Translated from Luanti src/client/keycode.h and keys.h

const KEY_FORWARD: int = 0
const KEY_BACKWARD: int = 1
const KEY_LEFT: int = 2
const KEY_RIGHT: int = 3
const KEY_JUMP: int = 4
const KEY_AUX1: int = 5
const KEY_SNEAK: int = 6
const KEY_AUTOFORWARD: int = 7
const KEY_DIG: int = 8
const KEY_PLACE: int = 9
const KEY_ESC: int = 10
const KEY_DROP: int = 11
const KEY_INVENTORY: int = 12
const KEY_CHAT: int = 13
const KEY_CMD: int = 14
const KEY_CONSOLE: int = 15
const KEY_NOCLIP: int = 16
const KEY_FASTMOVE: int = 17
const KEY_FREEMOVE: int = 18
const KEY_PITCHMOVE: int = 19
const KEY_HOTBAR_PREV: int = 20
const KEY_HOTBAR_NEXT: int = 21
const KEY_MUTE: int = 22
const KEY_INC_VOLUME: int = 23
const KEY_DEC_VOLUME: int = 24
const KEY_CINEMATIC: int = 25
const KEY_SCREENSHOT: int = 26
const KEY_MAX: int = 27

const INPUT_KEYBOARD: int = 0
const INPUT_MOUSE: int = 1
const INPUT_TOUCH: int = 2
const INPUT_GAMEPAD: int = 3

struct KeyPress:
    input_type: int = 0
    code: int = 0
    name: string = ""
    char_code: int = 0

fn keypress_new(code: int, name: string) -> KeyPress:
    let kp: KeyPress = KeyPress()
    kp.input_type = INPUT_KEYBOARD
    kp.code = code
    kp.name = name
    return kp

fn keypress_is_valid(kp: KeyPress) -> bool:
    return kp.code >= 0 or kp.name.size() > 0

fn keypress_matches(kp1: KeyPress, kp2: KeyPress) -> bool:
    return kp1.input_type == kp2.input_type and kp1.code == kp2.code
