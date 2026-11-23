// Pure Cluster Stereo / VR Rendering Mode
// Translated from Luanti src/client/render/stereo.h and sidebyside.h

const STEREO_NONE: int = 0
const STEREO_ANAGLYPH: int = 1
const STEREO_SIDE_BY_SIDE: int = 2
const STEREO_INTERLACED: int = 3

struct StereoConfig:
    mode: int = 0
    eye_separation: float = 0.065
    focal_distance: float = 2.0

fn stereo_config_new(mode: int) -> StereoConfig:
    let sc: StereoConfig = StereoConfig()
    sc.mode = mode
    return sc

fn stereo_is_active(sc: StereoConfig) -> bool:
    return sc.mode != STEREO_NONE
