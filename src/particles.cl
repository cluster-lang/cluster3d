// Pure Cluster Engine Particle Subsystem
// Translated from Luanti src/particles.h and particles.cpp

struct EngineParticle:
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    vel_x: float = 0.0
    vel_y: float = 0.0
    vel_z: float = 0.0
    acc_x: float = 0.0
    acc_y: float = -9.81
    acc_z: float = 0.0
    expiration_time: float = 1.0
    size: float = 1.0
    texture: string = "particle.png"

struct EngineParticleSpawner:
    id: int = 0
    amount: int = 10
    time: float = 1.0
    attached_id: int = 0

struct ParticleEngine:
    particles: vector[EngineParticle]
    spawners: vector[EngineParticleSpawner]
    next_spawner_id: int = 1

fn particle_engine_new() -> ParticleEngine:
    let pe: ParticleEngine = ParticleEngine()
    return pe

fn particle_engine_add_particle(&pe: ParticleEngine, p: EngineParticle) -> void:
    pe.particles.push(p)

fn particle_engine_add_spawner(&pe: ParticleEngine, amount: int, time: float) -> int:
    let id: int = pe.next_spawner_id
    pe.next_spawner_id = pe.next_spawner_id + 1
    let mut ps: EngineParticleSpawner = EngineParticleSpawner()
    ps.id = id
    ps.amount = amount
    ps.time = time
    pe.spawners.push(ps)
    return id

fn particle_engine_particle_count(pe: ParticleEngine) -> int:
    return len(pe.particles)

fn particle_engine_spawner_count(pe: ParticleEngine) -> int:
    return len(pe.spawners)
