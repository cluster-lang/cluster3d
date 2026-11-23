// Luanti / Minetest Client Interface & Session State Machine in Pure Cluster Language (.cl)

import "network/address" as addr

const CS_CREATED       := 0
const CS_AWAITINGINIT2 := 1
const CS_HELLOSENT     := 2
const CS_ACTIVE        := 3
const CS_SETDENIED     := 4

struct RemoteClient:
    peer_id: int
    name: string
    address: addr::Address
    state: int
    blocks_sent: int

fn remote_client_new(peer_id: int, address: addr::Address) -> RemoteClient:
    return RemoteClient(
        peer_id: peer_id,
        name: "",
        address: address,
        state: CS_CREATED,
        blocks_sent: 0
    )

struct ClientInterface:
    clients: map[int, RemoteClient]
    peer_ids: vector[int]

fn client_interface_new() -> ClientInterface:
    c: map[int, RemoteClient] := {}
    p: vector[int] := []
    return ClientInterface(clients: c, peer_ids: p)

fn client_iface_create_client(iface: mut ClientInterface, peer_id: int, address: addr::Address):
    client := remote_client_new(peer_id, address)
    iface.clients[peer_id] = client
    iface.peer_ids.push(peer_id)

fn client_iface_set_state(iface: mut ClientInterface, peer_id: int, new_state: int):
    if peer_id in iface.clients:
        iface.clients[peer_id].state = new_state

fn client_iface_get_state(iface: ClientInterface, peer_id: int) -> int:
    if peer_id in iface.clients:
        return iface.clients[peer_id].state
    return CS_CREATED
