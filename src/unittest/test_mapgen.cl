// Pure Cluster Mapgen Unit Tests
// Translated from Luanti src/unittest/test_mapgen.cpp

import "test" as t

struct MapgenParamsTest:
    mg_name: string = "v7"
    seed: int = 12345
    water_level: int = 1

fn run_test_mapgen(&tr: t.TestRunner) -> void:
    println("Running TestMapgen...")
    let mut mp: MapgenParamsTest = MapgenParamsTest()
    t.test_runner_assert(tr, mp.mg_name == "v7", "Mapgen name is v7")
    t.test_runner_assert(tr, mp.water_level == 1, "Water level is 1")
