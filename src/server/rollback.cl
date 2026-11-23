// Luanti / Minetest Rollback Action Logger in Pure Cluster Language (.cl)

import "math/vector3" as vec

const ROLLBACK_NODE_SET  := 1
const ROLLBACK_INVENTORY := 2

struct RollbackAction:
    action_type: int
    actor: string
    pos: vec::V3s16
    old_node: string
    new_node: string
    timestamp: int

struct RollbackManager:
    actions: vector[RollbackAction]

fn rollback_manager_new() -> RollbackManager:
    a: vector[RollbackAction] := []
    return RollbackManager(actions: a)

fn rollback_log_node_set(mgr: mut RollbackManager, actor: string, pos: vec::V3s16, old_node: string, new_node: string, t: int):
    act := RollbackAction(
        action_type: ROLLBACK_NODE_SET,
        actor: actor,
        pos: pos,
        old_node: old_node,
        new_node: new_node,
        timestamp: t
    )
    mgr.actions.push(act)

fn rollback_get_actions_by_actor(mgr: RollbackManager, actor: string) -> vector[RollbackAction]:
    res: vector[RollbackAction] := []
    i := 0
    while i < mgr.actions.len():
        if mgr.actions[i].actor == actor:
            res.push(mgr.actions[i])
        i = i + 1
    return res
