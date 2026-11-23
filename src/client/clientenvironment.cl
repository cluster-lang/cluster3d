// Pure Cluster Client Environment
// Translated from Luanti src/client/clientenvironment.h

import "clientobject" as co
import "content_cso" as cso
import "localplayer" as lp

struct ClientEnvironment:
    player: lp.LocalPlayer = lp.LocalPlayer()
    active_objects: map[int, co.ClientActiveObject]
    simple_objects: vector[cso.ClientSimpleObject]
    day_night_ratio: int = 1000
    time_of_day: float = 0.5

fn client_env_new(player_name: string) -> ClientEnvironment:
    let mut c_env: ClientEnvironment = ClientEnvironment()
    c_env.player = lp.local_player_new(player_name)
    return c_env

fn client_env_add_active_object(&c_env: ClientEnvironment, obj: co.ClientActiveObject) -> void:
    c_env.active_objects[obj.id] = obj

fn client_env_remove_active_object(&c_env: ClientEnvironment, id: int) -> void:
    if c_env.active_objects.contains(id):
        c_env.active_objects.erase(id)

fn client_env_get_active_object(c_env: ClientEnvironment, id: int) -> co.ClientActiveObject:
    if c_env.active_objects.contains(id):
        return c_env.active_objects[id]
    let dummy: co.ClientActiveObject = co.ClientActiveObject()
    return dummy

fn client_env_step(&c_env: ClientEnvironment, dtime: float) -> void:
    lp.local_player_apply_movement(c_env.player, dtime)

    for id, mut_obj in c_env.active_objects:
        let mut obj: co.ClientActiveObject = mut_obj
        co.cao_step(obj, dtime)
        c_env.active_objects[id] = obj

    let mut next_csos: vector[cso.ClientSimpleObject] = []
    let i: int = 0
    while i < c_env.simple_objects.size():
        let mut obj: cso.ClientSimpleObject = c_env.simple_objects[i]
        cso.cso_step(obj, dtime)
        if not obj.to_be_removed:
            next_csos.push(obj)
        i = i + 1
    c_env.simple_objects = next_csos
