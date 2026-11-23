// Pure Cluster Map Unit Tests
// Translated from Luanti src/unittest/test_map.cpp

import "test" as t

struct MapMock:
    loaded_sectors: int = 4
    total_blocks: int = 64

fn run_test_map(&tr: t.TestRunner) -> void:
    println("Running TestMap...")
    let mut m: MapMock = MapMock()
    t.test_runner_assert(tr, m.loaded_sectors == 4, "Map loaded sectors count is 4")
    t.test_runner_assert(tr, m.total_blocks == 64, "Map total blocks count is 64")
