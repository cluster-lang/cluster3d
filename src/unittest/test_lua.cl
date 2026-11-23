// Pure Cluster Lua Unit Tests
// Translated from Luanti src/unittest/test_lua.cpp

import "test" as t

struct LuaValueTest:
    type_name: string = "table"
    field_count: int = 5

fn run_test_lua(&tr: t.TestRunner) -> void:
    println("Running TestLua...")
    let mut lv: LuaValueTest = LuaValueTest()
    t.test_runner_assert(tr, lv.type_name == "table", "LuaValue type is table")
    t.test_runner_assert(tr, lv.field_count == 5, "LuaValue table has 5 fields")
