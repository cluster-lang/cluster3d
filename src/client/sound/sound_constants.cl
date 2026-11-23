// Pure Cluster Sound Constants and Sound Specification
// Translated from Luanti src/client/sound/sound_constants.h and sound_spec.h

const SOUND_ID_INVALID: int = 0
const SOUND_SPACE_NODE: int = 0
const SOUND_SPACE_SPATIAL: int = 1
const SOUND_SPACE_STEREO: int = 2

struct SoundSpec:
    name: string = ""
    gain: float = 1.0
    pitch: float = 1.0
    fade: float = 0.0
    loop: bool = false
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0
    max_hear_distance: float = 32.0

fn create_sound_spec(name: string, gain: float, loop: bool) -> SoundSpec:
    let ss: SoundSpec = SoundSpec()
    ss.name = name
    ss.gain = gain
    ss.loop = loop
    return ss
