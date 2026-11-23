// Pure Cluster Static Object Container
// Translated from Luanti src/staticobject.h and staticobject.cpp

struct StaticObject:
    type_id: int = 0
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    mdata: string = ""

struct StaticObjectList:
    objects: vector[StaticObject]

fn static_object_new(type_id: int, x: float, y: float, z: float, payload: string) -> StaticObject:
    let mut so: StaticObject = StaticObject()
    so.type_id = type_id
    so.pos_x = x
    so.pos_y = y
    so.pos_z = z
    so.mdata = payload
    return so

fn static_object_list_new() -> StaticObjectList:
    let sol: StaticObjectList = StaticObjectList()
    return sol

fn static_object_list_add(&sol: StaticObjectList, so: StaticObject) -> void:
    sol.objects.push(so)

fn static_object_list_count(sol: StaticObjectList) -> int:
    return len(sol.objects)
