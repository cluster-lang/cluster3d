// Pure Cluster Server Environment
// Translated from Luanti src/serverenvironment.h and serverenvironment.cpp

import "environment" as env_base
import "remoteplayer" as rp
import "activeobject" as ao

struct ServerEnvironment:
    base_env: env_base.Environment
    players: vector[rp.RemotePlayer]
    active_objects: vector[ao.ActiveObject]
    active_blocks_count: int = 0

fn server_environment_new() -> ServerEnvironment:
    let mut se: ServerEnvironment = ServerEnvironment()
    se.base_env = env_base.environment_new()
    return se

fn server_environment_step(&se: ServerEnvironment, dtime: float) -> void:
    env_base.environment_step(se.base_env, dtime)

fn server_environment_add_player(&se: ServerEnvironment, player: rp.RemotePlayer) -> void:
    se.players.push(player)

fn server_environment_add_object(&se: ServerEnvironment, obj: ao.ActiveObject) -> void:
    se.active_objects.push(obj)

fn server_environment_get_player_count(se: ServerEnvironment) -> int:
    return len(se.players)

fn server_environment_get_object_count(se: ServerEnvironment) -> int:
    return len(se.active_objects)
