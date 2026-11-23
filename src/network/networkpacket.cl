// Luanti / Minetest Network Packet Binary Serialization in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "util/serialize" as ser

struct NetworkPacket:
    command: int
    peer_id: int
    data_str: string
    read_offset: int

fn packet_new(command: int, peer_id: int) -> NetworkPacket:
    return NetworkPacket(
        command: command,
        peer_id: peer_id,
        data_str: "",
        read_offset: 0
    )

fn packet_from_raw(command: int, peer_id: int, raw_payload: string) -> NetworkPacket:
    return NetworkPacket(
        command: command,
        peer_id: peer_id,
        data_str: raw_payload,
        read_offset: 0
    )

fn packet_put_u8(pkt: mut NetworkPacket, val: int):
    pkt.data_str = pkt.data_str + ser::write_u8(val)

fn packet_read_u8(pkt: mut NetworkPacket) -> int:
    if pkt.read_offset >= pkt.data_str.len():
        return 0
    val := ser::read_u8(pkt.data_str, pkt.read_offset)
    pkt.read_offset = pkt.read_offset + 1
    return val

fn packet_put_u16(pkt: mut NetworkPacket, val: int):
    pkt.data_str = pkt.data_str + ser::write_u16(val)

fn packet_read_u16(pkt: mut NetworkPacket) -> int:
    if pkt.read_offset + 2 > pkt.data_str.len():
        return 0
    val := ser::read_u16(pkt.data_str, pkt.read_offset)
    pkt.read_offset = pkt.read_offset + 2
    return val

fn packet_put_s16(pkt: mut NetworkPacket, val: int):
    pkt.data_str = pkt.data_str + ser::write_s16(val)

fn packet_read_s16(pkt: mut NetworkPacket) -> int:
    if pkt.read_offset + 2 > pkt.data_str.len():
        return 0
    val := ser::read_s16(pkt.data_str, pkt.read_offset)
    pkt.read_offset = pkt.read_offset + 2
    return val

fn packet_put_u32(pkt: mut NetworkPacket, val: int):
    pkt.data_str = pkt.data_str + ser::write_u32(val)

fn packet_read_u32(pkt: mut NetworkPacket) -> int:
    if pkt.read_offset + 4 > pkt.data_str.len():
        return 0
    val := ser::read_u32(pkt.data_str, pkt.read_offset)
    pkt.read_offset = pkt.read_offset + 4
    return val

fn packet_put_v3s16(pkt: mut NetworkPacket, pos: vec::V3s16):
    pkt.data_str = pkt.data_str + ser::write_v3s16(pos)

fn packet_read_v3s16(pkt: mut NetworkPacket) -> vec::V3s16:
    if pkt.read_offset + 6 > pkt.data_str.len():
        return vec::v3s16_new(0, 0, 0)
    pos := ser::read_v3s16(pkt.data_str, pkt.read_offset)
    pkt.read_offset = pkt.read_offset + 6
    return pos

fn packet_put_string(pkt: mut NetworkPacket, s: string):
    pkt.data_str = pkt.data_str + ser::write_string16(s)

fn packet_read_string(pkt: mut NetworkPacket) -> string:
    if pkt.read_offset + 2 > pkt.data_str.len():
        return ""
    str_len := ser::read_u16(pkt.data_str, pkt.read_offset)
    pkt.read_offset = pkt.read_offset + 2
    if pkt.read_offset + str_len > pkt.data_str.len():
        return ""
    res := pkt.data_str[pkt.read_offset:pkt.read_offset + str_len]
    pkt.read_offset = pkt.read_offset + str_len
    return res

fn packet_remaining_bytes(pkt: NetworkPacket) -> int:
    rem := pkt.data_str.len() - pkt.read_offset
    return rem if rem > 0 else 0
