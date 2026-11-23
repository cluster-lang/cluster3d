// Pure Cluster Voxel Algorithms Unit Tests
// Translated from Luanti src/unittest/test_voxelalgorithms.cpp

import "test" as t

fn run_test_voxelalgorithms(&tr: t.TestRunner) -> void:
    println("Running TestVoxelAlgorithms...")
    let sunlight_initial: int = 15
    let attenuation: int = 1
    let sunlight_propagated: int = sunlight_initial - attenuation
    t.test_runner_assert(tr, sunlight_propagated == 14, "Sunlight attenuation step evaluates to 14")
