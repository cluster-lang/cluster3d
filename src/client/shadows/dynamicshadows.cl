// Pure Cluster Dynamic Directional Shadows
// Translated from Luanti src/client/shadows/dynamicshadows.h and dynamicshadows.cpp

struct ShadowFrustum:
    z_near: float = 1.0
    z_far: float = 150.0
    radius: float = 64.0
    pos_x: float = 0.0
    pos_y: float = 0.0
    pos_z: float = 0.0

struct DirectionalLight:
    shadow_map_resolution: int = 1024
    dir_x: float = 0.5
    dir_y: float = -0.8
    dir_z: float = 0.3
    frustum: ShadowFrustum = ShadowFrustum()
    light_r: float = 1.0
    light_g: float = 0.95
    light_b: float = 0.9

fn directional_light_new(res: int) -> DirectionalLight:
    let dl: DirectionalLight = DirectionalLight()
    dl.shadow_map_resolution = res
    return dl

fn directional_light_update_pos(&dl: DirectionalLight, cam_x: float, cam_y: float, cam_z: float) -> void:
    dl.frustum.pos_x = cam_x - dl.dir_x * 50.0
    dl.frustum.pos_y = cam_y - dl.dir_y * 50.0
    dl.frustum.pos_z = cam_z - dl.dir_z * 50.0
