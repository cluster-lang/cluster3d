// Luanti / Minetest Server Active Object Spatial Manager in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "server/serveractiveobject" as sao

struct ServerActiveObjectMgr:
    next_id: int
    objects: map[int, sao::ServerActiveObject]
    active_ids: vector[int]

fn sao_mgr_new() -> ServerActiveObjectMgr:
    objs: map[int, sao::ServerActiveObject] := {}
    ids: vector[int] := []
    return ServerActiveObjectMgr(next_id: 1, objects: objs, active_ids: ids)

fn sao_mgr_register(mgr: mut ServerActiveObjectMgr, obj: mut sao::ServerActiveObject) -> int:
    assigned_id := mgr.next_id
    mgr.next_id = mgr.next_id + 1
    obj.id = assigned_id
    mgr.objects[assigned_id] = obj
    mgr.active_ids.push(assigned_id)
    return assigned_id

fn sao_mgr_get(mgr: ServerActiveObjectMgr, id: int) -> sao::ServerActiveObject:
    if id in mgr.objects:
        return mgr.objects[id]
    return sao::sao_new(0, 0, vec::v3s16_new(0, 0, 0))

fn sao_mgr_remove(mgr: mut ServerActiveObjectMgr, id: int) -> bool:
    if id in mgr.objects and mgr.objects[id].is_active:
        mgr.objects[id].is_active = false
        mgr.objects[id].marked_for_removal = true
        return true
    return false

fn sao_mgr_count(mgr: ServerActiveObjectMgr) -> int:
    cnt := 0
    i := 0
    while i < mgr.active_ids.len():
        id := mgr.active_ids[i]
        if id in mgr.objects and mgr.objects[id].is_active:
            cnt = cnt + 1
        i = i + 1
    return cnt
