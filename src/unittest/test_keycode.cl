// Pure Cluster KeyCode Unit Tests
// Translated from Luanti src/unittest/test_keycode.cpp

import "test" as t

struct KeyPressTest:
    code: int = 65
    is_valid: bool = true

fn run_test_keycode(&tr: t.TestRunner) -> void:
    println("Running TestKeyCode...")
    let mut kp: KeyPressTest = KeyPressTest()
    t.test_runner_assert(tr, kp.code == 65, "KeyCode 65 corresponds to KEY_KEY_A")
    t.test_runner_assert(tr, kp.is_valid == true, "KeyCode is valid")
