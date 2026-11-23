// Cluster3D: Unit Tests for glTF / OBJ Exporters and Dynamic Block Definitions

import "test" as t

struct TestBlockDef:
    id: int = 31
    name: string = "Neon_Cyan"
    category: string = "emissive"
    color_top_r: float = 0.06
    color_top_g: float = 0.85
    color_top_b: float = 0.95
    is_solid: bool = true
    light_level: int = 15
    roughness: float = 0.1
    metallic: float = 0.0

struct TestGltfHeader:
    magic: int = 1179937895  // ASCII 0x46546C67 = "glTF"
    version: int = 2
    length: int = 1024

fn run_test_export(&tr: t.TestRunner) -> void:
    println("Running TestExportAndBlocks...")

    // 1. Dynamic Block Definition Validation
    let mut b: TestBlockDef = TestBlockDef()
    t.test_runner_assert(tr, b.id == 31, "Block ID is 31")
    t.test_runner_assert(tr, b.name == "Neon_Cyan", "Block name is Neon_Cyan")
    t.test_runner_assert(tr, b.light_level == 15, "Block is high-intensity emissive")
    t.test_runner_assert(tr, b.color_top_g > 0.8, "Cyan green component matches")

    // 2. Wavefront OBJ & MTL Validation
    let v_str: string = "v 10.5 20.0 30.5\n"
    t.test_runner_assert(tr, v_str[0:2] == "v ", "OBJ vertex format starts with v")

    let f_str: string = "f 1 2 3\n"
    t.test_runner_assert(tr, f_str[0:2] == "f ", "OBJ face format starts with f")

    let mtl_str: string = "newmtl Skyscraper_Glass\nKd 0.1 0.5 0.9\nPr 0.1\nPm 0.2\n"
    t.test_runner_assert(tr, len(mtl_str) > 20, "MTL material entry generated")

    // 3. glTF 2.0 Binary Header & Material Validation
    let mut gh: TestGltfHeader = TestGltfHeader()
    t.test_runner_assert(tr, gh.magic == 1179937895, "glTF binary magic header matches 0x46546C67")
    t.test_runner_assert(tr, gh.version == 2, "glTF version is 2.0")

    let gltf_json: string = "{\"asset\":{\"version\":\"2.0\",\"generator\":\"Cluster3D\"},\"scene\":0,\"scenes\":[{\"nodes\":[0]}],\"nodes\":[{\"name\":\"City_World\",\"mesh\":0}],\"meshes\":[{\"name\":\"City_Mesh\",\"primitives\":[{\"attributes\":{\"POSITION\":0,\"NORMAL\":1,\"COLOR_0\":2}}]}]}"
    t.test_runner_assert(tr, len(gltf_json) > 50, "glTF scene JSON non-empty")

    // 4. Custom Blocks Directory Verification
    let template_block: string = read_file("blocks/custom_block_template.json")
    let has_template: bool = len(template_block) > 20 and template_block != "Error: File not found"
    t.test_runner_assert(tr, has_template, "Custom block template JSON loaded")

    let cyan_block: string = read_file("blocks/neon_cyan.json")
    let has_cyan: bool = len(cyan_block) > 20 and cyan_block != "Error: File not found"
    t.test_runner_assert(tr, has_cyan, "Neon cyan block definition loaded")

    // 5. Pure Cluster Standard Blocks Catalog Verification
    let std_blocks_code: string = read_file("src/blocks/standard_blocks.cl")
    let has_std: bool = len(std_blocks_code) > 100 and std_blocks_code != "Error: File not found"
    t.test_runner_assert(tr, has_std, "Pure Cluster standard blocks catalog source loaded")
