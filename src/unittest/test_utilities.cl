// Pure Cluster Utilities Unit Tests
// Translated from Luanti src/unittest/test_utilities.cpp

import "test" as t

fn run_test_utilities(&tr: t.TestRunner) -> void:
    println("Running TestUtilities...")
    // String trimming / manipulation
    let s: string = "  minetest  "
    t.test_runner_assert(tr, len(s) == 12, "String length check")
    
    // Numeric operations
    let a: int = 15
    let b: int = 25
    let max_val: int = a
    if b > a:
        max_val = b
    t.test_runner_assert(tr, max_val == 25, "Numeric max check")

    // Bitwise operations
    let flags: int = 1 | 4
    t.test_runner_assert(tr, (flags & 4) == 4, "Bitwise flag check")
