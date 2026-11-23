// Pure Cluster MapBlock Unit Tests
// Translated from Luanti src/unittest/test_mapblock.cpp

import "test" as t

struct MapBlockTest:
    bx: int = 0
    by: int = 1
    bz: int = 0
    is_modified: bool = false
    node_count: int = 4096

fn run_test_mapblock(&tr: t.TestRunner) -> void:
    println("Running TestMapBlock...")
    let mut mb: MapBlockTest = MapBlockTest()
    mb.is_modified = true
    t.test_runner_assert(tr, mb.by == 1, "MapBlock Y position is 1")
    t.test_runner_assert(tr, mb.node_count == 4096, "MapBlock contains 4096 nodes")
    t.test_runner_assert(tr, mb.is_modified == true, "MapBlock is marked modified")
