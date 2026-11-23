// Pure Cluster Lua API Mod Channels Bindings
// Translated from Luanti src/script/lua_api/l_modchannels.h and l_modchannels.cpp

struct LuaModChannel:
    channel_name: string = ""
    is_registered: bool = false
    messages: vector[string]

struct LuaModChannelsApi:
    channels: vector[LuaModChannel]

fn lua_mod_channels_api_new() -> LuaModChannelsApi:
    let api: LuaModChannelsApi = LuaModChannelsApi()
    return api

fn lua_mod_channels_register(&api: LuaModChannelsApi, channel_name: string) -> bool:
    let mut ch: LuaModChannel = LuaModChannel()
    ch.channel_name = channel_name
    ch.is_registered = true
    api.channels.push(ch)
    return true

fn lua_mod_channels_send_msg(&api: LuaModChannelsApi, channel_name: string, msg: string) -> bool:
    let n: int = len(api.channels)
    let mut i: int = 0
    while i < n:
        if api.channels[i].channel_name == channel_name:
            api.channels[i].messages.push(msg)
            return true
        i = i + 1
    return false

fn lua_mod_channels_get_message_count(&api: LuaModChannelsApi, channel_name: string) -> int:
    let n: int = len(api.channels)
    let mut i: int = 0
    while i < n:
        if api.channels[i].channel_name == channel_name:
            return len(api.channels[i].messages)
        i = i + 1
    return 0
