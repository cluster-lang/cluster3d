// Pure Cluster Sound Specification
// Translated from Luanti src/sound_spec.h and sound_spec.cpp

struct SimpleSoundSpec:
    name: string = ""
    gain: float = 1.0
    pitch: float = 1.0
    fade: float = 0.0
    loop: bool = false

fn sound_spec_new(name: string, gain: float, pitch: float) -> SimpleSoundSpec:
    let mut ss: SimpleSoundSpec = SimpleSoundSpec()
    ss.name = name
    ss.gain = gain
    ss.pitch = pitch
    return ss

fn sound_spec_is_valid(ss: SimpleSoundSpec) -> bool:
    return len(ss.name) > 0 and ss.gain > 0.0

fn sound_spec_get_gain(ss: SimpleSoundSpec) -> float:
    return ss.gain

fn sound_spec_get_pitch(ss: SimpleSoundSpec) -> float:
    return ss.pitch
