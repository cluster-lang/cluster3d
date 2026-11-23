// Pure Cluster Item Visuals Manager
// Translated from Luanti src/client/item_visuals_manager.h and item_visuals_manager.cpp

struct ItemVisual:
    item_name: string = ""
    inventory_texture: string = ""
    wield_texture: string = ""
    wield_scale: float = 1.0

struct ItemVisualsManager:
    visuals: map[string, ItemVisual]

fn item_visuals_manager_new() -> ItemVisualsManager:
    let ivm: ItemVisualsManager = ItemVisualsManager()
    return ivm

fn item_visuals_manager_register(&ivm: ItemVisualsManager, item: string, tex: string) -> void:
    let mut v: ItemVisual = ItemVisual()
    v.item_name = item
    v.inventory_texture = tex
    v.wield_texture = tex
    ivm.visuals[item] = v

fn item_visuals_manager_get_texture(ivm: ItemVisualsManager, item: string) -> string:
    if ivm.visuals.contains(item):
        return ivm.visuals[item].inventory_texture
    return item + ".png"
