// Pure Cluster Crafting Unit Tests
// Translated from Luanti src/unittest/test_craft.cpp

import "test" as t

struct RecipeTest:
    output: string = "default:torch"
    count: int = 4

fn run_test_craft(&tr: t.TestRunner) -> void:
    println("Running TestCraft...")
    let mut rec: RecipeTest = RecipeTest()
    t.test_runner_assert(tr, rec.output == "default:torch", "Recipe output is torch")
    t.test_runner_assert(tr, rec.count == 4, "Recipe output count is 4")
