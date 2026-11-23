// Pure Cluster Lua API Rollback Bindings
// Translated from Luanti src/script/lua_api/l_rollback.h and l_rollback.cpp

struct LuaRollbackAction:
    actor: string = ""
    pos_str: string = ""
    old_node: string = ""
    new_node: string = ""
    timestamp: int = 0

struct LuaRollbackApi:
    actions: vector[LuaRollbackAction]

fn lua_rollback_api_new() -> LuaRollbackApi:
    let api: LuaRollbackApi = LuaRollbackApi()
    return api

fn lua_rollback_record(&api: LuaRollbackApi, actor: string, pos_str: string, old_node: string, new_node: string, timestamp: int) -> void:
    let mut act: LuaRollbackAction = LuaRollbackAction()
    act.actor = actor
    act.pos_str = pos_str
    act.old_node = old_node
    act.new_node = new_node
    act.timestamp = timestamp
    api.actions.push(act)

fn lua_rollback_get_last_actor(&api: LuaRollbackApi, pos_str: string) -> string:
    let n: int = len(api.actions)
    let mut i: int = n - 1
    while i >= 0:
        if api.actions[i].pos_str == pos_str:
            return api.actions[i].actor
        i = i - 1
    return ""

fn lua_rollback_revert_actions_by(&api: LuaRollbackApi, actor: string) -> int:
    let n: int = len(api.actions)
    let mut count: int = 0
    let mut i: int = 0
    while i < n:
        if api.actions[i].actor == actor:
            count = count + 1
        i = i + 1
    return count
