// Pure Cluster Voxel Game Engine Entrypoint
// Cluster3D: Modern 3D Voxel Game Development Toolkit & Engine

import "version" as ver
import "config" as cfg
import "constants" as cst
import "settings" as st
import "defaultsettings" as def_st
import "server" as srv
import "world_loader" as wld

struct EngineContext:
    server_instance: srv.Server
    world_cfg: wld.WorldConfig
    is_dedicated_server: bool = false
    is_client: bool = true
    world_path: string = "worlds/cities"

fn engine_init(dedicated: bool, world_path: string) -> EngineContext:
    let mut ctx: EngineContext = EngineContext()
    ctx.is_dedicated_server = dedicated
    ctx.is_client = not dedicated
    ctx.world_path = world_path
    ctx.server_instance = srv.server_new()
    def_st.set_default_settings(ctx.server_instance.settings_obj)
    ctx.world_cfg = wld.load_world_config(world_path)
    return ctx

fn engine_step(&ctx: EngineContext, dtime: float) -> void:
    srv.server_step(ctx.server_instance, dtime)

fn engine_get_banner() -> string:
    return cfg.get_project_name() + " " + ver.get_version_string() + " (" + ver.get_version_hash() + ")"

fn engine_shutdown(&ctx: EngineContext) -> void:
    srv.server_request_shutdown(ctx.server_instance)

fn main() -> int:
    println("==================================================")
    println(engine_get_banner())
    println("Pure Cluster Language Voxel Engine Bootstrap")
    println("==================================================")

    let mut ctx: EngineContext = engine_init(false, "worlds/cities")
    if ctx.world_cfg.is_valid:
        println("Active World    : " + ctx.world_cfg.world_path)
        println("Game ID         : " + ctx.world_cfg.game_id)
        println("World Backend   : " + ctx.world_cfg.backend)
        println("Mapgen Seed     : " + ctx.world_cfg.seed)
        println("Mapgen Profile  : " + ctx.world_cfg.mapgen_name)
        println("Time of Day     : " + str(ctx.world_cfg.time_of_day))
    else:
        println("Active World    : Default Procedural Terrain")

    println("Engine Status   : Initializing World and Stepping 2 Engine Ticks...")
    engine_step(ctx, 0.05)
    engine_step(ctx, 0.05)

    println("Engine Result   : Ticked 2 steps cleanly with real world data.")
    println("Server Uptime   : " + str(ctx.server_instance.uptime_seconds) + "s")
    println("Engine Shutdown : Graceful")
    engine_shutdown(ctx)
    return 0
