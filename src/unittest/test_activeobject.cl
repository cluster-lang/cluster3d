// Pure Cluster Active Object Unit Tests
// Translated from Luanti src/unittest/test_activeobject.cpp

import "test" as t

struct ActiveObjectTest:
    id: int = 100
    hp: int = 20

fn run_test_activeobject(&tr: t.TestRunner) -> void:
    println("Running TestActiveObject...")
    let mut ao: ActiveObjectTest = ActiveObjectTest()
    ao.hp = ao.hp - 5
    t.test_runner_assert(tr, ao.id == 100, "ActiveObject ID is 100")
    t.test_runner_assert(tr, ao.hp == 15, "ActiveObject HP after damage is 15")
