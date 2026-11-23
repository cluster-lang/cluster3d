// minecraft-cluster: 6-Face Hidden Surface Removal Voxel Mesher
// Ported from Luanti/Minetest (client/mapblock_mesh.cpp) to 100% Pure Cluster Language

import "../voxel/mapnode" as node
import "../voxel/mapblock" as mb

model MeshFace:
    content: int
    light: int
    nx: int
    ny: int
    nz: int
    x: int
    y: int
    z: int

model ChunkMesh:
    quad_count: int
    faces: vector[MeshFace]

fn chunk_mesh_empty() -> ChunkMesh:
    f: vector[MeshFace] := []
    return ChunkMesh(0, f)

fn mesh_generate_block(b: mb::MapBlock) -> ChunkMesh:
    m := chunk_mesh_empty()

    lz := 0
    while lz < 16:
        ly := 0
        while ly < 16:
            lx := 0
            while lx < 16:
                c := mb::mapblock_get_node(b, lx, ly, lz)
                if node::mapnode_is_solid(node::mapnode_new(c, 0, 0)):
                    l_val := mb::mapblock_get_light(b, lx, ly, lz)

                    // 1. +Y Top Face (Check neighbor ly + 1)
                    n_top := mb::mapblock_get_node(b, lx, ly + 1, lz)
                    if node::mapnode_is_transparent(node::mapnode_new(n_top, 0, 0)):
                        m.faces.push(MeshFace(c, l_val, 0, 1, 0, lx, ly, lz))
                        m.quad_count = m.quad_count + 1

                    // 2. -Y Bottom Face (Check neighbor ly - 1)
                    n_bot := mb::mapblock_get_node(b, lx, ly - 1, lz)
                    if node::mapnode_is_transparent(node::mapnode_new(n_bot, 0, 0)):
                        m.faces.push(MeshFace(c, l_val, 0, -1, 0, lx, ly, lz))
                        m.quad_count = m.quad_count + 1

                    // 3. +X Right Face (Check neighbor lx + 1)
                    n_right := mb::mapblock_get_node(b, lx + 1, ly, lz)
                    if node::mapnode_is_transparent(node::mapnode_new(n_right, 0, 0)):
                        m.faces.push(MeshFace(c, l_val, 1, 0, 0, lx, ly, lz))
                        m.quad_count = m.quad_count + 1

                    // 4. -X Left Face (Check neighbor lx - 1)
                    n_left := mb::mapblock_get_node(b, lx - 1, ly, lz)
                    if node::mapnode_is_transparent(node::mapnode_new(n_left, 0, 0)):
                        m.faces.push(MeshFace(c, l_val, -1, 0, 0, lx, ly, lz))
                        m.quad_count = m.quad_count + 1

                    // 5. +Z Front Face (Check neighbor lz + 1)
                    n_front := mb::mapblock_get_node(b, lx, ly, lz + 1)
                    if node::mapnode_is_transparent(node::mapnode_new(n_front, 0, 0)):
                        m.faces.push(MeshFace(c, l_val, 0, 0, 1, lx, ly, lz))
                        m.quad_count = m.quad_count + 1

                    // 6. -Z Back Face (Check neighbor lz - 1)
                    n_back := mb::mapblock_get_node(b, lx, ly, lz - 1)
                    if node::mapnode_is_transparent(node::mapnode_new(n_back, 0, 0)):
                        m.faces.push(MeshFace(c, l_val, 0, 0, -1, lx, ly, lz))
                        m.quad_count = m.quad_count + 1

                lx = lx + 1
            ly = ly + 1
        lz = lz + 1

    return m
