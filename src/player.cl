// Pure Cluster Player Base
// Translated from Luanti src/player.h and player.cpp

struct Player:
    name: string = ""
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    speed_x: float = 0.0
    speed_y: float = 0.0
    speed_z: float = 0.0
    yaw: float = 0.0
    pitch: float = 0.0
    hp: int = 20
    breath: int = 10
    is_alive: bool = true

fn player_new(name: string) -> Player:
    let mut p: Player = Player()
    p.name = name
    return p

fn player_set_pos(&p: Player, x: float, y: float, z: float) -> void:
    p.pos_x = x
    p.pos_y = y
    p.pos_z = z

fn player_get_pos_x(p: Player) -> float:
    return p.pos_x

fn player_get_pos_y(p: Player) -> float:
    return p.pos_y

fn player_get_pos_z(p: Player) -> float:
    return p.pos_z

fn player_damage(&p: Player, amount: int) -> int:
    p.hp = p.hp - amount
    if p.hp <= 0:
        p.hp = 0
        p.is_alive = false
    return p.hp
