// Luanti / Minetest Active & Loading Block Modifiers in Pure Cluster Language (.cl)

struct ActiveBlockModifier:
    name: string
    trigger_nodes: vector[string]
    neighbors: vector[string]
    interval: float
    chance: int

fn abm_new(name: string, trigger: string, interval: float, chance: int) -> ActiveBlockModifier:
    t: vector[string] := [trigger]
    n: vector[string] := []
    return ActiveBlockModifier(
        name: name,
        trigger_nodes: t,
        neighbors: n,
        interval: interval,
        chance: chance
    )

fn abm_matches_node(abm: ActiveBlockModifier, nodename: string) -> bool:
    i := 0
    while i < abm.trigger_nodes.len():
        if abm.trigger_nodes[i] == nodename:
            return true
        i = i + 1
    return false

struct LoadingBlockModifier:
    name: string
    trigger_nodes: vector[string]
    run_at_every_load: bool

fn lbm_new(name: string, trigger: string, every_load: bool) -> LoadingBlockModifier:
    t: vector[string] := [trigger]
    return LoadingBlockModifier(
        name: name,
        trigger_nodes: t,
        run_at_every_load: every_load
    )
