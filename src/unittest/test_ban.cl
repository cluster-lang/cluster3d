// Pure Cluster Ban Manager Unit Tests
// Translated from Luanti src/unittest/test_ban.cpp

import "test" as t

struct BanList:
    banned_ips: vector[string]

fn run_test_ban(&tr: t.TestRunner) -> void:
    println("Running TestBan...")
    let mut bl: BanList = BanList()
    bl.banned_ips.push("192.168.1.50")
    t.test_runner_assert(tr, len(bl.banned_ips) == 1, "Ban list has 1 banned IP")
    t.test_runner_assert(tr, bl.banned_ips[0] == "192.168.1.50", "Banned IP matches")
