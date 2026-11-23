// Luanti / Minetest Server Packet Dispatcher in Pure Cluster Language (.cl)

import "network/serveropcodes" as sop
import "network/networkpacket" as pkt

struct ServerPacketStats:
    total_handled: int
    init_count: int
    init2_count: int
    playerpos_count: int
    chat_count: int
    interact_count: int

fn server_packet_stats_new() -> ServerPacketStats:
    return ServerPacketStats(
        total_handled: 0,
        init_count: 0,
        init2_count: 0,
        playerpos_count: 0,
        chat_count: 0,
        interact_count: 0
    )

fn server_handle_packet(stats: mut ServerPacketStats, packet: mut pkt::NetworkPacket) -> bool:
    stats.total_handled = stats.total_handled + 1
    if packet.command == sop::TOSERVER_INIT:
        stats.init_count = stats.init_count + 1
        return true
    elif packet.command == sop::TOSERVER_INIT2:
        stats.init2_count = stats.init2_count + 1
        return true
    elif packet.command == sop::TOSERVER_PLAYERPOS:
        stats.playerpos_count = stats.playerpos_count + 1
        return true
    elif packet.command == sop::TOSERVER_CHAT_MESSAGE:
        stats.chat_count = stats.chat_count + 1
        return true
    elif packet.command == sop::TOSERVER_INTERACT:
        stats.interact_count = stats.interact_count + 1
        return true
    return false
