// Pure Cluster MapBlock Representation
// Translated from Luanti src/mapblock.h and mapblock.cpp

import "mapnode" as mn

const MAPBLOCK_NODE_COUNT: int = 4096

struct MapBlock:
    pos_x: int = 0
    pos_y: int = 0
    pos_z: int = 0
    is_modified: bool = false
    is_day_night_differs: bool = false
    is_generated: bool = true
    block_nodes: vector[mn.MapNode]

fn mapblock_new(bx: int, by: int, bz: int) -> MapBlock:
    let mut mb: MapBlock = MapBlock()
    mb.pos_x = bx
    mb.pos_y = by
    mb.pos_z = bz
    let mut i: int = 0
    while i < MAPBLOCK_NODE_COUNT:
        mb.block_nodes.push(mn.mapnode_new(0, 0, 0))
        i = i + 1
    return mb

fn mapblock_get_node(mb: MapBlock, rel_x: int, rel_y: int, rel_z: int) -> mn.MapNode:
    let idx: int = rel_z * 256 + rel_y * 16 + rel_x
    if idx >= 0 and idx < MAPBLOCK_NODE_COUNT:
        return mb.block_nodes[idx]
    return mn.mapnode_new(0, 0, 0)

fn mapblock_set_node(&mb: MapBlock, rel_x: int, rel_y: int, rel_z: int, node: mn.MapNode) -> void:
    let idx: int = rel_z * 256 + rel_y * 16 + rel_x
    if idx >= 0 and idx < MAPBLOCK_NODE_COUNT:
        mb.block_nodes[idx] = node
        mb.is_modified = true

fn mapblock_get_pos_x(mb: MapBlock) -> int:
    return mb.pos_x

fn mapblock_get_pos_y(mb: MapBlock) -> int:
    return mb.pos_y

fn mapblock_get_pos_z(mb: MapBlock) -> int:
    return mb.pos_z
