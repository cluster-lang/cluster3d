// Pure Cluster Client Scripting Coordinator
// Translated from Luanti src/script/scripting_client.h and scripting_client.cpp

struct ClientScripting:
    is_initialized: bool = false
    csm_enabled: bool = true
    loaded_csm_mods: int = 0
    client_steps: int = 0
    chat_messages_intercepted: int = 0

fn client_scripting_new() -> ClientScripting:
    let mut cs: ClientScripting = ClientScripting()
    cs.is_initialized = true
    return cs

fn client_scripting_step(&cs: ClientScripting, dtime: float) -> void:
    if not cs.is_initialized:
        return
    cs.client_steps = cs.client_steps + 1

fn client_scripting_on_chat_message(&cs: ClientScripting, msg: string) -> bool:
    cs.chat_messages_intercepted = cs.chat_messages_intercepted + 1
    // Return true if handled/suppressed by CSM
    return false

fn client_scripting_load_csm(&cs: ClientScripting, mod_name: string) -> bool:
    cs.loaded_csm_mods = cs.loaded_csm_mods + 1
    return true
