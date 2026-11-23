// Pure Cluster MapBlock Mesh & Lighting System
// Translated from Luanti src/client/mapblock_mesh.h

import "mesh" as mesh
import "tile" as tile
import "meshgen/collector" as col

struct LightPair:
    light_day: int = 0
    light_night: int = 0

fn light_pair_pack(lp: LightPair) -> int:
    return (lp.light_day & 255) | ((lp.light_night & 255) << 8)

struct LightInfo:
    light_day: float = 0.0
    light_night: float = 0.0
    light_boosted: float = 0.0

fn light_info_get_pair(li: LightInfo, sunlight_boost: float) -> LightPair:
    let lp: LightPair = LightPair()
    let day: float = (1.0 - sunlight_boost) * li.light_day + sunlight_boost * li.light_boosted
    lp.light_day = int(day)
    lp.light_night = int(li.light_night)
    return lp

struct MeshMakeData:
    block_pos_x: int = 0
    block_pos_y: int = 0
    block_pos_z: int = 0
    crack_pos_x: int = -1
    crack_pos_y: int = -1
    crack_pos_z: int = -1
    ao_gamma_inv: float = 0.0
    generate_minimap: bool = false

struct MapBlockMesh:
    collector: col.MeshCollector = col.MeshCollector()
    mesh_data: mesh.Mesh3D = mesh.Mesh3D()
    has_animation: bool = false
    bounding_radius: float = 16.0

fn mapblock_mesh_new() -> MapBlockMesh:
    let mbm: MapBlockMesh = MapBlockMesh()
    return mbm

fn mapblock_mesh_build_from_collector(&mbm: MapBlockMesh) -> void:
    let mut m: mesh.Mesh3D = mesh.mesh_3d_new()
    let i: int = 0
    while i < mbm.collector.buffers.size():
        let mut buf: mesh.MeshBuffer = mesh.mesh_buffer_new()
        buf.layer = mbm.collector.buffers[i].layer
        buf.vertices = mbm.collector.buffers[i].vertices
        buf.indices = mbm.collector.buffers[i].indices
        mesh.mesh_3d_add_buffer(m, buf)
        i = i + 1
    mbm.mesh_data = m
