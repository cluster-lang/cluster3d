// Pure Cluster Luanti/Minetest Voxel Engine Entrypoint
// Translated from Luanti src/main.cpp

import "version" as ver
import "config" as cfg
import "constants" as cst
import "settings" as st
import "defaultsettings" as def_st
import "server" as srv

struct EngineContext:
    server_instance: srv.Server
    is_dedicated_server: bool = false
    is_client: bool = true
    world_path: string = "worlds/default"

fn engine_init(dedicated: bool, world_path: string) -> EngineContext:
    let mut ctx: EngineContext = EngineContext()
    ctx.is_dedicated_server = dedicated
    ctx.is_client = not dedicated
    ctx.world_path = world_path
    ctx.server_instance = srv.server_new()
    def_st.set_default_settings(ctx.server_instance.settings_obj)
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

    let mut ctx: EngineContext = engine_init(false, "worlds/default")
    engine_step(ctx, 0.05)
    engine_step(ctx, 0.05)

    println("Engine initialized and ticked 2 steps cleanly.")
    println("Uptime: " + str(srv.server_get_uptime(ctx.server_instance)) + "s")
    engine_shutdown(ctx)
    return 0
