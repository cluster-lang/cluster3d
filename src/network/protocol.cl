// minecraft-cluster: Client-Server Network Protocol
// Ported from Luanti/Minetest (network/networkprotocol.h) to 100% Pure Cluster Language

import "packet" as pkt

// Protocol Command Constants
fn cmd_client_init() -> int:
    return 1

fn cmd_server_init_resp() -> int:
    return 2

fn cmd_player_pos() -> int:
    return 3

fn cmd_interact_block() -> int:
    return 4

fn cmd_block_update() -> int:
    return 5

fn cmd_chat_message() -> int:
    return 6

fn cmd_time_sync() -> int:
    return 7

fn cmd_inventory_sync() -> int:
    return 8

fn make_client_init(name: string) -> pkt::NetworkPacket:
    return pkt::packet_new(cmd_client_init(), 0, name)

fn make_server_init_resp(player_id: int, seed: int, time_of_day: int) -> pkt::NetworkPacket:
    payload := str(player_id) + "," + str(seed) + "," + str(time_of_day)
    return pkt::packet_new(cmd_server_init_resp(), 0, payload)

fn make_player_pos_pkt(player_id: int, x: float, y: float, z: float, pitch: float, yaw: float) -> pkt::NetworkPacket:
    payload := str(x) + "," + str(y) + "," + str(z) + "," + str(pitch) + "," + str(yaw)
    return pkt::packet_new(cmd_player_pos(), player_id, payload)

fn make_interact_pkt(player_id: int, action: int, gx: int, gy: int, gz: int, node_val: int) -> pkt::NetworkPacket:
    // action: 0 = dig, 1 = place
    payload := str(action) + "," + str(gx) + "," + str(gy) + "," + str(gz) + "," + str(node_val)
    return pkt::packet_new(cmd_interact_block(), player_id, payload)

fn make_block_update_pkt(gx: int, gy: int, gz: int, node_val: int) -> pkt::NetworkPacket:
    payload := str(gx) + "," + str(gy) + "," + str(gz) + "," + str(node_val)
    return pkt::packet_new(cmd_block_update(), 0, payload)

fn make_chat_pkt(player_id: int, msg: string) -> pkt::NetworkPacket:
    return pkt::packet_new(cmd_chat_message(), player_id, msg)
