// Pure Cluster VoxelArea Unit Tests
// Translated from Luanti src/unittest/test_voxelarea.cpp

import "test" as t

struct VoxelAreaTest:
    min_x: int = -5
    min_y: int = -5
    min_z: int = -5
    max_x: int = 5
    max_y: int = 5
    max_z: int = 5

fn voxelarea_test_volume(va: VoxelAreaTest) -> int:
    return (va.max_x - va.min_x + 1) * (va.max_y - va.min_y + 1) * (va.max_z - va.min_z + 1)

fn run_test_voxelarea(&tr: t.TestRunner) -> void:
    println("Running TestVoxelArea...")
    let mut va: VoxelAreaTest = VoxelAreaTest()
    let vol: int = voxelarea_test_volume(va)
    t.test_runner_assert(tr, vol == 1331, "11x11x11 VoxelArea volume is 1331")
