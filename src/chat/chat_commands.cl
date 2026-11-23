// minecraft-cluster: Chat System & Slash Command Interpreter
// Ported from Luanti/Minetest (chat.cpp) to 100% Pure Cluster Language

import "../voxel/mapnode" as node

model CommandResult:
    handled: bool
    output: string
    new_time: int
    tp_x: float
    tp_y: float
    tp_z: float
    do_tp: bool
    give_item: string
    give_count: int
    set_x: int
    set_y: int
    set_z: int
    set_node: int
    do_setblock: bool

fn command_result_empty() -> CommandResult:
    return CommandResult(false, "", -1, 0.0, 0.0, 0.0, false, "", 0, 0, 0, 0, 0, false)

fn execute_command(cmd_line: string, player_name: string) -> CommandResult:
    if not cmd_line.startswith("/"):
        return command_result_empty()

    parts := cmd_line[1:].split(" ")
    if parts.len() == 0:
        return command_result_empty()

    cmd := parts[0]
    res := command_result_empty()
    res.handled = true

    if cmd == "help":
        res.output = "Available commands:\n  /help - Show this guide\n  /time <value> - Set world time (0-24000)\n  /give <item> [count] - Add items to inventory\n  /tp <x> <y> <z> - Teleport coordinates\n  /spawn - Return to world spawn point\n  /setblock <x> <y> <z> <block> - Place block in world\n  /status - Display server engine telemetry"
    elif cmd == "time":
        if parts.len() > 1:
            val := int(parts[1])
            res.new_time = val % 24000
            res.output = "Time of day set to " + str(res.new_time) + " ticks."
        else:
            res.output = "Usage: /time <0-24000>"
    elif cmd == "give":
        if parts.len() > 1:
            item := parts[1]
            count := 1
            if parts.len() > 2:
                count = int(parts[2])
            res.give_item = item
            res.give_count = count
            res.output = "Gave " + str(count) + "x " + item + " to " + player_name + "."
        else:
            res.output = "Usage: /give <item> [count]"
    elif cmd == "tp":
        if parts.len() >= 4:
            res.tp_x = float(parts[1])
            res.tp_y = float(parts[2])
            res.tp_z = float(parts[3])
            res.do_tp = true
            res.output = "Teleported " + player_name + " to (" + parts[1] + ", " + parts[2] + ", " + parts[3] + ")."
        else:
            res.output = "Usage: /tp <x> <y> <z>"
    elif cmd == "spawn":
        res.tp_x = 0.0
        res.tp_y = 15.0
        res.tp_z = 0.0
        res.do_tp = true
        res.output = "Teleported " + player_name + " to spawn (0, 15, 0)."
    elif cmd == "setblock":
        if parts.len() >= 5:
            res.set_x = int(parts[1])
            res.set_y = int(parts[2])
            res.set_z = int(parts[3])
            b_name := parts[4]
            res.set_node = node::node_from_name(b_name)
            res.do_setblock = true
            res.output = "Set block at (" + parts[1] + ", " + parts[2] + ", " + parts[3] + ") to " + b_name + "."
        else:
            res.output = "Usage: /setblock <x> <y> <z> <block_name>"
    elif cmd == "status":
        res.output = "Server running 100% Pure Cluster Language Engine (Minetest/Luanti Architecture)."
    else:
        res.output = "Unknown command: /" + cmd + ". Type /help for assistance."

    return res
