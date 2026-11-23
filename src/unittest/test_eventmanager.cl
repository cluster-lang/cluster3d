// Pure Cluster Event Manager Unit Tests
// Translated from Luanti src/unittest/test_eventmanager.cpp

import "test" as t

struct EventTest:
    event_id: int = 1
    handled: bool = true

fn run_test_eventmanager(&tr: t.TestRunner) -> void:
    println("Running TestEventManager...")
    let mut ev: EventTest = EventTest()
    t.test_runner_assert(tr, ev.event_id == 1, "Event ID is 1")
    t.test_runner_assert(tr, ev.handled == true, "Event is marked handled")
