// Pure Cluster Playing Sound Instance
// Translated from Luanti src/client/sound/playing_sound.h and playing_sound.cpp

import "sound_constants" as sc

struct PlayingSound:
    id: int = 0
    name: string = ""
    gain: float = 1.0
    pitch: float = 1.0
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    is_looping: bool = false
    is_spatial: bool = false
    is_stopped: bool = false
    elapsed: float = 0.0
    duration: float = 1.0

fn playing_sound_new(id: int, spec: sc.SoundSpec, duration: float) -> PlayingSound:
    let ps: PlayingSound = PlayingSound()
    ps.id = id
    ps.name = spec.name
    ps.gain = spec.gain
    ps.pitch = spec.pitch
    ps.is_looping = spec.loop
    ps.pos_x = spec.pos_x
    ps.pos_y = spec.pos_y
    ps.pos_z = spec.pos_z
    ps.duration = duration
    return ps

fn playing_sound_step(&ps: PlayingSound, dtime: float) -> void:
    if ps.is_stopped:
        return
    ps.elapsed = ps.elapsed + dtime
    if ps.elapsed >= ps.duration:
        if ps.is_looping:
            ps.elapsed = 0.0
        else:
            ps.is_stopped = true

fn playing_sound_stop(&ps: PlayingSound) -> void:
    ps.is_stopped = true
