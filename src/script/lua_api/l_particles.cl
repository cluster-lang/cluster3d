// Pure Cluster Lua API Particles Bindings
// Translated from Luanti src/script/lua_api/l_particles.h and l_particles.cpp

struct LuaParticleSpawner:
    id: int = 0
    amount: int = 10
    time: float = 1.0
    minpos_x: float = 0.0
    minpos_y: float = 0.0
    minpos_z: float = 0.0
    maxpos_x: float = 0.0
    maxpos_y: float = 0.0
    maxpos_z: float = 0.0
    texture: string = ""

struct LuaParticlesApi:
    next_id: int = 1
    spawners: vector[LuaParticleSpawner]

fn lua_particles_api_new() -> LuaParticlesApi:
    let api: LuaParticlesApi = LuaParticlesApi()
    return api

fn lua_particles_add_spawner(&api: LuaParticlesApi, amount: int, time: float, texture: string) -> int:
    let id: int = api.next_id
    api.next_id = api.next_id + 1
    let mut spawner: LuaParticleSpawner = LuaParticleSpawner()
    spawner.id = id
    spawner.amount = amount
    spawner.time = time
    spawner.texture = texture
    api.spawners.push(spawner)
    return id

fn lua_particles_delete_spawner(&api: LuaParticlesApi, id: int) -> bool:
    let n: int = len(api.spawners)
    let mut i: int = 0
    while i < n:
        if api.spawners[i].id == id:
            return true
        i = i + 1
    return false
