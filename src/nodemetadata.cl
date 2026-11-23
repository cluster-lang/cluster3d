// Pure Cluster Node Metadata
// Translated from Luanti src/nodemetadata.h and nodemetadata.cpp

struct NodeMetadata:
    pos_x: int = 0
    pos_y: int = 0
    pos_z: int = 0
    keys: vector[string]
    values: vector[string]

struct NodeMetadataList:
    metadata_entries: vector[NodeMetadata]

fn nodemetadata_new(x: int, y: int, z: int) -> NodeMetadata:
    let mut nm: NodeMetadata = NodeMetadata()
    nm.pos_x = x
    nm.pos_y = y
    nm.pos_z = z
    return nm

fn nodemetadata_set_string(&nm: NodeMetadata, key: string, val: string) -> void:
    let n: int = len(nm.keys)
    let mut i: int = 0
    while i < n:
        if nm.keys[i] == key:
            nm.values[i] = val
            return
        i = i + 1
    nm.keys.push(key)
    nm.values.push(val)

fn nodemetadata_get_string(nm: NodeMetadata, key: string) -> string:
    let n: int = len(nm.keys)
    let mut i: int = 0
    while i < n:
        if nm.keys[i] == key:
            return nm.values[i]
        i = i + 1
    return ""

fn nodemetadata_list_new() -> NodeMetadataList:
    let nml: NodeMetadataList = NodeMetadataList()
    return nml

fn nodemetadata_list_set(&nml: NodeMetadataList, meta: NodeMetadata) -> void:
    let n: int = len(nml.metadata_entries)
    let mut i: int = 0
    while i < n:
        if nml.metadata_entries[i].pos_x == meta.pos_x and nml.metadata_entries[i].pos_y == meta.pos_y and nml.metadata_entries[i].pos_z == meta.pos_z:
            nml.metadata_entries[i] = meta
            return
        i = i + 1
    nml.metadata_entries.push(meta)

fn nodemetadata_list_count(nml: NodeMetadataList) -> int:
    return len(nml.metadata_entries)
