// Luanti / Minetest Synchronization Event in Pure Cluster Language (.cl)

struct Event:
    notified: bool

fn event_new() -> Event:
    return Event(notified: false)

fn event_signal(e: mut Event):
    e.notified = true

fn event_wait(e: mut Event):
    while e.notified == false:
        pass
    e.notified = false

fn event_reset(e: mut Event):
    e.notified = false

fn event_is_notified(e: Event) -> bool:
    return e.notified
