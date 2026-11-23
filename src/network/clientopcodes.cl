// Luanti / Minetest TOCLIENT Command Opcodes in Pure Cluster Language (.cl)

const TOCLIENT_NULL                   := 0
const TOCLIENT_HELLO                  := 2
const TOCLIENT_AUTH_ACCEPT            := 3
const TOCLIENT_ACCEPT_SUDO_MODE       := 4
const TOCLIENT_DENY_SUDO_MODE         := 5
const TOCLIENT_ACCESS_DENIED          := 10
const TOCLIENT_BLOCKDATA              := 32
const TOCLIENT_ADDNODE                := 33
const TOCLIENT_REMOVENODE             := 34
const TOCLIENT_INVENTORY              := 39
const TOCLIENT_TIME_OF_DAY            := 41
const TOCLIENT_CSM_RESTRICTION_FLAGS  := 42
const TOCLIENT_PLAYER_SPEED           := 43
const TOCLIENT_MEDIA_PUSH             := 44
const TOCLIENT_CHAT_MESSAGE           := 47
const TOCLIENT_ACTIVE_OBJECT_REMOVE_ADD := 49
const TOCLIENT_ACTIVE_OBJECT_MESSAGES := 50
const TOCLIENT_HP                     := 51
const TOCLIENT_MOVE_PLAYER            := 52
const TOCLIENT_BREATH                 := 56
const TOCLIENT_PLAY_SOUND             := 63
const TOCLIENT_STOP_SOUND             := 64
const TOCLIENT_FADE_SOUND             := 65

fn toclient_opcode_name(cmd: int) -> string:
    if cmd == TOCLIENT_HELLO:
        return "TOCLIENT_HELLO"
    if cmd == TOCLIENT_AUTH_ACCEPT:
        return "TOCLIENT_AUTH_ACCEPT"
    if cmd == TOCLIENT_ACCESS_DENIED:
        return "TOCLIENT_ACCESS_DENIED"
    if cmd == TOCLIENT_BLOCKDATA:
        return "TOCLIENT_BLOCKDATA"
    if cmd == TOCLIENT_ADDNODE:
        return "TOCLIENT_ADDNODE"
    if cmd == TOCLIENT_REMOVENODE:
        return "TOCLIENT_REMOVENODE"
    if cmd == TOCLIENT_INVENTORY:
        return "TOCLIENT_INVENTORY"
    if cmd == TOCLIENT_TIME_OF_DAY:
        return "TOCLIENT_TIME_OF_DAY"
    if cmd == TOCLIENT_CHAT_MESSAGE:
        return "TOCLIENT_CHAT_MESSAGE"
    if cmd == TOCLIENT_MOVE_PLAYER:
        return "TOCLIENT_MOVE_PLAYER"
    if cmd == TOCLIENT_HP:
        return "TOCLIENT_HP"
    if cmd == TOCLIENT_BREATH:
        return "TOCLIENT_BREATH"
    return "TOCLIENT_UNKNOWN"
