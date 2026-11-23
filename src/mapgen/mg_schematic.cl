// Luanti / Minetest 3D Voxel Schematic Format in Pure Cluster Language (.cl)

import "math/vector3" as vec

struct Schematic:
    size: vec::V3s16
    nodes: vector[string]

fn schematic_new(size: vec::V3s16) -> Schematic:
    total_nodes := size.x * size.y * size.z
    arr: vector[string] := []
    i := 0
    while i < total_nodes:
        arr.push("air")
        i = i + 1
    return Schematic(size: size, nodes: arr)

fn schematic_get_node(sch: Schematic, x: int, y: int, z: int) -> string:
    if x < 0 or x >= sch.size.x or y < 0 or y >= sch.size.y or z < 0 or z >= sch.size.z:
        return "air"
    idx := (y * sch.size.z + z) * sch.size.x + x
    return sch.nodes[idx]

fn schematic_set_node(sch: mut Schematic, x: int, y: int, z: int, node_name: string):
    if x < 0 or x >= sch.size.x or y < 0 or y >= sch.size.y or z < 0 or z >= sch.size.z:
        return
    idx := (y * sch.size.z + z) * sch.size.x + x
    sch.nodes[idx] = node_name
