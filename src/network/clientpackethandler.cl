// Luanti / Minetest Client Packet Dispatcher in Pure Cluster Language (.cl)

import "network/clientopcodes" as cop
import "network/networkpacket" as pkt

struct ClientPacketStats:
    total_handled: int
    hello_count: int
    auth_accept_count: int
    blockdata_count: int
    chat_count: int

fn client_packet_stats_new() -> ClientPacketStats:
    return ClientPacketStats(
        total_handled: 0,
        hello_count: 0,
        auth_accept_count: 0,
        blockdata_count: 0,
        chat_count: 0
    )

fn client_handle_packet(stats: mut ClientPacketStats, packet: mut pkt::NetworkPacket) -> bool:
    stats.total_handled = stats.total_handled + 1
    if packet.command == cop::TOCLIENT_HELLO:
        stats.hello_count = stats.hello_count + 1
        return true
    elif packet.command == cop::TOCLIENT_AUTH_ACCEPT:
        stats.auth_accept_count = stats.auth_accept_count + 1
        return true
    elif packet.command == cop::TOCLIENT_BLOCKDATA:
        stats.blockdata_count = stats.blockdata_count + 1
        return true
    elif packet.command == cop::TOCLIENT_CHAT_MESSAGE:
        stats.chat_count = stats.chat_count + 1
        return true
    return false
