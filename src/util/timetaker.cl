// Luanti / Minetest Performance Timing & Latency Profiling in Pure Cluster Language (.cl)

const PRECISION_SECONDS := 0
const PRECISION_MILLI   := 1
const PRECISION_MICRO   := 2

struct TimeTaker:
    name: string
    precision_mode: int
    start_time: int
    running: bool

fn timetaker_new(name: string, prec: int) -> TimeTaker:
    t := TimeTaker(
        name: name,
        precision_mode: prec,
        start_time: 0,
        running: true
    )
    return t

fn timetaker_elapsed_ms(timer: TimeTaker, current_time: int) -> int:
    if current_time >= timer.start_time:
        return current_time - timer.start_time
    return 0

fn timetaker_format_report(timer: TimeTaker, current_time: int) -> string:
    elapsed := timetaker_elapsed_ms(timer, current_time)
    unit := "ms"
    if timer.precision_mode == PRECISION_SECONDS:
        unit = "s"
    elif timer.precision_mode == PRECISION_MICRO:
        unit = "us"
    return timer.name + ": " + str(elapsed) + unit
