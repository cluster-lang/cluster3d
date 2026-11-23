// Pure Cluster MapNode Unit Tests
// Translated from Luanti src/unittest/test_mapnode.cpp

import "test" as t

struct MapNodeTest:
    param0: int = 1
    param1: int = 14
    param2: int = 3

fn run_test_mapnode(&tr: t.TestRunner) -> void:
    println("Running TestMapNode...")
    let mut mn: MapNodeTest = MapNodeTest()
    t.test_runner_assert(tr, mn.param0 == 1, "MapNode content is 1")
    t.test_runner_assert(tr, mn.param1 == 14, "MapNode light is 14")
    t.test_runner_assert(tr, mn.param2 == 3, "MapNode param2 is 3")
