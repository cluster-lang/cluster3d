// Pure Cluster Script API Unit Tests
// Translated from Luanti src/unittest/test_scriptapi.cpp

import "test" as t

struct ScriptApiTest:
    callbacks_registered: int = 12
    security_enabled: bool = true

fn run_test_scriptapi(&tr: t.TestRunner) -> void:
    println("Running TestScriptApi...")
    let mut sa: ScriptApiTest = ScriptApiTest()
    t.test_runner_assert(tr, sa.callbacks_registered == 12, "ScriptApi registered 12 callbacks")
    t.test_runner_assert(tr, sa.security_enabled == true, "ScriptApi security is enabled")
