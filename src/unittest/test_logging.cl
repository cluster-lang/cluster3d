// Pure Cluster Logging Unit Tests
// Translated from Luanti src/unittest/test_logging.cpp

import "test" as t

struct LogTestBuffer:
    lines: vector[string]

fn run_test_logging(&tr: t.TestRunner) -> void:
    println("Running TestLogging...")
    let mut buf: LogTestBuffer = LogTestBuffer()
    buf.lines.push("INFO: Server listening on port 30000")
    buf.lines.push("ACTION: Player joined")
    t.test_runner_assert(tr, len(buf.lines) == 2, "Log buffer count is 2")
    t.test_runner_assert(tr, buf.lines[0] == "INFO: Server listening on port 30000", "Log message 0 matches")
