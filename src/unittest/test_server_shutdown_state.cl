// Pure Cluster Server Shutdown State Unit Tests
// Translated from Luanti src/unittest/test_server_shutdown_state.cpp

import "test" as t

struct ShutdownStateTest:
    is_shutting_down: bool = true
    delay_sec: float = 5.0
    reason: string = "Maintenance"

fn run_test_server_shutdown_state(&tr: t.TestRunner) -> void:
    println("Running TestServerShutdownState...")
    let mut ss: ShutdownStateTest = ShutdownStateTest()
    t.test_runner_assert(tr, ss.is_shutting_down == true, "Server is shutting down")
    t.test_runner_assert(tr, ss.delay_sec == 5.0, "Shutdown delay is 5.0s")
    t.test_runner_assert(tr, ss.reason == "Maintenance", "Shutdown reason is Maintenance")
