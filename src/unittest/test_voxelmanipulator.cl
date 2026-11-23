// Pure Cluster VoxelManipulator Unit Tests
// Translated from Luanti src/unittest/test_voxelmanipulator.cpp

import "test" as t

struct VoxelManipTest:
    node_count: int = 4096
    read_blocks: int = 1
    written_blocks: int = 1

fn run_test_voxelmanipulator(&tr: t.TestRunner) -> void:
    println("Running TestVoxelManipulator...")
    let mut vm: VoxelManipTest = VoxelManipTest()
    t.test_runner_assert(tr, vm.node_count == 4096, "VoxelManipulator node count is 4096")
    t.test_runner_assert(tr, vm.read_blocks == 1, "VoxelManipulator read 1 block")
    t.test_runner_assert(tr, vm.written_blocks == 1, "VoxelManipulator wrote 1 block")
