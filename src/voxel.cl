// Pure Cluster Voxel Manipulator Core
// Translated from Luanti src/voxel.h and voxel.cpp

import "mapnode" as mn

struct VoxelArea:
    min_x: int = 0
    min_y: int = 0
    min_z: int = 0
    max_x: int = 0
    max_y: int = 0
    max_z: int = 0

struct MMVManip:
    area: VoxelArea
    nodes: vector[mn.MapNode]

fn voxelarea_new(x1: int, y1: int, z1: int, x2: int, y2: int, z2: int) -> VoxelArea:
    let mut va: VoxelArea = VoxelArea()
    va.min_x = x1
    va.min_y = y1
    va.min_z = z1
    va.max_x = x2
    va.max_y = y2
    va.max_z = z2
    return va

fn voxelarea_get_volume(va: VoxelArea) -> int:
    return (va.max_x - va.min_x + 1) * (va.max_y - va.min_y + 1) * (va.max_z - va.min_z + 1)

fn mmvmanip_new(area: VoxelArea) -> MMVManip:
    let mut v: MMVManip = MMVManip()
    v.area = area
    let vol: int = voxelarea_get_volume(area)
    let mut i: int = 0
    while i < vol:
        v.nodes.push(mn.mapnode_new(0, 0, 0))
        i = i + 1
    return v

fn mmvmanip_get_node(v: MMVManip, idx: int) -> mn.MapNode:
    if idx >= 0 and idx < len(v.nodes):
        return v.nodes[idx]
    return mn.mapnode_new(0, 0, 0)

fn mmvmanip_set_node(&v: MMVManip, idx: int, node: mn.MapNode) -> void:
    if idx >= 0 and idx < len(v.nodes):
        v.nodes[idx] = node

fn mmvmanip_count(v: MMVManip) -> int:
    return len(v.nodes)
