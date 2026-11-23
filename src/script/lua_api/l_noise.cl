// Pure Cluster Lua API Noise Bindings
// Translated from Luanti src/script/lua_api/l_noise.h and l_noise.cpp

struct LuaNoiseParams:
    offset: float = 0.0
    scale: float = 1.0
    spread_x: float = 250.0
    spread_y: float = 250.0
    spread_z: float = 250.0
    seed: int = 12345
    octaves: int = 3
    persist: float = 0.6

struct LuaPerlinNoise:
    params: LuaNoiseParams

fn lua_noise_new(params: LuaNoiseParams) -> LuaPerlinNoise:
    let mut noise: LuaPerlinNoise = LuaPerlinNoise()
    noise.params = params
    return noise

fn lua_noise_get_2d(&noise: LuaPerlinNoise, x: float, y: float) -> float:
    let freq: float = 1.0 / noise.params.spread_x
    let mut val: float = 0.0
    let mut cur_scale: float = noise.params.scale
    let mut cur_freq: float = freq
    let mut i: int = 0
    while i < noise.params.octaves:
        val = val + cur_scale * (x * cur_freq + y * cur_freq)
        cur_scale = cur_scale * noise.params.persist
        cur_freq = cur_freq * 2.0
        i = i + 1
    return noise.params.offset + val

fn lua_noise_get_3d(&noise: LuaPerlinNoise, x: float, y: float, z: float) -> float:
    let freq: float = 1.0 / noise.params.spread_x
    let mut val: float = 0.0
    let mut cur_scale: float = noise.params.scale
    let mut cur_freq: float = freq
    let mut i: int = 0
    while i < noise.params.octaves:
        val = val + cur_scale * (x * cur_freq + y * cur_freq + z * cur_freq)
        cur_scale = cur_scale * noise.params.persist
        cur_freq = cur_freq * 2.0
        i = i + 1
    return noise.params.offset + val
