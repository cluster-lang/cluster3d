// Pure Cluster MapBlock Voxel Meshing Generator
// Translated from Luanti src/client/content_mapblock.h and content_mapblock.cpp

import "mesh" as mesh
import "tile" as tile
import "meshgen/collector" as col
import "mapblock_mesh" as mbm

struct MapblockMeshGenerator:
    make_data: mbm.MeshMakeData = mbm.MeshMakeData()
    collector: col.MeshCollector = col.MeshCollector()

fn mesh_generator_new(mdata: mbm.MeshMakeData) -> MapblockMeshGenerator:
    let gen: MapblockMeshGenerator = MapblockMeshGenerator()
    gen.make_data = mdata
    gen.collector = col.mesh_collector_new()
    return gen

fn mesh_generator_generate_node_box(&gen: MapblockMeshGenerator, x: float, y: float, z: float, layer: tile.TileLayer) -> void:
    let hx: float = 0.5
    let hy: float = 0.5
    let hz: float = 0.5

    // Top face
    col.mesh_collector_append_quad(
        gen.collector,
        layer,
        mesh.vertex_new(x - hx, y + hy, z - hz, 0.0, 1.0, 0.0, 0.0, 1.0),
        mesh.vertex_new(x - hx, y + hy, z + hz, 0.0, 1.0, 0.0, 0.0, 0.0),
        mesh.vertex_new(x + hx, y + hy, z + hz, 0.0, 1.0, 0.0, 1.0, 0.0),
        mesh.vertex_new(x + hx, y + hy, z - hz, 0.0, 1.0, 0.0, 1.0, 1.0)
    )

    // North face
    col.mesh_collector_append_quad(
        gen.collector,
        layer,
        mesh.vertex_new(x - hx, y - hy, z + hz, 0.0, 0.0, 1.0, 1.0, 1.0),
        mesh.vertex_new(x + hx, y - hy, z + hz, 0.0, 0.0, 1.0, 0.0, 1.0),
        mesh.vertex_new(x + hx, y + hy, z + hz, 0.0, 0.0, 1.0, 0.0, 0.0),
        mesh.vertex_new(x - hx, y + hy, z + hz, 0.0, 0.0, 1.0, 1.0, 0.0)
    )

    // East face
    col.mesh_collector_append_quad(
        gen.collector,
        layer,
        mesh.vertex_new(x + hx, y - hy, z - hz, 1.0, 0.0, 0.0, 1.0, 1.0),
        mesh.vertex_new(x + hx, y + hy, z - hz, 1.0, 0.0, 0.0, 1.0, 0.0),
        mesh.vertex_new(x + hx, y + hy, z + hz, 1.0, 0.0, 0.0, 0.0, 0.0),
        mesh.vertex_new(x + hx, y - hy, z + hz, 1.0, 0.0, 0.0, 0.0, 1.0)
    )

fn mesh_generator_generate_single_voxel(&gen: MapblockMeshGenerator, x: int, y: int, z: int, node_name: string) -> void:
    let layer: tile.TileLayer = tile.tile_layer_new(node_name + ".png", tile.TILE_MATERIAL_OPAQUE)
    mesh_generator_generate_node_box(gen, float(x), float(y), float(z), layer)
