// Luanti / Minetest Peer Event Handler in Pure Cluster Language (.cl)

import "network/address" as addr

const PEER_EVENT_NONE    := 0
const PEER_EVENT_ADDED   := 1
const PEER_EVENT_REMOVED := 2
const PEER_EVENT_TIMEOUT := 3

struct PeerEvent:
    event_type: int
    peer_id: int
    peer_address: addr::Address
    timeout: bool

fn peer_event_new(ev_type: int, peer_id: int, address: addr::Address) -> PeerEvent:
    return PeerEvent(
        event_type: ev_type,
        peer_id: peer_id,
        peer_address: address,
        timeout: false
    )
