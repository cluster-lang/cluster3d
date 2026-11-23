// Pure Cluster Post-Processing Second Stage
// Translated from Luanti src/client/render/secondstage.h and secondstage.cpp

struct SecondStagePipeline:
    bloom_enabled: bool = false
    bloom_intensity: float = 0.2
    vignette_enabled: bool = false
    vignette_radius: float = 0.8
    tonemapping: int = 1

fn second_stage_new() -> SecondStagePipeline:
    let ss: SecondStagePipeline = SecondStagePipeline()
    return ss
