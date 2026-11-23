// minecraft-cluster: Dedicated Server & Game Tick Engine
// Ported from Luanti/Minetest (server.cpp / serverenvironment.cpp) to 100% Pure Cluster Language

import "../world/world_map" as wm
import "../world/mapgen_v6" as mg
import "../items/inventory" as inv
import "../items/itemstack" as item
import "../voxel/mapnode" as node
import "../voxel/nodemeta" as meta
import "../database/world_db" as wdb
import "../entities/activeobject" as obj
import "../chat/chat_commands" as chat
import "../script/mod_engine" as mod

model Player:
    id: int
    name: string
    pos_x: float
    pos_y: float
    pos_z: float
    health: int
    player_inv: inv::Inventory

model GameServer:
    world: wm::World
    players: vector[Player]
    entities: vector[obj::ActiveObject]
    time_of_day: int // 0 to 24000
    uptime_ticks: int
    seed: int
    mods: mod::ModManager

fn server_new(seed: int) -> GameServer:
    w := wm::world_new()
    p: vector[Player] := []
    e: vector[obj::ActiveObject] := []
    m := mod::mod_manager_new()
    return GameServer(w, p, e, 6000, 0, seed, m)

fn server_add_player(&srv: GameServer, id: int, name: string) -> int:
    player_inventory := inv::inv_new(32)
    // Starting items: 1 wooden pickaxe, 16 torches
    pick := item::itemstack_new("pickaxe_wood", 1)
    torches := item::itemstack_new("torch", 16)
    inv::inv_add_item(player_inventory, pick)
    inv::inv_add_item(player_inventory, torches)

    new_player := Player(id, name, 0.0, 10.0, 0.0, 20, player_inventory)
    srv.players.push(new_player)
    return srv.players.len() - 1

fn server_spawn_mob(&srv: GameServer, mob_type: string, x: float, y: float, z: float, hp: int) -> int:
    m_id := srv.entities.len() + 1
    new_mob := obj::object_new_mob(m_id, mob_type, x, y, z, hp)
    srv.entities.push(new_mob)
    return m_id

fn server_spawn_item(&srv: GameServer, name: string, count: int, x: float, y: float, z: float) -> int:
    e_id := srv.entities.len() + 1
    drop := obj::object_new_item_drop(e_id, x, y, z, name, count)
    srv.entities.push(drop)
    return e_id

fn server_step(&srv: GameServer, dtime: float):
    srv.uptime_ticks = srv.uptime_ticks + 1
    // Advance time of day (24000 ticks = full day)
    srv.time_of_day = (srv.time_of_day + int(dtime * 20.0)) % 24000

    // Step active entities
    i := 0
    while i < srv.entities.len():
        obj::object_step(srv.entities[i], dtime, 9.8)
        i = i + 1

    // Step active mod hooks
    mod::mod_fire_on_globalstep(srv.mods, dtime)

fn server_place_block(&srv: GameServer, p_idx: int, gx: int, gy: int, gz: int, c_id: int) -> bool:
    if p_idx < 0 or p_idx >= srv.players.len():
        return false
    cur_c := wm::world_get_node(srv.world, gx, gy, gz)
    if cur_c == node::content_air() or cur_c == node::content_water() or cur_c == 127:
        wm::world_set_node(srv.world, gx, gy, gz, c_id)
        mod::mod_fire_on_placenode(srv.mods, gx, gy, gz, c_id, srv.players[p_idx].name)
        return true
    return false

fn server_dig_block(&srv: GameServer, p_idx: int, gx: int, gy: int, gz: int) -> int:
    if p_idx < 0 or p_idx >= srv.players.len():
        return node::content_air()
    cur_c := wm::world_get_node(srv.world, gx, gy, gz)
    if cur_c != node::content_air() and cur_c != node::content_bedrock() and cur_c != 127:
        wm::world_set_node(srv.world, gx, gy, gz, node::content_air())
        mod::mod_fire_on_dignode(srv.mods, gx, gy, gz, cur_c, srv.players[p_idx].name)
        // Spawn dropped item for dug node
        n_name := node::node_name(cur_c)
        server_spawn_item(srv, n_name, 1, gx * 1.0, gy * 1.0 + 0.5, gz * 1.0)
        return cur_c
    return node::content_air()

fn server_save_world(&srv: GameServer, world_dir: string):
    wdb::db_save_world(world_dir, srv.world, srv.time_of_day, srv.seed)
