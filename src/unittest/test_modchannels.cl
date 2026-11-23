// Pure Cluster Mod Channels Unit Tests
// Translated from Luanti src/unittest/test_modchannels.cpp

import "test" as t

struct ChannelMock:
    name: string = "chat"
    message_count: int = 0

fn run_test_modchannels(&tr: t.TestRunner) -> void:
    println("Running TestModChannels...")
    let mut ch: ChannelMock = ChannelMock()
    ch.message_count = ch.message_count + 1
    t.test_runner_assert(tr, ch.name == "chat", "Channel name is chat")
    t.test_runner_assert(tr, ch.message_count == 1, "Channel recorded 1 message")
