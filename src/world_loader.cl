// Pure Cluster World Loader & Parser
// Loads real Luanti/Minetest world format (world.mt, map_meta.txt, env_meta.txt)

struct WorldConfig:
    world_path: string = ""
    game_id: string = ""
    backend: string = ""
    player_backend: string = ""
    auth_backend: string = ""
    mapgen_name: string = "v7"
    seed: string = "0"
    water_level: int = 1
    chunk_size: int = 5
    game_time: int = 0
    time_of_day: int = 12000
    is_valid: bool = false

fn parse_key_value(line: string, &key: string, &val: string) -> bool:
    let n: int = len(line)
    let mut eq_pos: int = -1
    let mut i: int = 0
    while i < n:
        if line[i:i + 1] == "=":
            eq_pos = i
            break
        i = i + 1

    if eq_pos == -1:
        return false

    let k: string = line[0:eq_pos]
    let v: string = line[eq_pos + 1:n]

    // Trim whitespace
    let mut ks: int = 0
    while ks < len(k) and (k[ks:ks + 1] == " " or k[ks:ks + 1] == "\t"):
        ks = ks + 1
    let mut ke: int = len(k)
    while ke > ks and (k[ke - 1:ke] == " " or k[ke - 1:ke] == "\t"):
        ke = ke - 1
    key = k[ks:ke]

    let mut vs: int = 0
    while vs < len(v) and (v[vs:vs + 1] == " " or v[vs:vs + 1] == "\t"):
        vs = vs + 1
    let mut ve: int = len(v)
    while ve > vs and (v[ve - 1:ve] == " " or v[ve - 1:ve] == "\t" or v[ve - 1:ve] == "\r"):
        ve = ve - 1
    val = v[vs:ve]
    return true

fn load_world_config(world_dir: string) -> WorldConfig:
    let mut cfg: WorldConfig = WorldConfig()
    cfg.world_path = world_dir

    let mt_path: string = world_dir + "/world.mt"
    let mt_content: string = read_file(mt_path)
    if len(mt_content) == 0 or mt_content == "Error: File not found":
        return cfg

    cfg.is_valid = true

    // Parse world.mt line by line
    let n: int = len(mt_content)
    let mut line_start: int = 0
    let mut i: int = 0
    while i <= n:
        if i == n or mt_content[i:i + 1] == "\n":
            let line: string = mt_content[line_start:i]
            let mut k: string = ""
            let mut v: string = ""
            if parse_key_value(line, k, v):
                if k == "gameid":
                    cfg.game_id = v
                elif k == "backend":
                    cfg.backend = v
                elif k == "player_backend":
                    cfg.player_backend = v
                elif k == "auth_backend":
                    cfg.auth_backend = v
            line_start = i + 1
        i = i + 1

    // Parse map_meta.txt
    let meta_path: string = world_dir + "/map_meta.txt"
    let meta_content: string = read_file(meta_path)
    if len(meta_content) > 0 and meta_content != "Error: File not found":
        let mn: int = len(meta_content)
        line_start = 0
        i = 0
        while i <= mn:
            if i == mn or meta_content[i:i + 1] == "\n":
                let line: string = meta_content[line_start:i]
                let mut k: string = ""
                let mut v: string = ""
                if parse_key_value(line, k, v):
                    if k == "mg_name":
                        cfg.mapgen_name = v
                    elif k == "seed":
                        cfg.seed = v
                    elif k == "water_level":
                        cfg.water_level = int(v)
                    elif k == "chunksize":
                        cfg.chunk_size = int(v)
                line_start = i + 1
            i = i + 1

    // Parse env_meta.txt
    let env_path: string = world_dir + "/env_meta.txt"
    let env_content: string = read_file(env_path)
    if len(env_content) > 0 and env_content != "Error: File not found":
        let en: int = len(env_content)
        line_start = 0
        i = 0
        while i <= en:
            if i == en or env_content[i:i + 1] == "\n":
                let line: string = env_content[line_start:i]
                let mut k: string = ""
                let mut v: string = ""
                if parse_key_value(line, k, v):
                    if k == "game_time":
                        cfg.game_time = int(v)
                    elif k == "time_of_day":
                        cfg.time_of_day = int(v)
                line_start = i + 1
            i = i + 1

    return cfg

fn main() -> int:
    println("==================================================")
    println("Minecraft-Cluster World Loader & Parser")
    println("==================================================")
    let cfg: WorldConfig = load_world_config("worlds/sample_world")
    if not cfg.is_valid:
        println("FAILED: Could not load world configuration!")
        return 1

    println("World Path     : " + cfg.world_path)
    println("Game ID        : " + cfg.game_id)
    println("World Backend  : " + cfg.backend)
    println("Player Backend : " + cfg.player_backend)
    println("Auth Backend   : " + cfg.auth_backend)
    println("Mapgen Name    : " + cfg.mapgen_name)
    println("World Seed     : " + cfg.seed)
    println("Water Level    : " + str(cfg.water_level))
    println("Chunk Size     : " + str(cfg.chunk_size))
    println("Game Time      : " + str(cfg.game_time) + " ticks")
    println("Time of Day    : " + str(cfg.time_of_day))
    println("--------------------------------------------------")
    println("SUCCESS: Real Luanti World Data Loaded & Parsed 100% in Pure Cluster!")
    return 0
