// minecraft-cluster: Client Game Loop, Interaction & Input Processing
// Ported from Luanti/Minetest (client/game.cpp) to 100% Pure Cluster Language

import "../world/world_map" as wm
import "../physics/raycast" as ray
import "../voxel/mapnode" as node
import "../items/craftdef" as craft
import "../chat/chat_commands" as chat
import "camera" as cam
import "renderer_ansi" as rend

model GameClient:
    player_x: float
    player_y: float
    player_z: float
    pitch_deg: float
    yaw_deg: float
    health: int
    selected_slot: int
    hotbar_names: vector[string]
    hotbar_counts: vector[int]
    status_msg: string

fn client_new(spawn_x: float, spawn_y: float, spawn_z: float) -> GameClient:
    names: vector[string] := ["pickaxe_stone", "wood", "torch", "stone", "sand", "dirt", "", "", ""]
    counts: vector[int] := [1, 16, 32, 64, 16, 64, 0, 0, 0]
    return GameClient(spawn_x, spawn_y, spawn_z, 0.0, 90.0, 20, 0, names, counts, "Welcome to Minecraft-Cluster!")

fn client_get_camera(gc: GameClient) -> cam::Camera:
    c := cam::camera_new(gc.player_x, gc.player_y + 1.6, gc.player_z)
    cam::camera_set_angles(c, gc.pitch_deg, gc.yaw_deg)
    return c

fn client_render_frame(gc: GameClient, w: wm::World, time_of_day: int) -> string:
    c := client_get_camera(gc)
    viewport := rend::render_viewport_frame(w, c, time_of_day, 44, 16)

    // Find what the crosshair is currently pointing at
    fwd := cam::camera_forward(c)
    hit := ray::raycast_voxel(w, c.pos_x, c.pos_y, c.pos_z, fwd[0], fwd[1], fwd[2], 6.0)
    target_info := "Air"
    if hit.hit:
        target_node := wm::world_get_node(w, hit.hit_x, hit.hit_y, hit.hit_z)
        target_info = node::node_name(target_node) + " at (" + str(hit.hit_x) + ", " + str(hit.hit_y) + ", " + str(hit.hit_z) + ")"

    // HUD Header & Coordinates
    hud := "================================================================================\n"
    hud = hud + " POS: X=" + str(int(gc.player_x)) + " Y=" + str(int(gc.player_y)) + " Z=" + str(int(gc.player_z))
    hud = hud + " | YAW: " + str(int(gc.yaw_deg)) + "° PITCH: " + str(int(gc.pitch_deg)) + "°"
    hud = hud + " | TIME: " + str(time_of_day) + " ticks\n"
    hud = hud + " TARGET: " + target_info + "\n"
    hud = hud + "--------------------------------------------------------------------------------\n"

    // Viewport
    hud = hud + viewport

    // Hotbar Display
    hud = hud + "--------------------------------------------------------------------------------\n"
    hud = hud + " HOTBAR: "
    s := 0
    while s < 9:
        prefix := "[" + str(s + 1) + ": "
        if s == gc.selected_slot:
            prefix = "\033[1;33m[" + str(s + 1) + ": *"
        item := gc.hotbar_names[s]
        if item == "":
            item = "-"
        cnt := ""
        if gc.hotbar_counts[s] > 1:
            cnt = "(" + str(gc.hotbar_counts[s]) + ")"
        suffix := "] "
        if s == gc.selected_slot:
            suffix = "*]\033[0m "
        hud = hud + prefix + item + cnt + suffix
        s = s + 1
    hud = hud + "\n"
    hud = hud + " STATUS: " + gc.status_msg + "\n"
    hud = hud + "================================================================================\n"
    return hud

fn client_handle_command(&gc: GameClient, &w: wm::World, input_cmd: string) -> string:
    inp := input_cmd
    if inp == "":
        return ""

    if inp.startswith("/"):
        c_res := chat::execute_command(inp, "ClusterMiner")
        if c_res.do_tp:
            gc.player_x = c_res.tp_x
            gc.player_y = c_res.tp_y
            gc.player_z = c_res.tp_z
        if c_res.give_item != "":
            // Add to selected slot or first available slot
            gc.hotbar_names[gc.selected_slot] = c_res.give_item
            gc.hotbar_counts[gc.selected_slot] = c_res.give_count
        if c_res.do_setblock:
            wm::world_set_node(w, c_res.set_x, c_res.set_y, c_res.set_z, c_res.set_node)
        gc.status_msg = c_res.output
        return c_res.output

    // Movement & Interaction
    c := client_get_camera(gc)
    fwd := cam::camera_forward(c)
    right := cam::camera_right(c)

    if inp == "w":
        gc.player_x = gc.player_x + fwd[0] * 1.0
        gc.player_z = gc.player_z + fwd[2] * 1.0
        gc.status_msg = "Moved forward."
    elif inp == "s":
        gc.player_x = gc.player_x - fwd[0] * 1.0
        gc.player_z = gc.player_z - fwd[2] * 1.0
        gc.status_msg = "Moved backward."
    elif inp == "a":
        gc.player_x = gc.player_x - right[0] * 1.0
        gc.player_z = gc.player_z - right[2] * 1.0
        gc.status_msg = "Strafed left."
    elif inp == "d":
        gc.player_x = gc.player_x + right[0] * 1.0
        gc.player_z = gc.player_z + right[2] * 1.0
        gc.status_msg = "Strafed right."
    elif inp == "q":
        gc.yaw_deg = gc.yaw_deg - 15.0
        if gc.yaw_deg < 0.0:
            gc.yaw_deg = gc.yaw_deg + 360.0
        gc.status_msg = "Turned left."
    elif inp == "e":
        gc.yaw_deg = gc.yaw_deg + 15.0
        if gc.yaw_deg >= 360.0:
            gc.yaw_deg = gc.yaw_deg - 360.0
        gc.status_msg = "Turned right."
    elif inp == "r":
        gc.pitch_deg = gc.pitch_deg + 10.0
        if gc.pitch_deg > 85.0:
            gc.pitch_deg = 85.0
        gc.status_msg = "Looked up."
    elif inp == "f":
        gc.pitch_deg = gc.pitch_deg - 10.0
        if gc.pitch_deg < -85.0:
            gc.pitch_deg = -85.0
        gc.status_msg = "Looked down."
    elif inp == "jump" or inp == " ":
        gc.player_y = gc.player_y + 1.2
        gc.status_msg = "Jumped."
    elif inp == "dig":
        hit := ray::raycast_voxel(w, c.pos_x, c.pos_y, c.pos_z, fwd[0], fwd[1], fwd[2], 6.0)
        if hit.hit:
            target_node := wm::world_get_node(w, hit.hit_x, hit.hit_y, hit.hit_z)
            if target_node != node::content_bedrock():
                n_name := node::node_name(target_node)
                wm::world_set_node(w, hit.hit_x, hit.hit_y, hit.hit_z, node::content_air())
                // Add dug block to selected hotbar slot
                gc.hotbar_names[gc.selected_slot] = n_name
                gc.hotbar_counts[gc.selected_slot] = gc.hotbar_counts[gc.selected_slot] + 1
                gc.status_msg = "Dug " + n_name + " at (" + str(hit.hit_x) + ", " + str(hit.hit_y) + ", " + str(hit.hit_z) + ")."
            else:
                gc.status_msg = "Cannot dig unbreakable bedrock!"
        else:
            gc.status_msg = "No block in reach to dig."
    elif inp == "place":
        cur_item := gc.hotbar_names[gc.selected_slot]
        if cur_item != "" and gc.hotbar_counts[gc.selected_slot] > 0:
            hit := ray::raycast_voxel(w, c.pos_x, c.pos_y, c.pos_z, fwd[0], fwd[1], fwd[2], 6.0)
            if hit.hit:
                px := hit.hit_x + hit.normal_x
                py := hit.hit_y + hit.normal_y
                pz := hit.hit_z + hit.normal_z
                block_to_place := node::node_from_name(cur_item)
                wm::world_set_node(w, px, py, pz, block_to_place)
                gc.hotbar_counts[gc.selected_slot] = gc.hotbar_counts[gc.selected_slot] - 1
                if gc.hotbar_counts[gc.selected_slot] == 0:
                    gc.hotbar_names[gc.selected_slot] = ""
                gc.status_msg = "Placed " + cur_item + " at (" + str(px) + ", " + str(py) + ", " + str(pz) + ")."
            else:
                gc.status_msg = "No block in reach to place against."
        else:
            gc.status_msg = "Selected slot is empty!"
    elif inp == "1" or inp == "2" or inp == "3" or inp == "4" or inp == "5" or inp == "6" or inp == "7" or inp == "8" or inp == "9":
        gc.selected_slot = int(inp) - 1
        gc.status_msg = "Switched to hotbar slot " + inp + "."
    else:
        gc.status_msg = "Commands: [W/A/S/D] Move | [Q/E] Turn | [R/F] Pitch | [dig] Mine | [place] Build | [1-9] Hotbar | [/command]"

    return gc.status_msg
