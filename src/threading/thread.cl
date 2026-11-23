// Luanti / Minetest Thread Abstraction in Pure Cluster Language (.cl)

const THREAD_PRIORITY_LOWEST       := 0
const THREAD_PRIORITY_BELOW_NORMAL := 1
const THREAD_PRIORITY_NORMAL       := 2
const THREAD_PRIORITY_ABOVE_NORMAL := 3
const THREAD_PRIORITY_HIGHEST      := 4

struct Thread:
    name: string
    running: bool
    stop_requested: bool
    priority: int
    thread_id: int

fn thread_new(name: string) -> Thread:
    return Thread(
        name: name,
        running: false,
        stop_requested: false,
        priority: THREAD_PRIORITY_NORMAL,
        thread_id: 0
    )

fn thread_start(t: mut Thread):
    t.running = true
    t.stop_requested = false

fn thread_stop(t: mut Thread):
    t.stop_requested = true

fn thread_finish(t: mut Thread):
    t.running = false

fn thread_wait(t: mut Thread):
    while t.running:
        pass

fn thread_is_running(t: Thread) -> bool:
    return t.running

fn thread_stop_requested(t: Thread) -> bool:
    return t.stop_requested

fn thread_set_priority(t: mut Thread, prio: int) -> bool:
    if prio >= THREAD_PRIORITY_LOWEST and prio <= THREAD_PRIORITY_HIGHEST:
        t.priority = prio
        return true
    return false

fn thread_get_number_of_processors() -> int:
    return 4
