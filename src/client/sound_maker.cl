// Pure Cluster Player Sound Maker
// Translated from Luanti src/client/sound_maker.h and sound_maker.cpp

import "sound/sound_constants" as sc
import "sound/proxy_sound_manager" as psm

struct SoundMaker:
    snd: psm.ProxySoundManager = psm.ProxySoundManager()
    step_timer: float = 0.0
    makes_footstep_sound: bool = true
    step_sound_name: string = "default_footstep"
    dig_sound_name: string = "default_dig_crumbly"
    punch_sound_name: string = "player_punch"

fn sound_maker_new() -> SoundMaker:
    let sm: SoundMaker = SoundMaker()
    sm.snd = psm.proxy_sound_manager_new()
    return sm

fn sound_maker_on_dig(&sm: SoundMaker) -> void:
    let spec: sc.SoundSpec = sc.create_sound_spec(sm.dig_sound_name, 0.8, false)
    psm.proxy_sound_manager_play_sound(sm.snd, spec)

fn sound_maker_on_punch(&sm: SoundMaker) -> void:
    let spec: sc.SoundSpec = sc.create_sound_spec(sm.punch_sound_name, 0.7, false)
    psm.proxy_sound_manager_play_sound(sm.snd, spec)
