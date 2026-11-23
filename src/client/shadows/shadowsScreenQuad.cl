// Pure Cluster Shadow Fullscreen Quad Pass
// Translated from Luanti src/client/shadows/shadowsScreenQuad.h and shadowsScreenQuad.cpp

struct ShadowScreenQuad:
    initialized: bool = true
    blur_passes: int = 2

fn shadow_screen_quad_new() -> ShadowScreenQuad:
    let ssq: ShadowScreenQuad = ShadowScreenQuad()
    return ssq
