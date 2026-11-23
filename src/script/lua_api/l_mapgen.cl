// Pure Cluster Lua API Mapgen Bindings
// Translated from Luanti src/script/lua_api/l_mapgen.h and l_mapgen.cpp

struct LuaMapgenParams:
    mg_name: string = "v7"
    seed: int = 12345
    water_level: int = 1
    chunksize: int = 5
    flags: string = "caves,dungeons"

struct LuaMapgenApi:
    params: LuaMapgenParams
    registered_biomes: vector[string]
    registered_ores: vector[string]
    registered_decorations: vector[string]

fn lua_mapgen_api_new() -> LuaMapgenApi:
    let api: LuaMapgenApi = LuaMapgenApi()
    return api

fn lua_mapgen_register_biome(&api: LuaMapgenApi, biome_name: string) -> void:
    api.registered_biomes.push(biome_name)

fn lua_mapgen_register_ore(&api: LuaMapgenApi, ore_name: string) -> void:
    api.registered_ores.push(ore_name)

fn lua_mapgen_register_decoration(&api: LuaMapgenApi, deco_name: string) -> void:
    api.registered_decorations.push(deco_name)

fn lua_mapgen_get_biome_count(&api: LuaMapgenApi) -> int:
    return len(api.registered_biomes)

fn lua_mapgen_get_ore_count(&api: LuaMapgenApi) -> int:
    return len(api.registered_ores)

fn lua_mapgen_set_params(&api: LuaMapgenApi, p: LuaMapgenParams) -> void:
    api.params = p
