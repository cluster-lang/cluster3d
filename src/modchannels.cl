// Pure Cluster Mod Channels Manager
// Translated from Luanti src/modchannels.h and modchannels.cpp

struct ModChannelMessage:
    channel_name: string = ""
    sender: string = ""
    message: string = ""

struct ModChannelMgr:
    registered_channels: vector[string]
    message_log: vector[ModChannelMessage]

fn mod_channel_mgr_new() -> ModChannelMgr:
    let mgr: ModChannelMgr = ModChannelMgr()
    return mgr

fn mod_channel_mgr_register_channel(&mgr: ModChannelMgr, name: string) -> bool:
    let n: int = len(mgr.registered_channels)
    let mut i: int = 0
    while i < n:
        if mgr.registered_channels[i] == name:
            return false
        i = i + 1
    mgr.registered_channels.push(name)
    return true

fn mod_channel_mgr_broadcast(&mgr: ModChannelMgr, name: string, sender: string, msg: string) -> void:
    let mut m: ModChannelMessage = ModChannelMessage()
    m.channel_name = name
    m.sender = sender
    m.message = msg
    mgr.message_log.push(m)

fn mod_channel_mgr_channel_count(mgr: ModChannelMgr) -> int:
    return len(mgr.registered_channels)

fn mod_channel_mgr_message_count(mgr: ModChannelMgr) -> int:
    return len(mgr.message_log)
