// Pure Cluster Node Definition Manager
// Translated from Luanti src/nodedef.h and nodedef.cpp

struct ContentFeatures:
    name: string = "air"
    description: string = ""
    drawtype: string = "airlike"
    visual_scale: float = 1.0
    walkable: bool = true
    pointable: bool = true
    diggable: bool = true
    buildable_to: bool = false
    light_propagates: bool = false
    sunlight_propagates: bool = false
    light_source: int = 0
    damage_per_second: int = 0

struct NodeDefManager:
    names: vector[string]
    features: vector[ContentFeatures]

fn nodedef_manager_new() -> NodeDefManager:
    let mut ndm: NodeDefManager = NodeDefManager()
    let mut air_feat: ContentFeatures = ContentFeatures()
    air_feat.name = "air"
    air_feat.walkable = false
    air_feat.pointable = false
    air_feat.diggable = false
    air_feat.buildable_to = true
    air_feat.light_propagates = true
    air_feat.sunlight_propagates = true
    ndm.names.push("air")
    ndm.features.push(air_feat)
    return ndm

fn nodedef_register_node(&ndm: NodeDefManager, feat: ContentFeatures) -> int:
    let n: int = len(ndm.names)
    let mut i: int = 0
    while i < n:
        if ndm.names[i] == feat.name:
            ndm.features[i] = feat
            return i
        i = i + 1
    let id: int = len(ndm.names)
    ndm.names.push(feat.name)
    ndm.features.push(feat)
    return id

fn nodedef_get_id(&ndm: NodeDefManager, name: string) -> int:
    let n: int = len(ndm.names)
    let mut i: int = 0
    while i < n:
        if ndm.names[i] == name:
            return i
        i = i + 1
    return 0

fn nodedef_get_name(&ndm: NodeDefManager, id: int) -> string:
    if id >= 0 and id < len(ndm.names):
        return ndm.names[id]
    return "air"

fn nodedef_count(&ndm: NodeDefManager) -> int:
    return len(ndm.names)
