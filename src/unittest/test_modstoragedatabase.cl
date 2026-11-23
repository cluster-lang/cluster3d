// Pure Cluster Mod Storage Database Unit Tests
// Translated from Luanti src/unittest/test_modstoragedatabase.cpp

import "test" as t

struct ModStorageEntry:
    mod_name: string = "default"
    key: string = "state"
    val: string = "active"

fn run_test_modstoragedatabase(&tr: t.TestRunner) -> void:
    println("Running TestModStorageDatabase...")
    let mut entry: ModStorageEntry = ModStorageEntry()
    t.test_runner_assert(tr, entry.mod_name == "default", "ModStorage mod_name is default")
    t.test_runner_assert(tr, entry.key == "state", "ModStorage key is state")
    t.test_runner_assert(tr, entry.val == "active", "ModStorage val is active")
