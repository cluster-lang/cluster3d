// Luanti / Minetest UDP Network Socket Abstraction in Pure Cluster Language (.cl)

import "network/address" as addr

struct UDPSocket:
    bind_address: addr::Address
    is_open: bool
    is_bound: bool
    timeout_ms: int

fn socket_new() -> UDPSocket:
    any_addr := addr::address_new_any(0)
    return UDPSocket(
        bind_address: any_addr,
        is_open: true,
        is_bound: false,
        timeout_ms: 100
    )

fn socket_bind(s: mut UDPSocket, bind_addr: addr::Address) -> bool:
    if s.is_open == false:
        return false
    s.bind_address = bind_addr
    s.is_bound = true
    return true

fn socket_close(s: mut UDPSocket):
    s.is_open = false
    s.is_bound = false

fn socket_set_timeout(s: mut UDPSocket, ms: int):
    s.timeout_ms = ms
