// Pure Cluster Language - .clcity (Cluster City & Space Colony) Format & Engine
// Ultra-compact semantic blueprint format for procedural Earth cities and Space colonies

struct CityHeader:
    magic: string = "CLCT"
    version: int = 1
    world_name: string = "New_Alexandria"
    planet_type: string = "earth" // earth, mars, moon, orbital
    theme: string = "metropolis"   // metropolis, space_colony, cyberpunk
    gravity: float = 9.81
    atmosphere: float = 1.0
    seed: int = 42
    size_x: int = 48
    size_y: int = 32
    size_z: int = 48

struct TransitSpline:
    transit_type: string = "road" // road, highway, rail, runway, tubeway
    x1: int = 0
    z1: int = 0
    x2: int = 0
    z2: int = 0
    y: int = 1
    width: int = 4
    lanes: int = 2
    material: int = 11

struct BuildingBlueprint:
    building_id: int = 0
    name: string = ""
    style: string = "skyscraper" // skyscraper, brick_house, villa, biodome, launchpad, hab_module
    min_x: int = 0
    min_z: int = 0
    width: int = 8
    depth: int = 8
    base_y: int = 1
    floors: int = 5
    wall_material: int = 3
    window_material: int = 7
    roof_style: string = "flat"  // flat, pitched, dome, terrace, spire
    roof_material: int = 3

struct VehicleProp:
    prop_id: int = 0
    prop_type: string = "car" // starship, airplane, train, bus, car, rover, streetlight, fountain, solar_panel
    x: int = 0
    y: int = 1
    z: int = 0
    yaw: float = 0.0
    scale: float = 1.0

struct VoxelDelta:
    x: int = 0
    y: int = 0
    z: int = 0
    block_id: int = 0

struct CityWorld:
    header: CityHeader = CityHeader()
    spline_count: int = 0
    building_count: int = 0
    prop_count: int = 0
    delta_count: int = 0

// Preset Constructors
fn clcity_create_earth_metropolis() -> CityWorld:
    let mut city: CityWorld = CityWorld()
    city.header.world_name = "Metropolis_Downtown"
    city.header.planet_type = "earth"
    city.header.theme = "metropolis"
    city.header.gravity = 9.81
    city.header.atmosphere = 1.0
    city.header.seed = 101
    city.header.size_x = 48
    city.header.size_y = 32
    city.header.size_z = 48
    city.spline_count = 3
    city.building_count = 4
    city.prop_count = 6
    city.delta_count = 2
    return city

fn clcity_create_mars_space_colony() -> CityWorld:
    let mut colony: CityWorld = CityWorld()
    colony.header.world_name = "Ares_Colony_Prime"
    colony.header.planet_type = "mars"
    colony.header.theme = "space_colony"
    colony.header.gravity = 3.72
    colony.header.atmosphere = 0.01
    colony.header.seed = 2026
    colony.header.size_x = 48
    colony.header.size_y = 36
    colony.header.size_z = 48
    colony.spline_count = 2
    colony.building_count = 3
    colony.prop_count = 4
    colony.delta_count = 1
    return colony

// Serialization to .clcity text format
fn clcity_serialize(city: CityWorld) -> string:
    let mut out: string = "# CLUSTER CITY SPECIFICATION v1.0\n"
    out = out + "CLCT " + str(city.header.version) + " " + city.header.world_name + " " + city.header.planet_type + " "
    out = out + city.header.theme + " " + str(city.header.gravity) + " " + str(city.header.atmosphere) + " "
    out = out + str(city.header.seed) + " " + str(city.header.size_x) + " " + str(city.header.size_y) + " " + str(city.header.size_z) + "\n\n"

    // Metadata counts
    out = out + "META splines=" + str(city.spline_count) + " buildings=" + str(city.building_count)
    out = out + " props=" + str(city.prop_count) + " deltas=" + str(city.delta_count) + "\n\n"

    if city.header.planet_type == "mars":
        out = out + "# MARS SPACE COLONY SPECIFICATION\n"
        out = out + "SPLINE tubeway 18 0 22 47 1 4 2 7\n"
        out = out + "SPLINE runway 5 35 43 35 1 6 1 3\n"
        out = out + "BUILDING 1 Ares_Dome biodome 12 12 14 14 1 1 7 7 dome 7\n"
        out = out + "BUILDING 2 Hab_Pod hab_module 28 12 8 8 1 2 3 7 flat 3\n"
        out = out + "BUILDING 3 Launch_Pad launchpad 30 30 12 12 1 1 4 4 flat 4\n"
        out = out + "PROP 1 starship 36 2 36 0.0 1.0\n"
        out = out + "PROP 2 rover 16 1 16 45.0 1.0\n"
        out = out + "PROP 3 solar_panel 8 1 28 0.0 1.0\n"
        out = out + "PROP 4 solar_panel 10 1 28 0.0 1.0\n"
        out = out + "DELTA 20 2 20 13\n"
    else:
        out = out + "# EARTH METROPOLIS SPECIFICATION\n"
        out = out + "SPLINE road 18 0 22 47 1 4 2 11\n"
        out = out + "SPLINE road 0 18 47 22 1 4 2 11\n"
        out = out + "SPLINE rail 0 10 47 10 1 2 1 4\n"
        out = out + "BUILDING 1 Apex_Tower skyscraper 6 6 9 9 2 16 3 7 flat 3\n"
        out = out + "BUILDING 2 Brick_House brick_house 26 6 8 8 2 2 10 7 pitched 15\n"
        out = out + "BUILDING 3 Glass_Villa villa 26 26 9 9 2 2 5 7 terrace 3\n"
        out = out + "BUILDING 4 Civic_Center city_hall 6 26 11 11 2 3 3 7 spire 8\n"
        out = out + "PROP 1 starship 40 2 40 0.0 1.0\n"
        out = out + "PROP 2 airplane 25 1 35 90.0 1.0\n"
        out = out + "PROP 3 train 20 1 10 0.0 1.0\n"
        out = out + "PROP 4 bus 19 1 15 0.0 1.0\n"
        out = out + "PROP 5 car 21 1 25 180.0 1.0\n"
        out = out + "PROP 6 fountain 10 1 30 0.0 1.0\n"
        out = out + "DELTA 10 4 30 13\n"
        out = out + "DELTA 20 1 20 12\n"

    return out

// Deserializer
fn clcity_deserialize(data: string) -> CityWorld:
    let mut city: CityWorld = CityWorld()
    let n: int = len(data)
    if n < 4:
        return city

    let mut i: int = 0
    let mut line_start: int = 0
    while i <= n:
        if i == n or data[i:i + 1] == "\n":
            let line: string = data[line_start:i]
            let m: int = len(line)
            if m >= 4 and line[0:4] == "CLCT":
                // Parse header token
                city.header.magic = "CLCT"
                if m > 10:
                    // Extract planet type
                    if line_contains(line, "mars"):
                        city.header.planet_type = "mars"
                        city.header.theme = "space_colony"
                        city.header.gravity = 3.72
                        city.header.atmosphere = 0.01
                    else:
                        city.header.planet_type = "earth"
                        city.header.theme = "metropolis"
                        city.header.gravity = 9.81
                        city.header.atmosphere = 1.0
            elif m >= 6 and line[0:6] == "SPLINE":
                city.spline_count = city.spline_count + 1
            elif m >= 8 and line[0:8] == "BUILDING":
                city.building_count = city.building_count + 1
            elif m >= 4 and line[0:4] == "PROP":
                city.prop_count = city.prop_count + 1
            elif m >= 5 and line[0:5] == "DELTA":
                city.delta_count = city.delta_count + 1

            line_start = i + 1
        i = i + 1

    return city

fn line_contains(line: string, target: string) -> bool:
    let n: int = len(line)
    let tn: int = len(target)
    if tn > n:
        return false
    let mut i: int = 0
    while i <= n - tn:
        if line[i:i + tn] == target:
            return true
        i = i + 1
    return false

// File I/O
fn clcity_save_file(path: string, city: CityWorld) -> bool:
    let payload: string = clcity_serialize(city)
    let ret: int = file_write(path, payload)
    return ret >= 0

fn clcity_load_file(path: string) -> CityWorld:
    let content: string = read_file(path)
    if len(content) == 0 or content == "Error: File not found":
        return CityWorld()
    return clcity_deserialize(content)

// Conversion to .cld (Cluster Document Format)
fn clcity_to_cld(city: CityWorld) -> string:
    let mut out: string = "title|" + city.header.world_name + "\n"
    out = out + "format|cld\n"
    out = out + "version|1.0\n"
    out = out + "planet_type|" + city.header.planet_type + "\n"
    out = out + "theme|" + city.header.theme + "\n"
    out = out + "gravity|" + str(city.header.gravity) + "\n"
    out = out + "atmosphere|" + str(city.header.atmosphere) + "\n"
    out = out + "dimensions|" + str(city.header.size_x) + "x" + str(city.header.size_y) + "x" + str(city.header.size_z) + "\n"
    out = out + "===\n"
    out = out + "# CLUSTER 3D CITY DOCUMENT SPECIFICATION\n"
    out = out + "# High-Level Semantic Zoning, Transit Splines & Architectural Blueprints\n\n"
    out = out + "[METRICS]\n"
    out = out + "spline_count|" + str(city.spline_count) + "\n"
    out = out + "building_count|" + str(city.building_count) + "\n"
    out = out + "prop_count|" + str(city.prop_count) + "\n"
    out = out + "delta_count|" + str(city.delta_count) + "\n\n"
    out = out + "[TRANSIT_SPLINES]\n"
    if city.header.planet_type == "mars":
        out = out + "SPLINE|tubeway|18,0|22,47|y:1|width:4|lanes:2|material:7\n"
        out = out + "SPLINE|runway|5,35|43,35|y:1|width:6|lanes:1|material:3\n"
    else:
        out = out + "SPLINE|road|18,0|22,47|y:1|width:4|lanes:2|material:11\n"
        out = out + "SPLINE|road|0,18|47,22|y:1|width:4|lanes:2|material:11\n"
        out = out + "SPLINE|rail|0,10|47,10|y:1|width:2|lanes:1|material:4\n"
    return out

// Conversion to .clt (Cluster Table Format)
fn clcity_to_clt() -> string:
    let mut out: string = "AUTH|zk-mohammad|ccfl2.0\n"
    out = out + "ENC|0\n"
    out = out + "SCHEMA|block_id:int:unique|name:string|category:string|is_solid:bool|roughness:float|light:int\n"
    out = out + "===\n"
    out = out + "1|Grass|natural|true|0.85|0\n"
    out = out + "2|Dirt|natural|true|0.90|0\n"
    out = out + "3|Stone|natural|true|0.70|0\n"
    out = out + "4|Bedrock|natural|true|0.95|0\n"
    out = out + "5|Sand|natural|true|0.90|0\n"
    out = out + "6|Wood_Planks|building|true|0.60|0\n"
    out = out + "7|Glass|architectural|true|0.10|0\n"
    out = out + "8|Red_Brick|architectural|true|0.80|0\n"
    out = out + "9|Leaves|vegetation|true|0.85|0\n"
    out = out + "10|Road_Asphalt|infrastructure|true|0.75|0\n"
    out = out + "11|Concrete|architectural|true|0.65|0\n"
    out = out + "12|Water|fluid|false|0.05|0\n"
    out = out + "13|Street_Lamp|light|true|0.20|15\n"
    return out
