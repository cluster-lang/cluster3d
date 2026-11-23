// Pure Cluster Inventory Subsystem
// Translated from Luanti src/inventory.h and inventory.cpp

struct ItemStack:
    name: string = ""
    count: int = 0
    wear: int = 0
    metadata: string = ""

struct InventoryList:
    name: string = "main"
    list_size: int = 32
    items: vector[ItemStack]

struct Inventory:
    lists: vector[InventoryList]

fn itemstack_new(name: string, count: int, wear: int) -> ItemStack:
    let mut stk: ItemStack = ItemStack()
    stk.name = name
    stk.count = count
    stk.wear = wear
    return stk

fn itemstack_is_empty(stk: ItemStack) -> bool:
    return stk.count <= 0 or len(stk.name) == 0

fn inventory_list_new(name: string, sz: int) -> InventoryList:
    let mut il: InventoryList = InventoryList()
    il.name = name
    il.list_size = sz
    let mut i: int = 0
    while i < sz:
        il.items.push(itemstack_new("", 0, 0))
        i = i + 1
    return il

fn inventory_new() -> Inventory:
    let inv: Inventory = Inventory()
    return inv

fn inventory_add_list(&inv: Inventory, name: string, sz: int) -> void:
    inv.lists.push(inventory_list_new(name, sz))

fn inventory_get_list_size(&inv: Inventory, name: string) -> int:
    let n: int = len(inv.lists)
    let mut i: int = 0
    while i < n:
        if inv.lists[i].name == name:
            return inv.lists[i].list_size
        i = i + 1
    return 0

fn inventory_list_count(inv: Inventory) -> int:
    return len(inv.lists)
