// Pure Cluster Shadow Map Renderer
// Translated from Luanti src/client/shadows/dynamicshadowsrender.h and dynamicshadowsrender.cpp

import "dynamicshadows" as ds

struct ShadowRenderer:
    light: ds.DirectionalLight = ds.DirectionalLight()
    enabled: bool = true
    shadow_intensity: float = 0.5
    bias: float = 0.005
    framebuffer_width: int = 1024
    framebuffer_height: int = 1024

fn shadow_renderer_new(res: int) -> ShadowRenderer:
    let sr: ShadowRenderer = ShadowRenderer()
    sr.light = ds.directional_light_new(res)
    sr.framebuffer_width = res
    sr.framebuffer_height = res
    return sr

fn shadow_renderer_render(&sr: ShadowRenderer, cam_x: float, cam_y: float, cam_z: float) -> void:
    if not sr.enabled:
        return
    ds.directional_light_update_pos(sr.light, cam_x, cam_y, cam_z)
