// Pure Cluster Script Content Unpacker
// Translated from Luanti src/script/common/c_content.h and c_content.cpp

import "c_types" as ct

struct ScriptNodeDef:
    name: string = ""
    description: string = ""
    drawtype: string = "normal"
    tiles: vector[string]
    paramtype: string = "none"
    light_propagates: bool = false
    sunlight_propagates: bool = false
    walkable: bool = true
    pointable: bool = true
    diggable: bool = true
    buildable_to: bool = false
    drop_item: string = ""

fn parse_node_def(tbl: ct.ScriptValue) -> ScriptNodeDef:
    let mut nd: ScriptNodeDef = ScriptNodeDef()
    nd.name = ct.script_table_get(tbl, "name")
    nd.description = ct.script_table_get(tbl, "description")
    let draw: string = ct.script_table_get(tbl, "drawtype")
    if len(draw) > 0:
        nd.drawtype = draw
    let drop: string = ct.script_table_get(tbl, "drop")
    if len(drop) > 0:
        nd.drop_item = drop
    else:
        nd.drop_item = nd.name
    return nd
