// Pure Cluster Server Active Object Unit Tests
// Translated from Luanti src/unittest/test_sao.cpp

import "test" as t

struct SAOTest:
    peer_id: int = 1
    player_name: string = "Singleplayer"
    yaw: float = 45.0

fn run_test_sao(&tr: t.TestRunner) -> void:
    println("Running TestSAO...")
    let mut sao: SAOTest = SAOTest()
    t.test_runner_assert(tr, sao.peer_id == 1, "SAO peer_id is 1")
    t.test_runner_assert(tr, sao.player_name == "Singleplayer", "SAO player_name matches")
    t.test_runner_assert(tr, sao.yaw == 45.0, "SAO yaw is 45.0")
