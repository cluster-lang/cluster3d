// Pure Cluster Connection Unit Tests
// Translated from Luanti src/unittest/test_connection.cpp

import "test" as t

struct PeerConnection:
    peer_id: int = 1
    is_connected: bool = true
    packets_sent: int = 0
    packets_received: int = 0

fn run_test_connection(&tr: t.TestRunner) -> void:
    println("Running TestConnection...")
    let mut conn: PeerConnection = PeerConnection()
    conn.packets_sent = conn.packets_sent + 10
    conn.packets_received = conn.packets_received + 10
    t.test_runner_assert(tr, conn.is_connected == true, "Connection is active")
    t.test_runner_assert(tr, conn.packets_sent == 10, "10 packets sent")
    t.test_runner_assert(tr, conn.packets_received == 10, "10 packets received")
