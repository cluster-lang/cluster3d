// Pure Cluster Lua API Minimap Bindings
// Translated from Luanti src/script/lua_api/l_minimap.h and l_minimap.cpp

struct LuaMinimap:
    mode: int = 0
    is_visible: bool = true
    angle: float = 0.0

fn lua_minimap_new() -> LuaMinimap:
    let mm: LuaMinimap = LuaMinimap()
    return mm

fn lua_minimap_get_mode(&mm: LuaMinimap) -> int:
    return mm.mode

fn lua_minimap_set_mode(&mm: LuaMinimap, mode: int) -> void:
    mm.mode = mode

fn lua_minimap_is_visible(&mm: LuaMinimap) -> bool:
    return mm.is_visible

fn lua_minimap_set_visible(&mm: LuaMinimap, visible: bool) -> void:
    mm.is_visible = visible

fn lua_minimap_set_angle(&mm: LuaMinimap, angle: float) -> void:
    mm.angle = angle
