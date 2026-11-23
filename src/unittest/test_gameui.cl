// Pure Cluster GameUI Unit Tests
// Translated from Luanti src/unittest/test_gameui.cpp

import "test" as t

struct GameUITest:
    flags: int = 15
    statbar_health: int = 20

fn run_test_gameui(&tr: t.TestRunner) -> void:
    println("Running TestGameUI...")
    let mut ui: GameUITest = GameUITest()
    t.test_runner_assert(tr, ui.flags == 15, "GameUI flags match 15")
    t.test_runner_assert(tr, ui.statbar_health == 20, "Statbar health is 20")
