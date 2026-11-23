// Pure Cluster Shadow Shader Uniform Callbacks
// Translated from Luanti src/client/shadows/shadowsshadercallbacks.h and shadowsshadercallbacks.cpp

struct ShadowShaderCallbacks:
    shadow_map_texture_unit: int = 4
    depth_bias: float = 0.002
    normal_offset_bias: float = 0.05
    fade_distance: float = 120.0

fn shadow_callbacks_new() -> ShadowShaderCallbacks:
    let sc: ShadowShaderCallbacks = ShadowShaderCallbacks()
    return sc
