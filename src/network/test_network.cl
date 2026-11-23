// Test Suite for minecraft-cluster/src/network modules in Pure Cluster Language

import "math/vector3" as vec
import "network/address" as addr
import "network/socket" as sock
import "network/networkexceptions" as nex
import "network/clientopcodes" as cop
import "network/serveropcodes" as sop
import "network/networkpacket" as pkt
import "network/networkprotocol" as proto
import "network/peerhandler" as ph
import "network/connection" as conn
import "network/clientpackethandler" as cph
import "network/serverpackethandler" as sph

fn main() -> int:
    print("Testing minecraft-cluster/src/network modules...")

    // 1. Address
    a4 := addr::address_new_ipv4("127.0.0.1", 30000)
    assert addr::address_is_localhost(a4) == true, "a4 should be localhost"
    assert addr::address_is_any(a4) == false, "a4 should not be any"
    assert addr::address_serialize(a4) == "127.0.0.1:30000", "a4 serialize mismatch"

    a6 := addr::address_new_ipv6("::1", 30000)
    assert addr::address_is_localhost(a6) == true, "a6 should be localhost"
    assert addr::address_serialize(a6) == "[::1]:30000", "a6 serialize mismatch"

    // 2. Socket
    s := sock::socket_new()
    assert s.is_open == true, "socket should be open"
    assert s.is_bound == false, "socket should not be bound"
    assert sock::socket_bind(s, a4) == true, "socket bind failed"
    assert s.is_bound == true, "socket should be bound"
    sock::socket_set_timeout(s, 250)
    assert s.timeout_ms == 250, "timeout mismatch"
    sock::socket_close(s)
    assert s.is_open == false, "socket should be closed"

    // 3. Network Exceptions
    ex := nex::network_exception_new(nex::NET_ERR_WRONG_PROTOCOL_VERSION, "Version 43 expected")
    assert ex.error_code == nex::NET_ERR_WRONG_PROTOCOL_VERSION, "error code mismatch"
    assert nex::network_exception_to_string(ex) == "NetworkException[3]: Version 43 expected", "ex string mismatch"

    // 4. Opcodes
    assert cop::toclient_opcode_name(cop::TOCLIENT_HELLO) == "TOCLIENT_HELLO", "toclient hello mismatch"
    assert cop::toclient_opcode_name(cop::TOCLIENT_CHAT_MESSAGE) == "TOCLIENT_CHAT_MESSAGE", "toclient chat mismatch"
    assert sop::toserver_opcode_name(sop::TOSERVER_INIT) == "TOSERVER_INIT", "toserver init mismatch"
    assert sop::toserver_opcode_name(sop::TOSERVER_PLAYERPOS) == "TOSERVER_PLAYERPOS", "toserver pos mismatch"

    // 5. Network Packet
    p := pkt::packet_new(cop::TOCLIENT_CHAT_MESSAGE, 1)
    assert p.command == cop::TOCLIENT_CHAT_MESSAGE, "pkt command mismatch"
    pkt::packet_put_u8(p, 255)
    pkt::packet_put_u16(p, 45000)
    pkt::packet_put_s16(p, -3200)
    pkt::packet_put_u32(p, 12345678)
    v_target := vec::v3s16_new(100, 64, -200)
    pkt::packet_put_v3s16(p, v_target)
    pkt::packet_put_string(p, "Welcome to Cluster Server!")

    assert pkt::packet_read_u8(p) == 255, "read u8 mismatch"
    assert pkt::packet_read_u16(p) == 45000, "read u16 mismatch"
    assert pkt::packet_read_s16(p) == -3200, "read s16 mismatch"
    assert pkt::packet_read_u32(p) == 12345678, "read u32 mismatch"
    v_out := pkt::packet_read_v3s16(p)
    assert v_out.x == 100 and v_out.y == 64 and v_out.z == -200, "read v3s16 mismatch"
    assert pkt::packet_read_string(p) == "Welcome to Cluster Server!", "read string mismatch"
    assert pkt::packet_remaining_bytes(p) == 0, "packet should have no remaining bytes"

    // 6. Protocol Header
    hdr := proto::protocol_header_new(1, proto::CHANNEL_DATA, proto::TYPE_RELIABLE, 101)
    assert hdr.protocol_id == proto::PROTOCOL_ID, "protocol id mismatch"
    assert hdr.seqnum == 101, "seqnum mismatch"

    // 7. Peer Handler
    ev := ph::peer_event_new(ph::PEER_EVENT_ADDED, 2, a4)
    assert ev.event_type == ph::PEER_EVENT_ADDED, "peer event type mismatch"
    assert ev.peer_id == 2, "peer id mismatch"

    // 8. Connection
    c := conn::connection_new(a4)
    pid := conn::connection_add_peer(c, a4)
    assert pid == 2, "peer id 2 expected"
    assert conn::connection_has_peer(c, pid) == true, "connection should have peer"
    conn::connection_send_packet(c, p)
    assert conn::connection_get_outgoing_count(c) == 1, "outgoing count mismatch"
    conn::connection_remove_peer(c, pid)
    assert conn::connection_has_peer(c, pid) == false, "peer should be removed"

    // 9. Packet Handlers
    c_stats := cph::client_packet_stats_new()
    pkt_hello := pkt::packet_new(cop::TOCLIENT_HELLO, 1)
    assert cph::client_handle_packet(c_stats, pkt_hello) == true, "client hello handled failed"
    assert c_stats.hello_count == 1, "hello count mismatch"

    s_stats := sph::server_packet_stats_new()
    pkt_init := pkt::packet_new(sop::TOSERVER_INIT, 2)
    pkt_pos := pkt::packet_new(sop::TOSERVER_PLAYERPOS, 2)
    assert sph::server_handle_packet(s_stats, pkt_init) == true, "server init handle failed"
    assert sph::server_handle_packet(s_stats, pkt_pos) == true, "server pos handle failed"
    assert s_stats.init_count == 1, "server init count mismatch"
    assert s_stats.playerpos_count == 1, "server pos count mismatch"
    assert s_stats.total_handled == 2, "server total handled mismatch"

    print("All 11 src/network modules verified 100% green!")
    return 0
