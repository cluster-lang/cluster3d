// Pure Cluster GUI Scaling & Filter Pipeline
// Translated from Luanti src/client/guiscalingfilter.h and guiscalingfilter.cpp

struct GuiScalingFilter:
    gui_scaling: float = 1.0

fn gui_scaler_new(scale: float) -> GuiScalingFilter:
    let gsf: GuiScalingFilter = GuiScalingFilter()
    if scale > 0.1:
        gsf.gui_scaling = scale
    return gsf

fn gui_scaler_scale_coord(gsf: GuiScalingFilter, val: int) -> int:
    return int(float(val) * gsf.gui_scaling)
