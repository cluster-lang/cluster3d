// minecraft-cluster: Player and Chest Inventory Container
// Ported from Luanti/Minetest (inventory.h / inventorymanager.cpp) to 100% Pure Cluster Language

import "itemstack" as item

model Inventory:
    size: int
    slots: vector[item::ItemStack]

fn inv_new(size: int) -> Inventory:
    s: vector[item::ItemStack] := []
    i := 0
    while i < size:
        s.push(item::itemstack_new("", 0))
        i = i + 1
    return Inventory(size, s)

fn inv_get_stack(inv: Inventory, slot: int) -> item::ItemStack:
    if slot < 0 or slot >= inv.size:
        return item::itemstack_new("", 0)
    return inv.slots[slot]

fn inv_set_stack(&inv: Inventory, slot: int, stack: item::ItemStack):
    if slot >= 0 and slot < inv.size:
        inv.slots[slot] = stack

fn inv_add_item(&inv: Inventory, stack: &item::ItemStack) -> bool:
    // First pass: stack into existing slots
    i := 0
    while i < inv.size and not item::itemstack_empty(stack):
        if inv.slots[i].name == stack.name:
            item::itemstack_add(inv.slots[i], stack)
        i = i + 1

    // Second pass: put into empty slots
    i = 0
    while i < inv.size and not item::itemstack_empty(stack):
        if item::itemstack_empty(inv.slots[i]):
            item::itemstack_add(inv.slots[i], stack)
        i = i + 1

    return item::itemstack_empty(stack)

fn inv_count_item(inv: Inventory, item_name: string) -> int:
    total := 0
    i := 0
    while i < inv.size:
        if inv.slots[i].name == item_name:
            total = total + inv.slots[i].count
        i = i + 1
    return total
