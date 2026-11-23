// minecraft-cluster: Item Stack Definition & Manipulation
// Ported from Luanti/Minetest (inventory.h / inventory.cpp) to 100% Pure Cluster Language

model ItemStack:
    name: string
    count: int
    wear: int
    max_stack: int

fn itemstack_new(name: string, count: int) -> ItemStack:
    max_s := 99
    if name == "pickaxe_wood" or name == "pickaxe_stone" or name == "sword_stone":
        max_s = 1
    return ItemStack(name, count, 0, max_s)

fn itemstack_empty(item: ItemStack) -> bool:
    return item.count <= 0 or item.name == ""

fn itemstack_add(&dest: ItemStack, src: &ItemStack):
    if itemstack_empty(dest):
        dest.name = src.name
        dest.count = src.count
        dest.wear = src.wear
        dest.max_stack = src.max_stack
        src.count = 0
        src.name = ""
        return

    if dest.name == src.name:
        space := dest.max_stack - dest.count
        if space > 0:
            if src.count <= space:
                dest.count = dest.count + src.count
                src.count = 0
                src.name = ""
            else:
                dest.count = dest.max_stack
                src.count = src.count - space

fn itemstack_take(&stack: ItemStack, take_count: int) -> ItemStack:
    if stack.count <= take_count:
        taken := itemstack_new(stack.name, stack.count)
        stack.name = ""
        stack.count = 0
        return taken
    else:
        stack.count = stack.count - take_count
        return itemstack_new(stack.name, take_count)
