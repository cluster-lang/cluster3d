// Pure Cluster Remote Player
// Translated from Luanti src/remoteplayer.h and remoteplayer.cpp

import "player" as pl

struct RemotePlayer:
    base_player: pl.Player
    peer_id: int = 0
    protocol_version: int = 42
    is_connected: bool = true
    hotbar_selected: int = 0

fn remote_player_new(name: string, peer_id: int) -> RemotePlayer:
    let mut rp: RemotePlayer = RemotePlayer()
    rp.base_player = pl.player_new(name)
    rp.peer_id = peer_id
    return rp

fn remote_player_get_peer_id(rp: RemotePlayer) -> int:
    return rp.peer_id

fn remote_player_set_hotbar_selected(&rp: RemotePlayer, idx: int) -> void:
    rp.hotbar_selected = idx

fn remote_player_get_hotbar_selected(rp: RemotePlayer) -> int:
    return rp.hotbar_selected
