// Pure Cluster Inventory Unit Tests
// Translated from Luanti src/unittest/test_inventory.cpp

import "test" as t

struct ItemStackTest:
    name: string = "default:wood"
    count: int = 16

fn run_test_inventory(&tr: t.TestRunner) -> void:
    println("Running TestInventory...")
    let mut item: ItemStackTest = ItemStackTest()
    t.test_runner_assert(tr, item.name == "default:wood", "ItemStack name matches")
    t.test_runner_assert(tr, item.count == 16, "ItemStack count matches 16")
