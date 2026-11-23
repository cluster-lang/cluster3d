// Pure Cluster Procedural Texture & Image Source
// Translated from Luanti src/client/imagesource.h and texturesource.h

import "imagefilters" as filt

struct TextureImage:
    name: string = ""
    width: int = 16
    height: int = 16
    pixels: vector[filt.PixelRGBA]

struct TextureSource:
    cache: map[string, TextureImage]
    next_id: int = 1

fn texture_source_new() -> TextureSource:
    let ts: TextureSource = TextureSource()
    return ts

fn texture_source_get_texture(&ts: TextureSource, name: string) -> TextureImage:
    if ts.cache.contains(name):
        return ts.cache[name]
    let mut img: TextureImage = TextureImage()
    img.name = name
    img.width = 16
    img.height = 16
    let i: int = 0
    while i < 256:
        let p: filt.PixelRGBA = filt.PixelRGBA()
        img.pixels.push(p)
        i = i + 1
    ts.cache[name] = img
    return img
