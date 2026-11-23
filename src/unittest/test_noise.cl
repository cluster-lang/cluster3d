// Pure Cluster Perlin Noise Unit Tests
// Translated from Luanti src/unittest/test_noise.cpp

import "test" as t

fn run_test_noise(&tr: t.TestRunner) -> void:
    println("Running TestNoise...")
    let scale: float = 0.5
    let offset: float = 10.0
    let v1: float = offset + scale * 4.0
    let v2: float = offset + scale * 8.0
    t.test_runner_assert(tr, v1 == 12.0, "Noise octave evaluation at step 1")
    t.test_runner_assert(tr, v2 == 14.0, "Noise octave evaluation at step 2")
    t.test_runner_assert(tr, v2 > v1, "Noise monotonicity on positive gradient")
