// Pure Cluster Client Launcher
// Translated from Luanti src/client/clientlauncher.h and clientlauncher.cpp

import "renderingengine" as rengine
import "client" as client_mod

struct ClientLauncher:
    skip_main_menu: bool = false
    address: string = "127.0.0.1"
    port: int = 30000
    player_name: string = "singleplayer"
    engine: rengine.RenderingEngine = rengine.RenderingEngine()
    cl: client_mod.Client = client_mod.Client()

fn client_launcher_new() -> ClientLauncher:
    let cl: ClientLauncher = ClientLauncher()
    return cl

fn client_launcher_configure(&cl: ClientLauncher, host: string, port: int, name: string) -> void:
    cl.address = host
    cl.port = port
    cl.player_name = name

fn client_launcher_launch(&cl: ClientLauncher) -> bool:
    cl.engine = rengine.rendering_engine_new(1280, 720)
    cl.cl = client_mod.client_new(cl.address, cl.port, cl.player_name)
    return cl.cl.connected
