// Pure Cluster Craft Definition Manager
// Translated from Luanti src/craftdef.h and craftdef.cpp

struct CraftDefinition:
    craft_type: string = "shaped"
    output_item: string = ""
    output_count: int = 1
    width: int = 0
    recipe: vector[string]

struct CraftDefManager:
    recipes: vector[CraftDefinition]

fn craftdef_manager_new() -> CraftDefManager:
    let cdm: CraftDefManager = CraftDefManager()
    return cdm

fn craftdef_register_craft(&cdm: CraftDefManager, craft: CraftDefinition) -> void:
    cdm.recipes.push(craft)

fn craftdef_get_craft_result(&cdm: CraftDefManager, output: string) -> int:
    let n: int = len(cdm.recipes)
    let mut i: int = 0
    while i < n:
        if cdm.recipes[i].output_item == output:
            return cdm.recipes[i].output_count
        i = i + 1
    return 0

fn craftdef_count(cdm: CraftDefManager) -> int:
    return len(cdm.recipes)
