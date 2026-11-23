// Pure Cluster Lua API Camera Bindings
// Translated from Luanti src/script/lua_api/l_camera.h and l_camera.cpp

struct LuaCamera:
    camera_mode: int = 0
    fov: float = 72.0
    offset_x: float = 0.0
    offset_y: float = 0.0
    offset_z: float = 0.0

fn lua_camera_new() -> LuaCamera:
    let cam: LuaCamera = LuaCamera()
    return cam

fn lua_camera_get_mode(&cam: LuaCamera) -> int:
    return cam.camera_mode

fn lua_camera_set_mode(&cam: LuaCamera, mode: int) -> void:
    cam.camera_mode = mode

fn lua_camera_get_fov(&cam: LuaCamera) -> float:
    return cam.fov

fn lua_camera_set_fov(&cam: LuaCamera, fov: float) -> void:
    cam.fov = fov

fn lua_camera_set_offset(&cam: LuaCamera, ox: float, oy: float, oz: float) -> void:
    cam.offset_x = ox
    cam.offset_y = oy
    cam.offset_z = oz
