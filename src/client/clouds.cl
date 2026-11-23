// Pure Cluster Volumetric Cloud System
// Translated from Luanti src/client/clouds.h and clouds.cpp

struct CloudParams:
    density: float = 0.4
    color_bright_r: int = 240
    color_bright_g: int = 240
    color_bright_b: int = 255
    color_ambient_r: int = 150
    color_ambient_g: int = 160
    color_ambient_b: int = 180
    thickness: float = 16.0
    height: float = 120.0
    speed_x: float = 1.0
    speed_z: float = 0.0

struct Clouds:
    params: CloudParams = CloudParams()
    offset_x: float = 0.0
    offset_z: float = 0.0
    visible: bool = true

fn clouds_new(height: float, density: float) -> Clouds:
    let c: Clouds = Clouds()
    c.params.height = height
    c.params.density = density
    return c

fn clouds_step(&c: Clouds, dtime: float) -> void:
    c.offset_x = c.offset_x + c.params.speed_x * dtime
    c.offset_z = c.offset_z + c.params.speed_z * dtime
