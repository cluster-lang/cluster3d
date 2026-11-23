// Luanti / Minetest TOSERVER Command Opcodes in Pure Cluster Language (.cl)

const TOSERVER_NULL                   := 0
const TOSERVER_INIT                   := 2
const TOSERVER_INIT2                  := 17
const TOSERVER_MODCHANNEL_JOIN        := 23
const TOSERVER_MODCHANNEL_LEAVE       := 24
const TOSERVER_MODCHANNEL_MSG         := 25
const TOSERVER_PLAYERPOS              := 35
const TOSERVER_GOTBLOCKS              := 36
const TOSERVER_DELETEDBLOCKS          := 37
const TOSERVER_INVENTORY_ACTION       := 49
const TOSERVER_CHAT_MESSAGE           := 50
const TOSERVER_INTERACT               := 57
const TOSERVER_RESPAWN                := 56
const TOSERVER_FIRST_MOD              := 64
const TOSERVER_RECEIVED_MEDIA         := 65

fn toserver_opcode_name(cmd: int) -> string:
    if cmd == TOSERVER_INIT:
        return "TOSERVER_INIT"
    if cmd == TOSERVER_INIT2:
        return "TOSERVER_INIT2"
    if cmd == TOSERVER_PLAYERPOS:
        return "TOSERVER_PLAYERPOS"
    if cmd == TOSERVER_GOTBLOCKS:
        return "TOSERVER_GOTBLOCKS"
    if cmd == TOSERVER_CHAT_MESSAGE:
        return "TOSERVER_CHAT_MESSAGE"
    if cmd == TOSERVER_INTERACT:
        return "TOSERVER_INTERACT"
    if cmd == TOSERVER_INVENTORY_ACTION:
        return "TOSERVER_INVENTORY_ACTION"
    if cmd == TOSERVER_RESPAWN:
        return "TOSERVER_RESPAWN"
    return "TOSERVER_UNKNOWN"
