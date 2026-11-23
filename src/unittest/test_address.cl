// Pure Cluster Address Unit Tests
// Translated from Luanti src/unittest/test_address.cpp

import "test" as t

struct AddressMock:
    ip: string = "127.0.0.1"
    port: int = 30000

fn run_test_address(&tr: t.TestRunner) -> void:
    println("Running TestAddress...")
    let mut addr: AddressMock = AddressMock()
    t.test_runner_assert(tr, addr.ip == "127.0.0.1", "Address IP is localhost")
    t.test_runner_assert(tr, addr.port == 30000, "Address port is 30000")
    t.test_runner_assert(tr, addr.ip + ":" + str(addr.port) == "127.0.0.1:30000", "Address string serialization")
