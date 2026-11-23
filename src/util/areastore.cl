// Luanti / Minetest 3D AreaStore & Spatial Region Index in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "math/aabb3d" as aabb

struct Area:
    id: int
    min_x: int
    min_y: int
    min_z: int
    max_x: int
    max_y: int
    max_z: int
    data_str: string

fn area_new(id: int, p1: vec::V3s16, p2: vec::V3s16, data_str: string) -> Area:
    min_x := p1.x if p1.x < p2.x else p2.x
    max_x := p1.x if p1.x > p2.x else p2.x
    min_y := p1.y if p1.y < p2.y else p2.y
    max_y := p1.y if p1.y > p2.y else p2.y
    min_z := p1.z if p1.z < p2.z else p2.z
    max_z := p1.z if p1.z > p2.z else p2.z
    return Area(
        id: id,
        min_x: min_x,
        min_y: min_y,
        min_z: min_z,
        max_x: max_x,
        max_y: max_y,
        max_z: max_z,
        data_str: data_str
    )

fn area_contains_pos(a: Area, pos: vec::V3s16) -> bool:
    if pos.x < a.min_x or pos.x > a.max_x:
        return false
    if pos.y < a.min_y or pos.y > a.max_y:
        return false
    if pos.z < a.min_z or pos.z > a.max_z:
        return false
    return true

fn area_intersects_box(a: Area, min_pos: vec::V3s16, max_pos: vec::V3s16) -> bool:
    if a.max_x < min_pos.x or a.min_x > max_pos.x:
        return false
    if a.max_y < min_pos.y or a.min_y > max_pos.y:
        return false
    if a.max_z < min_pos.z or a.min_z > max_pos.z:
        return false
    return true

struct AreaStore:
    areas: vector[Area]
    next_id: int

fn areastore_new() -> AreaStore:
    empty_areas: vector[Area] := []
    return AreaStore(areas: empty_areas, next_id: 1)

fn areastore_insert(store: mut AreaStore, a: Area) -> int:
    assigned_id := a.id
    if assigned_id <= 0:
        assigned_id = store.next_id
        store.next_id = store.next_id + 1
    new_area := Area(
        id: assigned_id,
        min_x: a.min_x,
        min_y: a.min_y,
        min_z: a.min_z,
        max_x: a.max_x,
        max_y: a.max_y,
        max_z: a.max_z,
        data_str: a.data_str
    )
    store.areas.push(new_area)
    return assigned_id

fn areastore_remove(store: mut AreaStore, id: int) -> bool:
    new_areas: vector[Area] := []
    found := false
    i := 0
    while i < store.areas.len():
        if store.areas[i].id == id:
            found = true
        else:
            new_areas.push(store.areas[i])
        i = i + 1
    store.areas = new_areas
    return found

fn areastore_get_areas_for_pos(store: AreaStore, pos: vec::V3s16) -> vector[Area]:
    res: vector[Area] := []
    i := 0
    while i < store.areas.len():
        if area_contains_pos(store.areas[i], pos):
            res.push(store.areas[i])
        i = i + 1
    return res

fn areastore_get_areas_in_box(store: AreaStore, min_p: vec::V3s16, max_p: vec::V3s16) -> vector[Area]:
    res: vector[Area] := []
    i := 0
    while i < store.areas.len():
        if area_intersects_box(store.areas[i], min_p, max_p):
            res.push(store.areas[i])
        i = i + 1
    return res
