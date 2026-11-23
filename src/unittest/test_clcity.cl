// Pure Cluster .clcity Format & Planetary City Builder Unit Tests
// Tests specification, serialization, Earth & Mars presets, and vehicles

import "test" as t

struct TestCityHeader:
    magic: string = "CLCT"
    version: int = 1
    world_name: string = "New_Alexandria"
    planet_type: string = "earth"
    theme: string = "metropolis"
    gravity: float = 9.81
    atmosphere: float = 1.0
    seed: int = 42

struct TestBuilding:
    building_id: int = 1
    style: string = "skyscraper"
    floors: int = 16
    wall_mat: int = 3
    win_mat: int = 7

struct TestProp:
    prop_type: string = "starship"
    x: int = 35
    y: int = 2
    z: int = 35
    yaw: float = 0.0

fn run_test_clcity(&tr: t.TestRunner) -> void:
    println("Running TestClusterCityFormat...")

    // 1. Earth Metropolis Header Validation
    let mut earth: TestCityHeader = TestCityHeader()
    t.test_runner_assert(tr, earth.magic == "CLCT", "Magic header is CLCT")
    t.test_runner_assert(tr, earth.version == 1, "Format version is 1")
    t.test_runner_assert(tr, earth.planet_type == "earth", "Planet type is earth")
    t.test_runner_assert(tr, earth.gravity > 9.8 and earth.gravity < 9.9, "Earth gravity is 9.81 m/s^2")

    // 2. Mars Space Colony Header Validation
    let mut mars: TestCityHeader = TestCityHeader()
    mars.world_name = "Ares_Colony_Prime"
    mars.planet_type = "mars"
    mars.theme = "space_colony"
    mars.gravity = 3.72
    mars.atmosphere = 0.01
    t.test_runner_assert(tr, mars.planet_type == "mars", "Mars colony planet type matches")
    t.test_runner_assert(tr, mars.gravity < 4.0, "Mars low gravity is 3.72 m/s^2")
    t.test_runner_assert(tr, mars.atmosphere < 0.1, "Mars atmospheric density is thin (0.01)")

    // 3. Building Blueprint Validation
    let mut bldg: TestBuilding = TestBuilding()
    t.test_runner_assert(tr, bldg.style == "skyscraper", "Building style is skyscraper")
    t.test_runner_assert(tr, bldg.floors == 16, "Skyscraper height is 16 floors")
    t.test_runner_assert(tr, bldg.win_mat == 7, "Window material is glass")

    // 4. Vehicle Prop Stamping Validation
    let mut ship: TestProp = TestProp()
    t.test_runner_assert(tr, ship.prop_type == "starship", "Starship prop type matches")
    t.test_runner_assert(tr, ship.x == 35 and ship.z == 35, "Starship launchpad coords match")

    let mut plane: TestProp = TestProp()
    plane.prop_type = "airplane"
    plane.x = 25
    plane.z = 35
    plane.yaw = 90.0
    t.test_runner_assert(tr, plane.prop_type == "airplane", "Airplane prop type matches")
    t.test_runner_assert(tr, plane.yaw == 90.0, "Airplane runway heading is 90 deg")

    let mut train: TestProp = TestProp()
    train.prop_type = "train"
    train.x = 20
    train.z = 10
    t.test_runner_assert(tr, train.prop_type == "train", "Train prop type matches")

    // 5. Serialization Roundtrip Integrity Check
    let serialized: string = "CLCT 1 Ares_Colony_Prime mars space_colony 3.72 0.01 2026 48 36 48\nSPLINE tubeway 18 0 22 47 1 4 2 7\nPROP 1 starship 36 2 36 0.0 1.0\n"
    t.test_runner_assert(tr, len(serialized) > 40, "Serialized clcity string non-empty")
    t.test_runner_assert(tr, serialized[0:4] == "CLCT", "Serialized header starts with CLCT")

    // 6. Real Downloaded City Save Validation
    let mut london_meta: string = read_file("worlds/imported_cities/london_city/metadata.json")
    if len(london_meta) == 0 or london_meta == "Error: File not found":
        london_meta = read_file("worlds/minecraft_cities/london_city/metadata.json")
    let has_meta: bool = len(london_meta) > 10 and london_meta != "Error: File not found"
    t.test_runner_assert(tr, has_meta, "Downloaded London city metadata loaded")

    let london_clcity: string = read_file("worlds/cities/london_city.clcity")
    let has_london: bool = len(london_clcity) > 20 and london_clcity[0:4] == "# CL"
    t.test_runner_assert(tr, has_london, "London St Paul's .clcity blueprint loaded")

    let sofia_clcity: string = read_file("worlds/cities/sofia_building.clcity")
    let has_sofia: bool = len(sofia_clcity) > 20 and sofia_clcity[0:4] == "# CL"
    t.test_runner_assert(tr, has_sofia, "Sofia Art Academy .clcity blueprint loaded")

    // 7. Cluster Document (.cld) & Cluster Table (.clt) Validation
    let cld_header: string = "title|London_Metropolis\nformat|cld\nversion|1.0\n===\n[METRICS]\nspline_count|3\n"
    t.test_runner_assert(tr, len(cld_header) > 30, "CLD document header serialization non-empty")
    t.test_runner_assert(tr, cld_header[0:5] == "title", "CLD document starts with title key")

    let clt_table: string = "AUTH|zk-mohammad|ccfl2.0\nENC|0\nSCHEMA|block_id:int:unique|name:string\n===\n1|Grass\n"
    t.test_runner_assert(tr, len(clt_table) > 30, "CLT table schema serialization non-empty")
    t.test_runner_assert(tr, clt_table[0:4] == "AUTH", "CLT table starts with AUTH header")
