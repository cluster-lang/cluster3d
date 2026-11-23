// Pure Cluster MapNode Representation
// Translated from Luanti src/mapnode.h and mapnode.cpp

const CONTENT_AIR: int = 0
const CONTENT_IGNORE: int = 127
const LIGHT_MAX: int = 15

struct MapNode:
    param0: int = 0 // content ID
    param1: int = 0 // light value (day / night nibbles)
    param2: int = 0 // facedir / wallmounted / color

fn mapnode_new(content: int, p1: int, p2: int) -> MapNode:
    let mut mn: MapNode = MapNode()
    mn.param0 = content
    mn.param1 = p1
    mn.param2 = p2
    return mn

fn mapnode_get_content(mn: MapNode) -> int:
    return mn.param0

fn mapnode_set_content(&mn: MapNode, content: int) -> void:
    mn.param0 = content

fn mapnode_get_light(mn: MapNode) -> int:
    return mn.param1 & 15

fn mapnode_set_light(&mn: MapNode, light: int) -> void:
    mn.param1 = (mn.param1 & 240) | (light & 15)

fn mapnode_get_facedir(mn: MapNode) -> int:
    return mn.param2 & 31
