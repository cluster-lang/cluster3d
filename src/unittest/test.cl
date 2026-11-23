// Pure Cluster Unit Test Framework
// Translated from Luanti src/unittest/test.h and test.cpp

struct TestRunner:
    total_tests: int = 0
    passed_tests: int = 0
    failed_tests: int = 0
    failures: vector[string]

fn test_runner_new() -> TestRunner:
    let tr: TestRunner = TestRunner()
    return tr

fn test_runner_assert(&tr: TestRunner, cond: bool, test_name: string) -> void:
    tr.total_tests = tr.total_tests + 1
    if cond:
        tr.passed_tests = tr.passed_tests + 1
        println("  [PASS] " + test_name)
    else:
        tr.failed_tests = tr.failed_tests + 1
        tr.failures.push(test_name)
        println("  [FAIL] " + test_name)

fn test_runner_summary(tr: TestRunner) -> bool:
    println("--------------------------------------------------")
    println("Test Summary: " + str(tr.passed_tests) + " passed, " + str(tr.failed_tests) + " failed (Total: " + str(tr.total_tests) + ")")
    println("--------------------------------------------------")
    return tr.failed_tests == 0
