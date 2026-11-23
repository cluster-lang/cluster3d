// Pure Cluster OGG Vorbis Audio Stream Wrapper
// Translated from Luanti src/client/sound/ogg_file.h and ogg_file.cpp

import "sound_data" as sdata

struct OggFileDecoder:
    filepath: string = ""
    is_open: bool = false
    total_samples: int = 0

fn ogg_decoder_new(path: string) -> OggFileDecoder:
    let dec: OggFileDecoder = OggFileDecoder()
    dec.filepath = path
    dec.is_open = true
    dec.total_samples = 44100
    return dec
