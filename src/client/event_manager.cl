// Pure Cluster Event Manager
// Translated from Luanti src/client/event_manager.h

import "clientevent" as ce

struct EventManager:
    queued_events: vector[ce.ClientEvent]
    processed_count: int = 0

fn event_manager_new() -> EventManager:
    let em: EventManager = EventManager()
    return em

fn event_manager_push_event(&em: EventManager, ev: ce.ClientEvent) -> void:
    em.queued_events.push(ev)

fn event_manager_poll(&em: EventManager) -> ce.ClientEvent:
    if em.queued_events.size() == 0:
        let empty: ce.ClientEvent = ce.ClientEvent()
        return empty
    let ev: ce.ClientEvent = em.queued_events[0]
    let mut next_queue: vector[ce.ClientEvent] = []
    let i: int = 1
    while i < em.queued_events.size():
        next_queue.push(em.queued_events[i])
        i = i + 1
    em.queued_events = next_queue
    em.processed_count = em.processed_count + 1
    return ev

fn event_manager_has_events(em: EventManager) -> bool:
    return em.queued_events.size() > 0

fn event_manager_clear(&em: EventManager) -> void:
    em.queued_events.clear()
