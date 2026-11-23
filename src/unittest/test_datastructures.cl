// Pure Cluster Data Structures Unit Tests
// Translated from Luanti src/unittest/test_datastructures.cpp

import "test" as t

struct KeyVal:
    key: string = ""
    val: int = 0

fn run_test_datastructures(&tr: t.TestRunner) -> void:
    println("Running TestDataStructures...")
    let mut vec_items: vector[string] = []
    vec_items.push("item_a")
    vec_items.push("item_b")
    vec_items.push("item_c")
    t.test_runner_assert(tr, len(vec_items) == 3, "Vector push and length check")
    t.test_runner_assert(tr, vec_items[0] == "item_a", "Vector index 0 check")
    t.test_runner_assert(tr, vec_items[2] == "item_c", "Vector index 2 check")

    let mut kv_list: vector[KeyVal] = []
    let mut kv1: KeyVal = KeyVal()
    kv1.key = "apple"
    kv1.val = 5
    kv_list.push(kv1)

    let mut kv2: KeyVal = KeyVal()
    kv2.key = "banana"
    kv2.val = 10
    kv_list.push(kv2)

    t.test_runner_assert(tr, kv_list[0].val == 5, "Map get key apple")
    t.test_runner_assert(tr, kv_list[1].val == 10, "Map get key banana")
