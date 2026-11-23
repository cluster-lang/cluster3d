// Luanti / Minetest Network Connection Manager in Pure Cluster Language (.cl)

import "network/address" as addr
import "network/networkpacket" as pkt
import "network/networkprotocol" as proto

struct NetworkPeer:
    peer_id: int
    address: addr::Address
    connected: bool
    rtt_ms: int
    last_ping_time: int
    next_seqnum: int

fn network_peer_new(peer_id: int, address: addr::Address) -> NetworkPeer:
    return NetworkPeer(
        peer_id: peer_id,
        address: address,
        connected: true,
        rtt_ms: 10,
        last_ping_time: 0,
        next_seqnum: 0
    )

struct NetworkConnection:
    bind_address: addr::Address
    next_peer_id: int
    peers: map[int, NetworkPeer]
    active_peer_ids: vector[int]
    outgoing_queue: vector[pkt::NetworkPacket]

fn connection_new(bind_addr: addr::Address) -> NetworkConnection:
    p: map[int, NetworkPeer] := {}
    ids: vector[int] := []
    q: vector[pkt::NetworkPacket] := []
    return NetworkConnection(
        bind_address: bind_addr,
        next_peer_id: 2,
        peers: p,
        active_peer_ids: ids,
        outgoing_queue: q
    )

fn connection_add_peer(conn: mut NetworkConnection, peer_addr: addr::Address) -> int:
    pid := conn.next_peer_id
    conn.next_peer_id = conn.next_peer_id + 1
    new_peer := network_peer_new(pid, peer_addr)
    conn.peers[pid] = new_peer
    conn.active_peer_ids.push(pid)
    return pid

fn connection_remove_peer(conn: mut NetworkConnection, pid: int):
    if pid in conn.peers:
        conn.peers[pid].connected = false

fn connection_send_packet(conn: mut NetworkConnection, packet: pkt::NetworkPacket):
    conn.outgoing_queue.push(packet)

fn connection_get_outgoing_count(conn: NetworkConnection) -> int:
    return conn.outgoing_queue.len()

fn connection_has_peer(conn: NetworkConnection, pid: int) -> bool:
    if pid in conn.peers:
        return conn.peers[pid].connected
    return false
