// Pure Cluster Language Localhost Interactive Voxel Test Server
// Serves an interactive 3D WebGL voxel sandbox on http://localhost:8080

import "version" as ver
import "config" as cfg
import "constants" as cst
import "server" as srv
import "defaultsettings" as def_st
import "world_loader" as wld

fn get_html_payload() -> string:
    let mut content: string = read_file("/media/alamgir-zk/debian13-hdd/alamgir-zk/zk-company/CLUSTER-GAME/minecraft-cluster/src/web_client.html")
    if len(content) == 0 or content == "Error: File not found":
        content = read_file("/media/alamgir-zk/debian13-hdd/alamgir-zk/zk-company/minecraft-cluster/src/web_client.html")
    if len(content) == 0 or content == "Error: File not found":
        content = read_file("src/web_client.html")
    if len(content) == 0 or content == "Error: File not found":
        content = "<!DOCTYPE html><html><head><title>Minecraft-Cluster</title></head><body style='background:#111;color:#fff;font-family:sans-serif;padding:40px;'><h1>Minecraft-Cluster Server Online</h1><p>Pure Cluster Language Engine running on port 8080.</p></body></html>"
    return content

fn main() -> int:
    println("=================================================================")
    println("    MINECRAFT-CLUSTER | LOCALHOST INTERACTIVE TEST SERVER        ")
    println("=================================================================")
    println("Engine Banner : " + cfg.get_project_name() + " " + ver.get_version_string())
    println("Engine Build  : Pure Cluster Language Native (" + ver.get_version_hash() + ")")
    println("Status        : Initializing Voxel Engine and Loading World Data...")

    // Check Backrooms World (75abac35c7.zip)
    let br_cfg: wld.WorldConfig = wld.load_world_config("worlds/backrooms")
    if br_cfg.is_valid:
        println("Primary World : " + br_cfg.world_path + " (75abac35c7.zip - BackroomTest)")
        println("Game ID       : " + br_cfg.game_id + " (Official Luanti Liminal World)")
        println("Mapgen Seed   : " + br_cfg.seed + " (Profile: " + br_cfg.mapgen_name + ")")
        println("World Backend : " + br_cfg.backend + " (Time: " + str(br_cfg.time_of_day) + ")")
    else:
        let world_cfg: wld.WorldConfig = wld.load_world_config("worlds/sample_world")
        if world_cfg.is_valid:
            println("Active World  : " + world_cfg.world_path)
            println("Game ID       : " + world_cfg.game_id)
            println("Mapgen Seed   : " + world_cfg.seed + " (Profile: " + world_cfg.mapgen_name + ")")
            println("World Backend : " + world_cfg.backend + " (Time: " + str(world_cfg.time_of_day) + ")")
        else:
            println("Active World  : Default Procedural Terrain")

    let mut server_inst: srv.Server = srv.server_new()
    def_st.set_default_settings(server_inst.settings_obj)
    srv.server_step(server_inst, 0.05)
    srv.server_step(server_inst, 0.05)

    println("Voxel Engine  : Bootstrapped successfully (TPS target: 20)")
    println("Active Worlds : Metropolis Voxel City, Mars Space Colony (Starship Base), Backrooms, Skyblock, Hills, Mountains, Flatland")
    println("City Formats  : .clcity Native Blueprint Serializer & Parser Active")
    println("Controls      : Right-Click or F/E to Place Blocks | Left-Click or Q to Dig | R to Pick | 💾/📂 Blueprint")
    println("Web Sandbox   : Loading HTML5 / WebGL client interface...")

    let html: string = get_html_payload()
    println("Payload Size  : " + str(len(html)) + " bytes loaded")
    println("-----------------------------------------------------------------")
    println("  >> SERVER ACTIVE: Open your browser and navigate to: <<")
    println("  >>              http://localhost:8080                 <<")
    println("-----------------------------------------------------------------")
    println("Press Ctrl+C to stop the test server.")

    server_start(8080, html)
    return 0
