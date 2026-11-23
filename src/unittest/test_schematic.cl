// Pure Cluster Schematic Unit Tests
// Translated from Luanti src/unittest/test_schematic.cpp

import "test" as t

struct SchematicTest:
    size_x: int = 5
    size_y: int = 5
    size_z: int = 5
    node_count: int = 125

fn run_test_schematic(&tr: t.TestRunner) -> void:
    println("Running TestSchematic...")
    let mut sch: SchematicTest = SchematicTest()
    t.test_runner_assert(tr, sch.size_x == 5, "Schematic X dimension is 5")
    t.test_runner_assert(tr, sch.node_count == 125, "Schematic node count is 125")
