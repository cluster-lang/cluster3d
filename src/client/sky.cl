// Pure Cluster Sky and Atmospheric Renderer
// Translated from Luanti src/client/sky.h and sky.cpp

struct SkyColor:
    r: int = 128
    g: int = 180
    b: int = 255
    a: int = 255

struct Sky:
    time_of_day: float = 0.5
    brightness: float = 1.0
    sun_visible: bool = true
    moon_visible: bool = false
    stars_visible: bool = false
    sun_texture: string = "sun.png"
    moon_texture: string = "moon.png"
    sky_color: SkyColor = SkyColor()
    horizon_color: SkyColor = SkyColor()
    cloud_color: SkyColor = SkyColor()

fn sky_update(&s: Sky, time: float) -> void:
    s.time_of_day = time
    if time >= 0.2 and time <= 0.8:
        s.sun_visible = true
        s.moon_visible = false
        s.stars_visible = false
        if time >= 0.3 and time <= 0.7:
            s.brightness = 1.0
            s.sky_color.r = 135
            s.sky_color.g = 206
            s.sky_color.b = 235
        else:
            s.brightness = 0.6
            s.sky_color.r = 255
            s.sky_color.g = 140
            s.sky_color.b = 80
    else:
        s.sun_visible = false
        s.moon_visible = true
        s.stars_visible = true
        s.brightness = 0.15
        s.sky_color.r = 10
        s.sky_color.g = 15
        s.sky_color.b = 30

fn sky_new() -> Sky:
    let s: Sky = Sky()
    sky_update(s, 0.5)
    return s
