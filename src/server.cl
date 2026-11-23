// Pure Cluster Server Coordinator
// Translated from Luanti src/server.h and server.cpp

import "serverenvironment" as senv
import "servermap" as smap
import "emerge" as emg
import "chat" as ch
import "settings" as st

struct Server:
    c_env: senv.ServerEnvironment
    server_map: smap.ServerMap
    emerge_mgr: emg.EmergeManager
    chat_mgr: ch.ChatManager
    settings_obj: st.Settings
    is_running: bool = false
    uptime_seconds: float = 0.0
    tick_count: int = 0
    shutdown_requested: bool = false

fn server_new() -> Server:
    let mut s: Server = Server()
    s.c_env = senv.server_environment_new()
    s.server_map = smap.servermap_new()
    s.emerge_mgr = emg.emerge_manager_new()
    s.chat_mgr = ch.chat_manager_new()
    s.settings_obj = st.settings_new()
    s.is_running = true
    return s

fn server_step(&s: Server, dtime: float) -> void:
    if not s.is_running:
        return
    s.uptime_seconds = s.uptime_seconds + dtime
    s.tick_count = s.tick_count + 1
    senv.server_environment_step(s.c_env, dtime)

fn server_request_shutdown(&s: Server) -> void:
    s.shutdown_requested = true
    s.is_running = false

fn server_get_uptime(s: Server) -> float:
    return s.uptime_seconds

fn server_get_tick_count(s: Server) -> int:
    return s.tick_count
