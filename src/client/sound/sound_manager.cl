// Pure Cluster Sound Manager
// Translated from Luanti src/client/sound/sound_manager.h and sound_manager.cpp

import "sound_constants" as sc
import "playing_sound" as ps

struct SoundManager:
    next_sound_id: int = 1
    active_sounds: map[int, ps.PlayingSound]
    listener_pos_x: float = 0.0
    listener_pos_y: float = 0.0
    listener_pos_z: float = 0.0
    master_volume: float = 1.0

fn sound_manager_new() -> SoundManager:
    let sm: SoundManager = SoundManager()
    return sm

fn sound_manager_play_sound(&sm: SoundManager, spec: sc.SoundSpec) -> int:
    let id: int = sm.next_sound_id
    sm.next_sound_id = sm.next_sound_id + 1
    let sound: ps.PlayingSound = ps.playing_sound_new(id, spec, 1.0)
    sm.active_sounds[id] = sound
    return id

fn sound_manager_stop_sound(&sm: SoundManager, id: int) -> void:
    if sm.active_sounds.contains(id):
        sm.active_sounds.erase(id)

fn sound_manager_step(&sm: SoundManager, dtime: float) -> void:
    let mut stopped_ids: vector[int] = []
    for id, cur_sound in sm.active_sounds:
        let mut sound: ps.PlayingSound = cur_sound
        ps.playing_sound_step(sound, dtime)
        if sound.is_stopped:
            stopped_ids.push(id)
        else:
            sm.active_sounds[id] = sound

    let i: int = 0
    while i < stopped_ids.size():
        sm.active_sounds.erase(stopped_ids[i])
        i = i + 1
