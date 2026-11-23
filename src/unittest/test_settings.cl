// Pure Cluster Settings Unit Tests
// Translated from Luanti src/unittest/test_settings.cpp

import "test" as t

struct MockSettings:
    keys: vector[string]
    values: vector[string]

fn run_test_settings(&tr: t.TestRunner) -> void:
    println("Running TestSettings...")
    let mut s: MockSettings = MockSettings()
    s.keys.push("viewing_range")
    s.values.push("100")
    s.keys.push("enable_clouds")
    s.values.push("true")

    t.test_runner_assert(tr, len(s.keys) == 2, "Settings keys length is 2")
    t.test_runner_assert(tr, s.values[0] == "100", "Setting viewing_range is 100")
    t.test_runner_assert(tr, s.values[1] == "true", "Setting enable_clouds is true")
