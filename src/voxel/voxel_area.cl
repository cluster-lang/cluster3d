// minecraft-cluster: 3D Voxel Memory Stride and Area Indexing
// Ported from Luanti/Minetest (voxel.h / test_voxelarea.cpp) to 100% Pure Cluster Language

model VoxelArea:
    min_x: int
    min_y: int
    min_z: int
    max_x: int
    max_y: int
    max_z: int
    ext_x: int
    ext_y: int
    ext_z: int

fn voxelarea_new(min_x: int, min_y: int, min_z: int, max_x: int, max_y: int, max_z: int) -> VoxelArea:
    ex := max_x - min_x + 1
    ey := max_y - min_y + 1
    ez := max_z - min_z + 1
    if ex < 0:
        ex = 0
    if ey < 0:
        ey = 0
    if ez < 0:
        ez = 0
    return VoxelArea(min_x, min_y, min_z, max_x, max_y, max_z, ex, ey, ez)

fn voxelarea_get_volume(a: VoxelArea) -> int:
    return a.ext_x * a.ext_y * a.ext_z

fn voxelarea_contains(a: VoxelArea, x: int, y: int, z: int) -> bool:
    if x < a.min_x or x > a.max_x:
        return false
    if y < a.min_y or y > a.max_y:
        return false
    if z < a.min_z or z > a.max_z:
        return false
    return true

fn voxelarea_index(a: VoxelArea, x: int, y: int, z: int) -> int:
    // Flat index: z*h*w + y*w + x
    rel_x := x - a.min_x
    rel_y := y - a.min_y
    rel_z := z - a.min_z
    return rel_z * a.ext_y * a.ext_x + rel_y * a.ext_x + rel_x

fn voxelarea_pad(a: VoxelArea, d: int) -> VoxelArea:
    return voxelarea_new(a.min_x - d, a.min_y - d, a.min_z - d,
                         a.max_x + d, a.max_y + d, a.max_z + d)
