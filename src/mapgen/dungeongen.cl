// Luanti / Minetest Procedural Dungeon Generator in Pure Cluster Language (.cl)

import "math/vector3" as vec

struct DungeonRoom:
    min_pos: vec::V3s16
    max_pos: vec::V3s16

struct DungeonCorridor:
    start_pos: vec::V3s16
    end_pos: vec::V3s16

struct Dungeon:
    rooms: vector[DungeonRoom]
    corridors: vector[DungeonCorridor]

fn dungeon_new() -> Dungeon:
    r: vector[DungeonRoom] := []
    c: vector[DungeonCorridor] := []
    return Dungeon(rooms: r, corridors: c)

fn dungeon_add_room(d: mut Dungeon, min_p: vec::V3s16, max_p: vec::V3s16):
    d.rooms.push(DungeonRoom(min_pos: min_p, max_pos: max_p))

fn dungeon_add_corridor(d: mut Dungeon, start_p: vec::V3s16, end_p: vec::V3s16):
    d.corridors.push(DungeonCorridor(start_pos: start_p, end_pos: end_p))

fn dungeon_is_air_pos(d: Dungeon, pos: vec::V3s16) -> bool:
    // Check rooms
    i := 0
    while i < d.rooms.len():
        rm := d.rooms[i]
        if pos.x >= rm.min_pos.x and pos.x <= rm.max_pos.x:
            if pos.y >= rm.min_pos.y and pos.y <= rm.max_pos.y:
                if pos.z >= rm.min_pos.z and pos.z <= rm.max_pos.z:
                    return true
        i = i + 1
    return false
