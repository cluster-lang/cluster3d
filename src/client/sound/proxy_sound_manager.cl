// Pure Cluster Proxy Sound Manager
// Translated from Luanti src/client/sound/proxy_sound_manager.h and proxy_sound_manager.cpp

import "sound_manager" as sm
import "sound_constants" as sc

struct ProxySoundManager:
    backend: sm.SoundManager = sm.SoundManager()

fn proxy_sound_manager_new() -> ProxySoundManager:
    let psm: ProxySoundManager = ProxySoundManager()
    psm.backend = sm.sound_manager_new()
    return psm

fn proxy_sound_manager_play_sound(&psm: ProxySoundManager, spec: sc.SoundSpec) -> int:
    return sm.sound_manager_play_sound(psm.backend, spec)

fn proxy_sound_manager_stop_sound(&psm: ProxySoundManager, id: int) -> void:
    sm.sound_manager_stop_sound(psm.backend, id)

fn proxy_sound_manager_step(&psm: ProxySoundManager, dtime: float) -> void:
    sm.sound_manager_step(psm.backend, dtime)
