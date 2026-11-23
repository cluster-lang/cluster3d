// Pure Cluster First-Person Wield Mesh Renderer
// Translated from Luanti src/client/wieldmesh.h and wieldmesh.cpp

import "mesh" as mesh
import "tile" as tile

struct ItemMeshBufferInfo:
    override_color_r: int = 255
    override_color_g: int = 255
    override_color_b: int = 255
    has_override_color: bool = false
    last_color_r: int = 255
    last_color_g: int = 255
    last_color_b: int = 255

struct WieldMeshSceneNode:
    item_name: string = ""
    item_mesh: mesh.Mesh3D = mesh.Mesh3D()
    buffer_info: vector[ItemMeshBufferInfo]
    swing_progress: float = 0.0
    is_swinging: bool = false
    pos_x: float = 0.2
    pos_y: float = -0.2
    pos_z: float = 0.4
    rot_x: float = 0.0
    rot_y: float = 45.0
    rot_z: float = 0.0

fn wield_mesh_new(item_name: string) -> WieldMeshSceneNode:
    let wm: WieldMeshSceneNode = WieldMeshSceneNode()
    wm.item_name = item_name
    wm.item_mesh = mesh.create_cube_mesh(0.1, 0.4, 0.1)
    return wm

fn wield_mesh_start_swing(&wm: WieldMeshSceneNode) -> void:
    wm.is_swinging = true
    wm.swing_progress = 0.0

fn wield_mesh_step(&wm: WieldMeshSceneNode, dtime: float) -> void:
    if wm.is_swinging:
        wm.swing_progress = wm.swing_progress + dtime * 4.0
        if wm.swing_progress >= 1.0:
            wm.swing_progress = 0.0
            wm.is_swinging = false
        let angle: float = 45.0 * (1.0 - wm.swing_progress)
        wm.rot_x = angle
