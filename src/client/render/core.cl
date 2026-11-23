// Pure Cluster Rendering Core
// Translated from Luanti src/client/render/core.h and core.cpp

import "pipeline" as rp

struct RenderingCore:
    pipeline: rp.RenderPipeline = rp.RenderPipeline()
    virtual_scale_x: float = 1.0
    virtual_scale_y: float = 1.0
    view_width: int = 1920
    view_height: int = 1080

fn rendering_core_new() -> RenderingCore:
    let rc: RenderingCore = RenderingCore()
    rc.pipeline = rp.render_pipeline_new()
    return rc

fn rendering_core_draw_all(&rc: RenderingCore) -> int:
    return rp.render_pipeline_render(rc.pipeline)
