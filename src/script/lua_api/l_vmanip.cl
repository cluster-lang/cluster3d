// Pure Cluster Lua API VoxelManipulator Bindings
// Translated from Luanti src/script/lua_api/l_vmanip.h and l_vmanip.cpp

struct LuaVoxelManip:
    min_x: int = 0
    min_y: int = 0
    min_z: int = 0
    max_x: int = 15
    max_y: int = 15
    max_z: int = 15
    voxel_content: vector[int]
    voxel_param1: vector[int]
    voxel_param2: vector[int]
    is_modified: bool = false

fn lua_voxel_manip_new(x1: int, y1: int, z1: int, x2: int, y2: int, z2: int) -> LuaVoxelManip:
    let mut vm: LuaVoxelManip = LuaVoxelManip()
    vm.min_x = x1
    vm.min_y = y1
    vm.min_z = z1
    vm.max_x = x2
    vm.max_y = y2
    vm.max_z = z2
    let count: int = (x2 - x1 + 1) * (y2 - y1 + 1) * (z2 - z1 + 1)
    let mut i: int = 0
    while i < count:
        vm.voxel_content.push(0)
        vm.voxel_param1.push(0)
        vm.voxel_param2.push(0)
        i = i + 1
    return vm

fn lua_voxel_manip_read_from_map(&vm: LuaVoxelManip) -> void:
    vm.is_modified = false

fn lua_voxel_manip_write_to_map(&vm: LuaVoxelManip) -> void:
    vm.is_modified = false

fn lua_voxel_manip_get_node_at(&vm: LuaVoxelManip, idx: int) -> int:
    if idx >= 0 and idx < len(vm.voxel_content):
        return vm.voxel_content[idx]
    return 0

fn lua_voxel_manip_set_node_at(&vm: LuaVoxelManip, idx: int, content: int) -> void:
    if idx >= 0 and idx < len(vm.voxel_content):
        vm.voxel_content[idx] = content
        vm.is_modified = true

fn lua_voxel_manip_get_count(&vm: LuaVoxelManip) -> int:
    return len(vm.voxel_content)
