// Pure Cluster Lua API Client Sound Bindings
// Translated from Luanti src/script/lua_api/l_client_sound.h and l_client_sound.cpp

struct LuaSoundHandle:
    handle_id: int = 0
    sound_name: string = ""
    gain: float = 1.0
    pitch: float = 1.0
    is_playing: bool = true

struct LuaClientSoundApi:
    next_handle: int = 1
    sounds: vector[LuaSoundHandle]

fn lua_client_sound_api_new() -> LuaClientSoundApi:
    let api: LuaClientSoundApi = LuaClientSoundApi()
    return api

fn lua_client_sound_play(&api: LuaClientSoundApi, name: string, gain: float, pitch: float) -> int:
    let id: int = api.next_handle
    api.next_handle = api.next_handle + 1
    let mut h: LuaSoundHandle = LuaSoundHandle()
    h.handle_id = id
    h.sound_name = name
    h.gain = gain
    h.pitch = pitch
    h.is_playing = true
    api.sounds.push(h)
    return id

fn lua_client_sound_stop(&api: LuaClientSoundApi, id: int) -> void:
    let n: int = len(api.sounds)
    let mut i: int = 0
    while i < n:
        if api.sounds[i].handle_id == id:
            api.sounds[i].is_playing = false
            return
        i = i + 1

fn lua_client_sound_is_playing(&api: LuaClientSoundApi, id: int) -> bool:
    let n: int = len(api.sounds)
    let mut i: int = 0
    while i < n:
        if api.sounds[i].handle_id == id:
            return api.sounds[i].is_playing
        i = i + 1
    return false
