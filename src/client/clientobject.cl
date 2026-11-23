// Pure Cluster Client Active Object Base
// Translated from Luanti src/client/clientobject.h

struct ClientActiveObject:
    id: int = 0
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    vel_x: float = 0.0
    vel_y: float = 0.0
    vel_z: float = 0.0
    yaw: float = 0.0
    pitch: float = 0.0
    light: int = 0
    is_player: bool = false
    parent_id: int = 0
    mesh_name: string = ""
    texture_name: string = ""
    to_be_removed: bool = false

fn cao_new(id: int, is_player: bool) -> ClientActiveObject:
    let cao: ClientActiveObject = ClientActiveObject()
    cao.id = id
    cao.is_player = is_player
    return cao

fn cao_step(&cao: ClientActiveObject, dtime: float) -> void:
    cao.pos_x = cao.pos_x + cao.vel_x * dtime
    cao.pos_y = cao.pos_y + cao.vel_y * dtime
    cao.pos_z = cao.pos_z + cao.vel_z * dtime

fn cao_set_pos(&cao: ClientActiveObject, x: float, y: float, z: float) -> void:
    cao.pos_x = x
    cao.pos_y = y
    cao.pos_z = z

fn cao_set_vel(&cao: ClientActiveObject, vx: float, vy: float, vz: float) -> void:
    cao.vel_x = vx
    cao.vel_y = vy
    cao.vel_z = vz
