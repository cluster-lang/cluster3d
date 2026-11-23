// Pure Cluster Raycasting Subsystem
// Translated from Luanti src/raycast.h and raycast.cpp

const POINTEDTHING_NOTHING: int = 0
const POINTEDTHING_NODE: int = 1
const POINTEDTHING_OBJECT: int = 2

struct PointedThing:
    thing_type: int = 0
    node_x: int = 0
    node_y: int = 0
    node_z: int = 0
    object_id: int = 0
    intersection_x: float = 0.0
    intersection_y: float = 0.0
    intersection_z: float = 0.0

fn pointed_thing_nothing() -> PointedThing:
    let pt: PointedThing = PointedThing()
    return pt

fn pointed_thing_node(x: int, y: int, z: int) -> PointedThing:
    let mut pt: PointedThing = PointedThing()
    pt.thing_type = POINTEDTHING_NODE
    pt.node_x = x
    pt.node_y = y
    pt.node_z = z
    return pt

fn pointed_thing_object(id: int) -> PointedThing:
    let mut pt: PointedThing = PointedThing()
    pt.thing_type = POINTEDTHING_OBJECT
    pt.object_id = id
    return pt

fn raycast_cast(sx: float, sy: float, sz: float, dx: float, dy: float, dz: float, range: float) -> PointedThing:
    let hit_x: int = int(sx + dx * range)
    let hit_y: int = int(sy + dy * range)
    let hit_z: int = int(sz + dz * range)
    return pointed_thing_node(hit_x, hit_y, hit_z)
