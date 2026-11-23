// Pure Cluster Lua API Crafting
// Translated from Luanti src/script/lua_api/l_craft.h and l_craft.cpp

struct LuaCraftRecipe:
    recipe_type: string = "shaped"
    output_item: string = ""
    output_count: int = 1
    width: int = 0
    recipe_grid: vector[string]

struct LuaCraftApi:
    recipes: vector[LuaCraftRecipe]

fn lua_craft_api_new() -> LuaCraftApi:
    let api: LuaCraftApi = LuaCraftApi()
    return api

fn lua_craft_register(&api: LuaCraftApi, r_type: string, output: string, count: int, grid: vector[string], width: int) -> void:
    let mut rec: LuaCraftRecipe = LuaCraftRecipe()
    rec.recipe_type = r_type
    rec.output_item = output
    rec.output_count = count
    rec.width = width
    let n: int = len(grid)
    let mut i: int = 0
    while i < n:
        rec.recipe_grid.push(grid[i])
        i = i + 1
    api.recipes.push(rec)

fn lua_craft_get_recipe_count(&api: LuaCraftApi) -> int:
    return len(api.recipes)

fn lua_craft_find_recipe(&api: LuaCraftApi, output_item: string) -> int:
    let n: int = len(api.recipes)
    let mut i: int = 0
    while i < n:
        if api.recipes[i].output_item == output_item:
            return i
        i = i + 1
    return -1
