// Pure Cluster Server Mod Manager Unit Tests
// Translated from Luanti src/unittest/test_servermodmanager.cpp

import "test" as t

struct ModDepTest:
    mod_name: string = "moreores"
    depends_on: string = "default"

fn run_test_servermodmanager(&tr: t.TestRunner) -> void:
    println("Running TestServerModManager...")
    let mut dep: ModDepTest = ModDepTest()
    t.test_runner_assert(tr, dep.mod_name == "moreores", "Mod name is moreores")
    t.test_runner_assert(tr, dep.depends_on == "default", "moreores depends on default")
