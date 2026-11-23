// Luanti Pure Cluster Port
// profilergraph: Real-time FPS, latency, and memory performance graphs

struct GraphMeta:
    min_val: float
    max_val: float
    color: string

struct ProfilerGraph:
    log_entries: vector[map[string, float]]
    max_size: int

fn create_profiler_graph(max_size: int) -> ProfilerGraph:
    entries: vector[map[string, float]] := []
    return ProfilerGraph(
        log_entries: entries,
        max_size: max_size
    )

fn profiler_graph_put(pg: mut ProfilerGraph, values: map[string, float]):
    pg.log_entries.append(values)
    while len(pg.log_entries) > pg.max_size:
        pg.log_entries.pop(0)

fn profiler_graph_get_metric_meta(pg: ProfilerGraph, metric_name: string) -> GraphMeta:
    let min_v: float = 999999999.0
    let max_v: float = -999999999.0
    let found: bool = false
    let i: int = 0
    let n: int = len(pg.log_entries)
    while i < n:
        let d := pg.log_entries[i]
        if metric_name in d:
            let val: float = d[metric_name]
            if val < min_v:
                min_v = val
            if val > max_v:
                max_v = val
            found = true
        i = i + 1
    if not found:
        return GraphMeta(min_val: 0.0, max_val: 0.0, color: "#ffffff")
    return GraphMeta(min_val: min_v, max_val: max_v, color: "#c5000b")
