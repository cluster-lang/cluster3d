// Pure Cluster Item Definition Manager
// Translated from Luanti src/itemdef.h and itemdef.cpp

struct ItemDefinition:
    name: string = ""
    description: string = ""
    inventory_image: string = ""
    wield_image: string = ""
    stack_max: int = 99
    range: float = 4.0
    liquids_pointable: bool = false

struct ItemDefManager:
    names: vector[string]
    definitions: vector[ItemDefinition]

fn itemdef_manager_new() -> ItemDefManager:
    let idm: ItemDefManager = ItemDefManager()
    return idm

fn itemdef_register_item(&idm: ItemDefManager, def: ItemDefinition) -> void:
    idm.names.push(def.name)
    idm.definitions.push(def)

fn itemdef_is_known(&idm: ItemDefManager, name: string) -> bool:
    let n: int = len(idm.names)
    let mut i: int = 0
    while i < n:
        if idm.names[i] == name:
            return true
        i = i + 1
    return false

fn itemdef_get_stack_max(&idm: ItemDefManager, name: string) -> int:
    let n: int = len(idm.names)
    let mut i: int = 0
    while i < n:
        if idm.names[i] == name:
            return idm.definitions[i].stack_max
        i = i + 1
    return 99

fn itemdef_count(idm: ItemDefManager) -> int:
    return len(idm.names)
