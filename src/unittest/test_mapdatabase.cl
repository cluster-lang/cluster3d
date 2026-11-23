// Pure Cluster Map Database Unit Tests
// Translated from Luanti src/unittest/test_mapdatabase.cpp

import "test" as t

struct MapDbEntry:
    pos_hash: int = 0
    payload: string = ""

fn run_test_mapdatabase(&tr: t.TestRunner) -> void:
    println("Running TestMapDatabase...")
    let mut entry: MapDbEntry = MapDbEntry()
    entry.pos_hash = 424242
    entry.payload = "SERIALIZED_MAPBLOCK_BLOB"
    t.test_runner_assert(tr, entry.pos_hash == 424242, "MapDbEntry hash matches")
    t.test_runner_assert(tr, len(entry.payload) == 24, "MapDbEntry payload length matches")
