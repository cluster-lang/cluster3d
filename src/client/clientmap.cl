// Pure Cluster Client Map & Mesh Cache
// Translated from Luanti src/client/clientmap.h and clientmap.cpp

import "mapblock_mesh" as mbm

struct MapDrawControl:
    wanted_range: float = 80.0
    range_all: bool = false
    allow_noclip: bool = false
    show_wireframe: bool = false

struct ClientMap:
    draw_control: MapDrawControl = MapDrawControl()
    cached_meshes: map[string, mbm.MapBlockMesh]
    total_rendered_blocks: int = 0

fn client_map_new() -> ClientMap:
    let cm: ClientMap = ClientMap()
    return cm

fn client_map_add_mesh(&cm: ClientMap, block_key: string, mesh: mbm.MapBlockMesh) -> void:
    cm.cached_meshes[block_key] = mesh

fn client_map_render_pass(&cm: ClientMap, cam_x: float, cam_y: float, cam_z: float) -> int:
    let count: int = 0
    for key, mesh in cm.cached_meshes:
        count = count + 1
    cm.total_rendered_blocks = count
    return count
