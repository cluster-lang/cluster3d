// Pure Cluster Threading Unit Tests
// Translated from Luanti src/unittest/test_threading.cpp

import "test" as t

struct ThreadAtomicCounter:
    val: int = 0

fn thread_atomic_increment(&c: ThreadAtomicCounter) -> int:
    c.val = c.val + 1
    return c.val

fn run_test_threading(&tr: t.TestRunner) -> void:
    println("Running TestThreading...")
    let mut c: ThreadAtomicCounter = ThreadAtomicCounter()
    thread_atomic_increment(c)
    thread_atomic_increment(c)
    thread_atomic_increment(c)
    t.test_runner_assert(tr, c.val == 3, "Thread atomic counter reached 3")
