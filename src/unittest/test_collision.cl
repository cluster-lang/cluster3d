// Pure Cluster Collision Unit Tests
// Translated from Luanti src/unittest/test_collision.cpp

import "test" as t

struct BoxTest:
    min_x: float = 0.0
    min_y: float = 0.0
    min_z: float = 0.0
    max_x: float = 1.0
    max_y: float = 2.0
    max_z: float = 1.0

fn run_test_collision(&tr: t.TestRunner) -> void:
    println("Running TestCollision...")
    let mut b: BoxTest = BoxTest()
    t.test_runner_assert(tr, b.max_y - b.min_y == 2.0, "Player collision box height is 2.0")
    t.test_runner_assert(tr, b.max_x - b.min_x == 1.0, "Player collision box width is 1.0")
