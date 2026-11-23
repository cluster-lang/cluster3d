// Pure Cluster SSCSM Controller
// Translated from Luanti src/script/sscsm/sscsm_controller.h and sscsm_controller.cpp

struct SSCSMController:
    is_active: bool = false
    queued_events_count: int = 0
    dispatched_events_count: int = 0

fn sscsm_controller_new() -> SSCSMController:
    let mut ctrl: SSCSMController = SSCSMController()
    ctrl.is_active = true
    return ctrl

fn sscsm_controller_post_event(&ctrl: SSCSMController, ev_type: int) -> void:
    ctrl.queued_events_count = ctrl.queued_events_count + 1

fn sscsm_controller_step(&ctrl: SSCSMController) -> int:
    if not ctrl.is_active:
        return 0
    let dispatched: int = ctrl.queued_events_count
    ctrl.dispatched_events_count = ctrl.dispatched_events_count + dispatched
    ctrl.queued_events_count = 0
    return dispatched

fn sscsm_controller_shutdown(&ctrl: SSCSMController) -> void:
    ctrl.is_active = false
