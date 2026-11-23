// Pure Cluster Engine Portability Layer
// Translated from Luanti src/porting.h and porting.cpp

struct PortingContext:
    simulated_time_ms: int = 1000
    num_processors: int = 8

fn porting_new() -> PortingContext:
    let pc: PortingContext = PortingContext()
    return pc

fn porting_get_time_ms(&pc: PortingContext) -> int:
    return pc.simulated_time_ms

fn porting_sleep_ms(&pc: PortingContext, ms: int) -> void:
    pc.simulated_time_ms = pc.simulated_time_ms + ms

fn porting_get_processor_count(&pc: PortingContext) -> int:
    return pc.num_processors
