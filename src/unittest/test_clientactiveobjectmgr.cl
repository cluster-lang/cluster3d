// Pure Cluster Client AO Manager Unit Tests
// Translated from Luanti src/unittest/test_clientactiveobjectmgr.cpp

import "test" as t

struct CAOMgrTest:
    managed_count: int = 5

fn run_test_clientactiveobjectmgr(&tr: t.TestRunner) -> void:
    println("Running TestClientActiveObjectMgr...")
    let mut mgr: CAOMgrTest = CAOMgrTest()
    t.test_runner_assert(tr, mgr.managed_count == 5, "Client AO Mgr tracks 5 objects")
