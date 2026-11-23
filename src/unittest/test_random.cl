// Pure Cluster Pseudo-Random Unit Tests
// Translated from Luanti src/unittest/test_random.cpp

import "test" as t

struct PcgRandom:
    state: int = 1234567

fn pcg_random_next(&rng: PcgRandom) -> int:
    rng.state = (rng.state * 1103515245 + 12345) & 2147483647
    return rng.state

fn pcg_random_range(&rng: PcgRandom, min_val: int, max_val: int) -> int:
    let r: int = pcg_random_next(rng)
    let range: int = max_val - min_val + 1
    return min_val + (r % range)

fn run_test_random(&tr: t.TestRunner) -> void:
    println("Running TestRandom...")
    let mut rng: PcgRandom = PcgRandom()
    let r1: int = pcg_random_next(rng)
    let r2: int = pcg_random_next(rng)
    t.test_runner_assert(tr, r1 != r2, "PRNG produces non-constant values")
    
    let bounded: int = pcg_random_range(rng, 10, 20)
    t.test_runner_assert(tr, bounded >= 10 and bounded <= 20, "PRNG bounded within [10, 20]")
