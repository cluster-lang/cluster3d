// Pure Cluster Particle Engine
// Translated from Luanti src/client/particles.h and particles.cpp

struct Particle:
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    vel_x: float = 0.0
    vel_y: float = 0.0
    vel_z: float = 0.0
    acc_x: float = 0.0
    acc_y: float = -9.81
    acc_z: float = 0.0
    lifetime: float = 1.0
    age: float = 0.0
    size: float = 1.0
    texture: string = ""
    glow: int = 0
    collides_with_world: bool = true
    is_dead: bool = false

fn particle_step(&p: Particle, dtime: float) -> void:
    p.age = p.age + dtime
    if p.age >= p.lifetime:
        p.is_dead = true
        return
    p.vel_x = p.vel_x + p.acc_x * dtime
    p.vel_y = p.vel_y + p.acc_y * dtime
    p.vel_z = p.vel_z + p.acc_z * dtime
    p.pos_x = p.pos_x + p.vel_x * dtime
    p.pos_y = p.pos_y + p.vel_y * dtime
    p.pos_z = p.pos_z + p.vel_z * dtime

struct ParticleSpawner:
    id: int = 0
    amount: int = 10
    time: float = 1.0
    min_pos_x: float = 0.0
    min_pos_y: float = 0.0
    min_pos_z: float = 0.0
    max_pos_x: float = 0.0
    max_pos_y: float = 0.0
    max_pos_z: float = 0.0
    min_vel_x: float = -1.0
    min_vel_y: float = 1.0
    min_vel_z: float = -1.0
    max_vel_x: float = 1.0
    max_vel_y: float = 3.0
    max_vel_z: float = 1.0
    min_acc_x: float = 0.0
    min_acc_y: float = -9.81
    min_acc_z: float = 0.0
    max_acc_x: float = 0.0
    max_acc_y: float = -9.81
    max_acc_z: float = 0.0
    min_lifetime: float = 0.5
    max_lifetime: float = 1.5
    min_size: float = 1.0
    max_size: float = 2.0
    collision_detection: bool = true
    texture: string = ""
    attached_id: int = 0
    elapsed: float = 0.0

struct ParticleManager:
    particles: vector[Particle]
    spawners: map[int, ParticleSpawner]

fn particle_manager_new() -> ParticleManager:
    let pm: ParticleManager = ParticleManager()
    return pm

fn particle_manager_add_particle(&pm: ParticleManager, p: Particle) -> void:
    pm.particles.push(p)

fn particle_manager_step(&pm: ParticleManager, dtime: float) -> void:
    let mut next_particles: vector[Particle] = []
    let i: int = 0
    while i < pm.particles.size():
        let mut p: Particle = pm.particles[i]
        particle_step(p, dtime)
        if not p.is_dead:
            next_particles.push(p)
        i = i + 1
    pm.particles = next_particles

fn particle_manager_count(pm: ParticleManager) -> int:
    return pm.particles.size()
