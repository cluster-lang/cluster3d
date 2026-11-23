// Pure Cluster Rendering Engine & Display Coordinator
// Translated from Luanti src/client/renderingengine.h and renderingengine.cpp

import "render/core" as rcore

struct FpsControl:
    target_fps: int = 60
    last_frame_time_us: int = 0
    frame_dtime: float = 0.0166

struct RenderingEngine:
    window_width: int = 1280
    window_height: int = 720
    fullscreen: bool = false
    vsync: bool = true
    fps_ctrl: FpsControl = FpsControl()
    core: rcore.RenderingCore = rcore.RenderingCore()
    driver_name: string = "ClusterGL"

fn rendering_engine_new(w: int, h: int) -> RenderingEngine:
    let re: RenderingEngine = RenderingEngine()
    re.window_width = w
    re.window_height = h
    re.core = rcore.rendering_core_new()
    re.core.view_width = w
    re.core.view_height = h
    return re

fn rendering_engine_draw_frame(&re: RenderingEngine, dtime: float) -> int:
    re.fps_ctrl.frame_dtime = dtime
    return rcore.rendering_core_draw_all(re.core)
