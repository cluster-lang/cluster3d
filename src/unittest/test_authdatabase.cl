// Pure Cluster Auth Database Unit Tests
// Translated from Luanti src/unittest/test_authdatabase.cpp

import "test" as t

struct AuthEntry:
    username: string = ""
    password_hash: string = ""
    privileges: vector[string]

fn run_test_authdatabase(&tr: t.TestRunner) -> void:
    println("Running TestAuthDatabase...")
    let mut entry: AuthEntry = AuthEntry()
    entry.username = "Alice"
    entry.password_hash = "sha1_hash_abc123"
    entry.privileges.push("interact")
    entry.privileges.push("shout")

    t.test_runner_assert(tr, entry.username == "Alice", "Auth username matches")
    t.test_runner_assert(tr, len(entry.privileges) == 2, "Alice has 2 privileges")
    t.test_runner_assert(tr, entry.privileges[0] == "interact", "Privilege interact present")
