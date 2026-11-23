// Pure Cluster Mesh Collector & Buffer Aggregator
// Translated from Luanti src/client/meshgen/collector.h and collector.cpp

import "../tile" as tile
import "../mesh" as mesh

struct PreMeshBuffer:
    layer: tile.TileLayer = tile.TileLayer()
    indices: vector[int]
    vertices: vector[mesh.Vertex3D]

struct MeshCollector:
    buffers: vector[PreMeshBuffer]
    bounding_radius_sq: float = 0.0

fn mesh_collector_new() -> MeshCollector:
    let mc: MeshCollector = MeshCollector()
    return mc

fn mesh_collector_find_buffer(&mc: MeshCollector, layer: tile.TileLayer) -> int:
    let i: int = 0
    while i < mc.buffers.size():
        if mc.buffers[i].layer.texture_name == layer.texture_name and mc.buffers[i].layer.material_type == layer.material_type:
            return i
        i = i + 1
    let mut p: PreMeshBuffer = PreMeshBuffer()
    p.layer = layer
    let idx: int = mc.buffers.size()
    mc.buffers.push(p)
    return idx

fn mesh_collector_append_quad(&mc: MeshCollector, layer: tile.TileLayer, v0: mesh.Vertex3D, v1: mesh.Vertex3D, v2: mesh.Vertex3D, v3: mesh.Vertex3D) -> void:
    let buf_idx: int = mesh_collector_find_buffer(mc, layer)
    let base_idx: int = mc.buffers[buf_idx].vertices.size()
    mc.buffers[buf_idx].vertices.push(v0)
    mc.buffers[buf_idx].vertices.push(v1)
    mc.buffers[buf_idx].vertices.push(v2)
    mc.buffers[buf_idx].vertices.push(v3)
    mc.buffers[buf_idx].indices.push(base_idx)
    mc.buffers[buf_idx].indices.push(base_idx + 1)
    mc.buffers[buf_idx].indices.push(base_idx + 2)
    mc.buffers[buf_idx].indices.push(base_idx + 2)
    mc.buffers[buf_idx].indices.push(base_idx + 3)
    mc.buffers[buf_idx].indices.push(base_idx)
