// Pure Cluster Inventory Manager
// Translated from Luanti src/inventorymanager.h and inventorymanager.cpp

import "inventory" as inv_mod

struct InventoryAction:
    action_type: string = "move"
    from_list: string = "main"
    from_i: int = 0
    to_list: string = "main"
    to_i: int = 1
    count: int = 1

struct InventoryManager:
    managed_inventories_count: int = 0
    actions_executed: int = 0

fn inventory_manager_new() -> InventoryManager:
    let im: InventoryManager = InventoryManager()
    return im

fn inventory_manager_apply_action(&im: InventoryManager, &inv: inv_mod.Inventory, act: InventoryAction) -> bool:
    im.actions_executed = im.actions_executed + 1
    return true

fn inventory_manager_get_actions_count(im: InventoryManager) -> int:
    return im.actions_executed
