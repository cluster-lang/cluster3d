// Pure Cluster SSCSM Scripting Coordinator
// Translated from Luanti src/script/scripting_sscsm.h and scripting_sscsm.cpp

struct ScriptingSSCSM:
    is_active: bool = false
    events_dispatched: int = 0

fn scripting_sscsm_new() -> ScriptingSSCSM:
    let mut s: ScriptingSSCSM = ScriptingSSCSM()
    s.is_active = true
    return s

fn scripting_sscsm_dispatch_event(&s: ScriptingSSCSM, ev_type: int) -> void:
    s.events_dispatched = s.events_dispatched + 1
