// minecraft-cluster: 3x3 Recipe Crafting Grid Engine
// Ported from Luanti/Minetest (craftdef.h / craftdef.cpp) to 100% Pure Cluster Language

import "itemstack" as item

fn craft_match(grid: vector[string]) -> item::ItemStack:
    // grid has exactly 9 slots (row-major: 0..8)
    if grid.len() != 9:
        return item::itemstack_new("", 0)

    // Recipe 1: 1 Wood anywhere alone -> 4 Planks
    non_empty := 0
    wood_slot := -1
    i := 0
    while i < 9:
        if grid[i] != "":
            non_empty = non_empty + 1
            if grid[i] == "wood":
                wood_slot = i
        i = i + 1

    if non_empty == 1 and wood_slot != -1:
        return item::itemstack_new("wood_planks", 4)

    // Recipe 2: 2 Planks vertical -> 4 Sticks (e.g. 0 & 3, or 1 & 4, or 3 & 6, or 4 & 7)
    if non_empty == 2:
        if grid[0] == "wood_planks" and grid[3] == "wood_planks":
            return item::itemstack_new("stick", 4)
        if grid[1] == "wood_planks" and grid[4] == "wood_planks":
            return item::itemstack_new("stick", 4)
        if grid[3] == "wood_planks" and grid[6] == "wood_planks":
            return item::itemstack_new("stick", 4)
        if grid[4] == "wood_planks" and grid[7] == "wood_planks":
            return item::itemstack_new("stick", 4)

    // Recipe 3: Stone Pickaxe (Top row cobblestone: 0,1,2 + center sticks: 4,7)
    if non_empty == 5:
        if grid[0] == "cobblestone" and grid[1] == "cobblestone" and grid[2] == "cobblestone" and grid[4] == "stick" and grid[7] == "stick":
            return item::itemstack_new("pickaxe_stone", 1)

        // Recipe 4: Wooden Pickaxe
        if grid[0] == "wood_planks" and grid[1] == "wood_planks" and grid[2] == "wood_planks" and grid[4] == "stick" and grid[7] == "stick":
            return item::itemstack_new("pickaxe_wood", 1)

    // Recipe 5: Torch (1 Coal above 1 Stick, non_empty == 2)
    if non_empty == 2:
        if grid[0] == "coal" and grid[3] == "stick":
            return item::itemstack_new("torch", 4)
        if grid[1] == "coal" and grid[4] == "stick":
            return item::itemstack_new("torch", 4)
        if grid[3] == "coal" and grid[6] == "stick":
            return item::itemstack_new("torch", 4)
        if grid[4] == "coal" and grid[7] == "stick":
            return item::itemstack_new("torch", 4)

    // Recipe 6 & 7: Hollow Ring (8 Cobblestone -> Furnace, 8 Planks -> Chest)
    if non_empty == 8 and grid[4] == "":
        all_cobble := true
        all_planks := true
        j := 0
        while j < 9:
            if j != 4:
                if grid[j] != "cobblestone":
                    all_cobble = false
                if grid[j] != "wood_planks":
                    all_planks = false
            j = j + 1
        if all_cobble:
            return item::itemstack_new("furnace", 1)
        if all_planks:
            return item::itemstack_new("chest", 1)

    return item::itemstack_new("", 0)
