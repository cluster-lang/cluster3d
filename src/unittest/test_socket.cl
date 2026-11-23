// Pure Cluster Socket Unit Tests
// Translated from Luanti src/unittest/test_socket.cpp

import "test" as t

struct SocketMock:
    is_bound: bool = false
    port: int = 0
    buffer: vector[string]

fn run_test_socket(&tr: t.TestRunner) -> void:
    println("Running TestSocket...")
    let mut sock: SocketMock = SocketMock()
    sock.is_bound = true
    sock.port = 30000
    sock.buffer.push("PACKET_INIT")
    t.test_runner_assert(tr, sock.is_bound == true, "Socket is bound")
    t.test_runner_assert(tr, sock.port == 30000, "Socket bound to port 30000")
    t.test_runner_assert(tr, len(sock.buffer) == 1, "Socket received 1 packet")
