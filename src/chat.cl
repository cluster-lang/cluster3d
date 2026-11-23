// Pure Cluster Chat Subsystem
// Translated from Luanti src/chat.h and chat.cpp

struct ChatMessage:
    sender: string = ""
    message: string = ""
    timestamp: int = 0

struct ChatManager:
    history: vector[ChatMessage]
    registered_commands: vector[string]

fn chat_manager_new() -> ChatManager:
    let cm: ChatManager = ChatManager()
    return cm

fn chat_manager_register_command(&cm: ChatManager, cmd: string) -> void:
    cm.registered_commands.push(cmd)

fn chat_manager_send_message(&cm: ChatManager, sender: string, text: string, ts: int) -> void:
    let mut msg: ChatMessage = ChatMessage()
    msg.sender = sender
    msg.message = text
    msg.timestamp = ts
    cm.history.push(msg)

fn chat_manager_get_message_count(cm: ChatManager) -> int:
    return len(cm.history)

fn chat_manager_is_command(cm: ChatManager, text: string) -> bool:
    if len(text) > 0 and text[0:1] == "/":
        return true
    return false
