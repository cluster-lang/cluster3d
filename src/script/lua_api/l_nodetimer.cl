// Pure Cluster Lua API NodeTimer Bindings
// Translated from Luanti src/script/lua_api/l_nodetimer.h and l_nodetimer.cpp

struct LuaNodeTimer:
    pos_key: string = "0,0,0"
    timeout: float = 0.0
    elapsed: float = 0.0
    active: bool = false

fn lua_nodetimer_new(pos: string) -> LuaNodeTimer:
    let mut timer: LuaNodeTimer = LuaNodeTimer()
    timer.pos_key = pos
    return timer

fn lua_nodetimer_start(&timer: LuaNodeTimer, timeout_sec: float) -> void:
    timer.timeout = timeout_sec
    timer.elapsed = 0.0
    timer.active = true

fn lua_nodetimer_stop(&timer: LuaNodeTimer) -> void:
    timer.active = false
    timer.timeout = 0.0
    timer.elapsed = 0.0

fn lua_nodetimer_is_active(&timer: LuaNodeTimer) -> bool:
    return timer.active

fn lua_nodetimer_get_timeout(&timer: LuaNodeTimer) -> float:
    return timer.timeout

fn lua_nodetimer_get_elapsed(&timer: LuaNodeTimer) -> float:
    return timer.elapsed

fn lua_nodetimer_step(&timer: LuaNodeTimer, dtime: float) -> bool:
    if not timer.active:
        return false
    timer.elapsed = timer.elapsed + dtime
    if timer.elapsed >= timer.timeout:
        timer.active = false
        return true
    return false
