// Pure Cluster Voxel Lighting Algorithms
// Translated from Luanti src/voxelalgorithms.h and voxelalgorithms.cpp

import "mapnode" as mn
import "voxel" as vox

struct LightUpdateQueue:
    updated_nodes_count: int = 0

fn light_queue_new() -> LightUpdateQueue:
    let q: LightUpdateQueue = LightUpdateQueue()
    return q

fn voxel_spread_light(&q: LightUpdateQueue, &v: vox.MMVManip, light_level: int) -> int:
    let n: int = vox.mmvmanip_count(v)
    let mut modified: int = 0
    let mut i: int = 0
    while i < n:
        let mut cur_node: mn.MapNode = vox.mmvmanip_get_node(v, i)
        if mn.mapnode_get_light(cur_node) < light_level:
            mn.mapnode_set_light(cur_node, light_level)
            vox.mmvmanip_set_node(v, i, cur_node)
            modified = modified + 1
        i = i + 1
    q.updated_nodes_count = q.updated_nodes_count + modified
    return modified

fn voxel_clear_light(&q: LightUpdateQueue, &v: vox.MMVManip) -> void:
    let n: int = vox.mmvmanip_count(v)
    let mut i: int = 0
    while i < n:
        let mut cur_node: mn.MapNode = vox.mmvmanip_get_node(v, i)
        mn.mapnode_set_light(cur_node, 0)
        vox.mmvmanip_set_node(v, i, cur_node)
        i = i + 1
