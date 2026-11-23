// Luanti / Minetest Single Node Mapgen in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mapgen" as mg

struct MapgenSinglenode:
    params: mg::MapgenParams
    node_name: string

fn mapgen_singlenode_new(params: mg::MapgenParams, node: string) -> MapgenSinglenode:
    return MapgenSinglenode(params: params, node_name: node)

fn mapgen_singlenode_generate_node(s: MapgenSinglenode, pos: vec::V3s16) -> string:
    if pos.y == 0:
        return s.node_name
    return "air"
