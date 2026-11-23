// Pure Cluster Audio Buffer Data
// Translated from Luanti src/client/sound/sound_data.h and sound_data.cpp

struct SoundData:
    name: string = ""
    sample_rate: int = 44100
    channels: int = 2
    bits_per_sample: int = 16
    duration_seconds: float = 1.0
    is_stream: bool = false
    raw_bytes: string = ""

fn create_sound_data(name: string, duration: float) -> SoundData:
    let sd: SoundData = SoundData()
    sd.name = name
    sd.duration_seconds = duration
    return sd
