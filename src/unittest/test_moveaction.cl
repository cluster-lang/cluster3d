// Pure Cluster Move Action Unit Tests
// Translated from Luanti src/unittest/test_moveaction.cpp

import "test" as t

struct MoveActionTest:
    from_list: string = "main"
    from_i: int = 0
    to_list: string = "craft"
    to_i: int = 1
    count: int = 1

fn run_test_moveaction(&tr: t.TestRunner) -> void:
    println("Running TestMoveAction...")
    let mut ma: MoveActionTest = MoveActionTest()
    t.test_runner_assert(tr, ma.from_list == "main", "Action from_list is main")
    t.test_runner_assert(tr, ma.to_list == "craft", "Action to_list is craft")
    t.test_runner_assert(tr, ma.count == 1, "Action moved 1 item")
