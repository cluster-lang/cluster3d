// minecraft-cluster: Dynamic Active Objects, Entities, and Mobs
// Ported from Luanti/Minetest (activeobject.h / activeobjectmgr.h) to 100% Pure Cluster Language

model ActiveObject:
    id: int
    obj_type: string // "item_drop", "mob_zombie", "mob_cow"
    pos_x: float
    pos_y: float
    pos_z: float
    vel_x: float
    vel_y: float
    vel_z: float
    health: int
    item_name: string
    item_count: int
    age_ticks: int

fn object_new_item_drop(id: int, x: float, y: float, z: float, name: string, count: int) -> ActiveObject:
    return ActiveObject(id, "item_drop", x, y, z, 0.0, 0.0, 0.0, 5, name, count, 0)

fn object_new_mob(id: int, mob_type: string, x: float, y: float, z: float, health: int) -> ActiveObject:
    return ActiveObject(id, mob_type, x, y, z, 0.0, 0.0, 0.0, health, "", 0, 0)

fn object_step(&obj: ActiveObject, dtime: float, gravity: float):
    obj.age_ticks = obj.age_ticks + 1

    // Apply gravity
    obj.vel_y = obj.vel_y - gravity * dtime
    if obj.vel_y < -20.0:
        obj.vel_y = -20.0

    // Apply velocity
    obj.pos_x = obj.pos_x + obj.vel_x * dtime
    obj.pos_y = obj.pos_y + obj.vel_y * dtime
    obj.pos_z = obj.pos_z + obj.vel_z * dtime

    // Simple ground floor collision
    if obj.pos_y < 1.0:
        obj.pos_y = 1.0
        obj.vel_y = 0.0
        // Ground friction
        obj.vel_x = obj.vel_x * 0.8
        obj.vel_z = obj.vel_z * 0.8

fn object_distance_to(obj: ActiveObject, px: float, py: float, pz: float) -> float:
    dx := obj.pos_x - px
    dy := obj.pos_y - py
    dz := obj.pos_z - pz
    return sqrt(dx * dx + dy * dy + dz * dz)
