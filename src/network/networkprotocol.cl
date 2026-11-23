// Luanti / Minetest Network Protocol Constants & Wire Framing in Pure Cluster Language (.cl)

const PROTOCOL_ID               := 1329992707 // 0x4f457403
const LATEST_PROTOCOL_VERSION   := 43
const SERVER_PROTOCOL_VER_MIN   := 37
const CLIENT_PROTOCOL_VER_MIN   := 37

const PEER_ID_INEXISTENT        := 0
const PEER_ID_SERVER            := 1

const CHANNEL_CONTROL           := 0
const CHANNEL_DATA              := 1
const CHANNEL_VOXEL             := 2
const CHANNEL_COUNT             := 3

const TYPE_CONTROL              := 0
const TYPE_ORIGINAL             := 1
const TYPE_SPLIT                := 2
const TYPE_RELIABLE             := 3

struct ProtocolHeader:
    protocol_id: int
    sender_peer_id: int
    channel: int
    packet_type: int
    seqnum: int

fn protocol_header_new(sender: int, channel: int, packet_type: int, seq: int) -> ProtocolHeader:
    return ProtocolHeader(
        protocol_id: PROTOCOL_ID,
        sender_peer_id: sender,
        channel: channel,
        packet_type: packet_type,
        seqnum: seq
    )
