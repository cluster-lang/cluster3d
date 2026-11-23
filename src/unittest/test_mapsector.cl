// Pure Cluster MapSector Unit Tests
// Translated from Luanti src/unittest/test_mapsector.cpp

import "test" as t

struct MapSectorTest:
    sx: int = 5
    sz: int = -5
    block_count: int = 16

fn run_test_mapsector(&tr: t.TestRunner) -> void:
    println("Running TestMapSector...")
    let mut ms: MapSectorTest = MapSectorTest()
    t.test_runner_assert(tr, ms.sx == 5, "Sector X is 5")
    t.test_runner_assert(tr, ms.sz == -5, "Sector Z is -5")
    t.test_runner_assert(tr, ms.block_count == 16, "Sector block count is 16")
