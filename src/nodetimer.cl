// Pure Cluster Node Timers
// Translated from Luanti src/nodetimer.h and nodetimer.cpp

struct NodeTimer:
    pos_x: int = 0
    pos_y: int = 0
    pos_z: int = 0
    timeout: float = 0.0
    elapsed: float = 0.0

struct NodeTimerList:
    timers: vector[NodeTimer]

fn nodetimer_list_new() -> NodeTimerList:
    let ntl: NodeTimerList = NodeTimerList()
    return ntl

fn nodetimer_list_set(&ntl: NodeTimerList, x: int, y: int, z: int, timeout: float, elapsed: float) -> void:
    let mut nt: NodeTimer = NodeTimer()
    nt.pos_x = x
    nt.pos_y = y
    nt.pos_z = z
    nt.timeout = timeout
    nt.elapsed = elapsed
    ntl.timers.push(nt)

fn nodetimer_list_step(&ntl: NodeTimerList, dtime: float) -> int:
    let n: int = len(ntl.timers)
    let mut triggered: int = 0
    let mut i: int = 0
    while i < n:
        ntl.timers[i].elapsed = ntl.timers[i].elapsed + dtime
        if ntl.timers[i].elapsed >= ntl.timers[i].timeout:
            triggered = triggered + 1
        i = i + 1
    return triggered

fn nodetimer_list_count(ntl: NodeTimerList) -> int:
    return len(ntl.timers)
