// Pure Cluster Client Simple Object (Particles, Sparks, Smoke)
// Translated from Luanti src/client/content_cso.h

struct ClientSimpleObject:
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
    to_be_removed: bool = false
    texture: string = ""

fn cso_new(x: float, y: float, z: float, vx: float, vy: float, vz: float, life: float) -> ClientSimpleObject:
    let cso: ClientSimpleObject = ClientSimpleObject()
    cso.pos_x = x
    cso.pos_y = y
    cso.pos_z = z
    cso.vel_x = vx
    cso.vel_y = vy
    cso.vel_z = vz
    cso.lifetime = life
    return cso

fn cso_step(&cso: ClientSimpleObject, dtime: float) -> void:
    cso.age = cso.age + dtime
    if cso.age >= cso.lifetime:
        cso.to_be_removed = true
        return
    cso.vel_x = cso.vel_x + cso.acc_x * dtime
    cso.vel_y = cso.vel_y + cso.acc_y * dtime
    cso.vel_z = cso.vel_z + cso.acc_z * dtime
    cso.pos_x = cso.pos_x + cso.vel_x * dtime
    cso.pos_y = cso.pos_y + cso.vel_y * dtime
    cso.pos_z = cso.pos_z + cso.vel_z * dtime
