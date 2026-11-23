// minecraft-cluster: Voxel Block Node Definition
// Ported from Luanti/Minetest (mapnode.h) to 100% Pure Cluster Language

model MapNode:
    content: int
    param1: int
    param2: int

// Standard Block IDs
fn content_air() -> int:
    return 0

fn content_stone() -> int:
    return 1

fn content_grass() -> int:
    return 2

fn content_dirt() -> int:
    return 3

fn content_water() -> int:
    return 4

fn content_wood() -> int:
    return 5

fn content_leaves() -> int:
    return 6

fn content_sand() -> int:
    return 7

fn content_bedrock() -> int:
    return 8

fn content_torch() -> int:
    return 9

fn content_chest() -> int:
    return 10

fn content_furnace() -> int:
    return 11

fn content_glass() -> int:
    return 12

fn content_coal_ore() -> int:
    return 13

fn content_iron_ore() -> int:
    return 14

fn content_gold_ore() -> int:
    return 15

fn content_diamond_ore() -> int:
    return 16

fn content_planks() -> int:
    return 17

fn content_cobblestone() -> int:
    return 18

fn content_ignore() -> int:
    return 127

fn mapnode_new(c: int, p1: int, p2: int) -> MapNode:
    return MapNode(c, p1, p2)

fn mapnode_is_solid(n: MapNode) -> bool:
    c := n.content
    if c == 0 or c == 4 or c == 9 or c == 127:
        // Air, water, torch, ignore are not solid blocking
        return false
    return true

fn mapnode_is_transparent(n: MapNode) -> bool:
    c := n.content
    if c == 0 or c == 4 or c == 6 or c == 9 or c == 12 or c == 127:
        return true
    return false

fn mapnode_light_source(n: MapNode) -> int:
    c := n.content
    if c == 9:
        return 14 // Torch
    elif c == 11:
        return 12 // Burning furnace
    return 0

fn node_name(c: int) -> string:
    if c == 0:
        return "air"
    elif c == 1:
        return "stone"
    elif c == 2:
        return "grass"
    elif c == 3:
        return "dirt"
    elif c == 4:
        return "water"
    elif c == 5:
        return "wood"
    elif c == 6:
        return "leaves"
    elif c == 7:
        return "sand"
    elif c == 8:
        return "bedrock"
    elif c == 9:
        return "torch"
    elif c == 10:
        return "chest"
    elif c == 11:
        return "furnace"
    elif c == 12:
        return "glass"
    elif c == 13:
        return "coal_ore"
    elif c == 14:
        return "iron_ore"
    elif c == 15:
        return "gold_ore"
    elif c == 16:
        return "diamond_ore"
    elif c == 17:
        return "wood_planks"
    elif c == 18:
        return "cobblestone"
    return "unknown"

fn node_from_name(name: string) -> int:
    if name == "air":
        return 0
    elif name == "stone":
        return 1
    elif name == "grass":
        return 2
    elif name == "dirt":
        return 3
    elif name == "water":
        return 4
    elif name == "wood":
        return 5
    elif name == "leaves":
        return 6
    elif name == "sand":
        return 7
    elif name == "bedrock":
        return 8
    elif name == "torch":
        return 9
    elif name == "chest":
        return 10
    elif name == "furnace":
        return 11
    elif name == "glass":
        return 12
    elif name == "coal_ore":
        return 13
    elif name == "iron_ore":
        return 14
    elif name == "gold_ore":
        return 15
    elif name == "diamond_ore":
        return 16
    elif name == "wood_planks":
        return 17
    elif name == "cobblestone":
        return 18
    return 0
