// Cluster3D: Wavefront OBJ / MTL Mesh Exporter
// Pure Cluster Language module for exporting 3D voxel cities to Blender & 3D tools

struct ObjVertex:
    x: float = 0.0
    y: float = 0.0
    z: float = 0.0

struct ObjFace:
    v1: int = 0
    v2: int = 0
    v3: int = 0
    material: string = "default"

fn format_obj_vertex(v: ObjVertex) -> string:
    return "v " + str(v.x) + " " + str(v.y) + " " + str(v.z) + "\n"

fn format_obj_normal(nx: float, ny: float, nz: float) -> string:
    return "vn " + str(nx) + " " + str(ny) + " " + str(nz) + "\n"

fn format_obj_face(f: ObjFace) -> string:
    return "f " + str(f.v1) + " " + str(f.v2) + " " + str(f.v3) + "\n"

fn build_mtl_entry(mat_name: string, r: float, g: float, b: float, rough: float, metal: float) -> string:
    let mut out: string = "newmtl " + mat_name + "\n"
    out = out + "Kd " + str(r) + " " + str(g) + " " + str(b) + "\n"
    out = out + "Pr " + str(rough) + "\n"
    out = out + "Pm " + str(metal) + "\n"
    out = out + "illum 2\n\n"
    return out
