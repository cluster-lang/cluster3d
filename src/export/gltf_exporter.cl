// Cluster3D: glTF 2.0 / GLB Binary Exporter Specification
// Pure Cluster Language module for generating game-ready 3D assets for Blender, Unreal, Godot & Unity

struct GltfHeader:
    magic: int = 1179937895  // ASCII 0x46546C67 = "glTF"
    version: int = 2
    length: int = 0

struct GltfMaterial:
    name: string = "BlockMaterial"
    base_color_r: float = 1.0
    base_color_g: float = 1.0
    base_color_b: float = 1.0
    base_color_a: float = 1.0
    metallic: float = 0.0
    roughness: float = 0.5
    emissive_r: float = 0.0
    emissive_g: float = 0.0
    emissive_b: float = 0.0

fn gltf_header_valid(h: GltfHeader) -> bool:
    return h.magic == 1179937895 and h.version == 2

fn gltf_material_json(m: GltfMaterial) -> string:
    let mut out: string = "{\"name\":\"" + m.name + "\",\"pbrMetallicRoughness\":{"
    out = out + "\"baseColorFactor\":[" + str(m.base_color_r) + "," + str(m.base_color_g) + "," + str(m.base_color_b) + "," + str(m.base_color_a) + "],"
    out = out + "\"metallicFactor\":" + str(m.metallic) + ","
    out = out + "\"roughnessFactor\":" + str(m.roughness) + "}"
    if m.emissive_r > 0.0 or m.emissive_g > 0.0 or m.emissive_b > 0.0:
        out = out + ",\"emissiveFactor\":[" + str(m.emissive_r) + "," + str(m.emissive_g) + "," + str(m.emissive_b) + "]"
    out = out + "}"
    return out

fn gltf_scene_json(mesh_count: int, vertex_count: int) -> string:
    let mut json: string = "{\"asset\":{\"version\":\"2.0\",\"generator\":\"Cluster3D Game Engine\"},"
    json = json + "\"scene\":0,\"scenes\":[{\"nodes\":[0]}],"
    json = json + "\"nodes\":[{\"name\":\"City_World\",\"mesh\":0}],"
    json = json + "\"meshes\":[{\"name\":\"City_Mesh\",\"primitives\":[{\"attributes\":{\"POSITION\":0,\"NORMAL\":1,\"COLOR_0\":2}}]}]}"
    return json
