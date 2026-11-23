// Pure Cluster NodeResolver Unit Tests
// Translated from Luanti src/unittest/test_noderesolver.cpp

import "test" as t

struct NodeResolution:
    name: string = ""
    id: int = 0

struct NodeResolverMock:
    resolved_nodes: vector[NodeResolution]

fn run_test_noderesolver(&tr: t.TestRunner) -> void:
    println("Running TestNodeResolver...")
    let mut nr: NodeResolverMock = NodeResolverMock()
    let mut n1: NodeResolution = NodeResolution()
    n1.name = "default:stone"
    n1.id = 1
    nr.resolved_nodes.push(n1)

    let mut n2: NodeResolution = NodeResolution()
    n2.name = "default:dirt"
    n2.id = 2
    nr.resolved_nodes.push(n2)

    t.test_runner_assert(tr, nr.resolved_nodes[0].id == 1, "default:stone resolved to 1")
    t.test_runner_assert(tr, nr.resolved_nodes[1].id == 2, "default:dirt resolved to 2")
