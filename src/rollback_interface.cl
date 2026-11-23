// Pure Cluster Rollback Interface
// Translated from Luanti src/rollback_interface.h and rollback_interface.cpp

struct RollbackNodeAction:
    actor: string = ""
    pos_x: int = 0
    pos_y: int = 0
    pos_z: int = 0
    old_node: string = "air"
    new_node: string = "default:stone"
    timestamp: int = 0

struct RollbackManager:
    log_actions: vector[RollbackNodeAction]
    is_enabled: bool = true

fn rollback_manager_new() -> RollbackManager:
    let rm: RollbackManager = RollbackManager()
    return rm

fn rollback_manager_log_action(&rm: RollbackManager, actor: string, x: int, y: int, z: int, old_n: string, new_n: string, ts: int) -> void:
    if not rm.is_enabled:
        return
    let mut act: RollbackNodeAction = RollbackNodeAction()
    act.actor = actor
    act.pos_x = x
    act.pos_y = y
    act.pos_z = z
    act.old_node = old_n
    act.new_node = new_n
    act.timestamp = ts
    rm.log_actions.push(act)

fn rollback_manager_get_action_count(rm: RollbackManager) -> int:
    return len(rm.log_actions)

fn rollback_manager_revert_actor(&rm: RollbackManager, actor: string) -> int:
    let n: int = len(rm.log_actions)
    let mut count: int = 0
    let mut i: int = 0
    while i < n:
        if rm.log_actions[i].actor == actor:
            count = count + 1
        i = i + 1
    return count
