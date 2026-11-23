// Pure Cluster Client Coordinator
// Translated from Luanti src/client/client.h

import "clientenvironment" as cenv
import "clientevent" as ce
import "event_manager" as em
import "clientmedia" as cm
import "inputhandler" as ih

struct Client:
    server_address: string = "127.0.0.1"
    server_port: int = 30000
    connected: bool = false
    player_name: string = "player"
    cl_env: cenv.ClientEnvironment = cenv.ClientEnvironment()
    events: em.EventManager = em.EventManager()
    media_mgr: cm.ClientMediaDownloader = cm.ClientMediaDownloader()
    input: ih.InputHandler = ih.InputHandler()
    chat_queue: vector[string]
    received_chat: vector[string]
    protocol_version: int = 42

fn client_connect(&c: Client, host: string, port: int, name: string) -> bool:
    c.server_address = host
    c.server_port = port
    c.player_name = name
    c.cl_env = cenv.client_env_new(name)
    c.connected = true
    return true

fn client_new(host: string, port: int, name: string) -> Client:
    let mut c: Client = Client()
    client_connect(c, host, port, name)
    return c

fn client_disconnect(&c: Client) -> void:
    c.connected = false
    em.event_manager_clear(c.events)

fn client_send_chat_message(&c: Client, message: string) -> void:
    c.chat_queue.push(message)

fn client_receive_chat_message(&c: Client, sender: string, message: string) -> void:
    let formatted: string = "<" + sender + "> " + message
    c.received_chat.push(formatted)

fn client_step(&c: Client, dtime: float) -> void:
    if not c.connected:
        return
    cenv.client_env_step(c.cl_env, dtime)
