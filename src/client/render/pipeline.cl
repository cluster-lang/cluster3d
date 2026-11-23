// Pure Cluster Render Pipeline
// Translated from Luanti src/client/render/pipeline.h and pipeline.cpp

struct PipelineContext:
    target_width: int = 1920
    target_height: int = 1080
    clear_r: int = 0
    clear_g: int = 0
    clear_b: int = 0
    show_hud: bool = true
    draw_wield_tool: bool = true
    draw_crosshair: bool = true

struct RenderStep:
    name: string = "unnamed_pass"
    enabled: bool = true
    order: int = 0

struct RenderPipeline:
    steps: vector[RenderStep]
    context: PipelineContext = PipelineContext()
    current_fps: float = 60.0

fn render_pipeline_new() -> RenderPipeline:
    let rp: RenderPipeline = RenderPipeline()
    let mut s1: RenderStep = RenderStep()
    s1.name = "world_pass"
    s1.order = 10
    let mut s2: RenderStep = RenderStep()
    s2.name = "wield_pass"
    s2.order = 20
    let mut s3: RenderStep = RenderStep()
    s3.name = "hud_pass"
    s3.order = 30
    rp.steps.push(s1)
    rp.steps.push(s2)
    rp.steps.push(s3)
    return rp

fn render_pipeline_add_step(&rp: RenderPipeline, step: RenderStep) -> void:
    rp.steps.push(step)

fn render_pipeline_render(&rp: RenderPipeline) -> int:
    let count: int = 0
    let i: int = 0
    while i < rp.steps.size():
        if rp.steps[i].enabled:
            count = count + 1
        i = i + 1
    return count
