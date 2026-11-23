// Pure Cluster 3D Mesh & Geometry Pipeline
// Translated from Luanti src/client/mesh.h and mesh.cpp

import "tile" as tile

struct Vertex3D:
    x: float = 0.0
    y: float = 0.0
    z: float = 0.0
    nx: float = 0.0
    ny: float = 1.0
    nz: float = 0.0
    u: float = 0.0
    v: float = 0.0
    r: int = 255
    g: int = 255
    b: int = 255
    a: int = 255

struct MeshBuffer:
    vertices: vector[Vertex3D]
    indices: vector[int]
    layer: tile.TileLayer = tile.TileLayer()

struct Mesh3D:
    buffers: vector[MeshBuffer]
    min_x: float = 0.0
    min_y: float = 0.0
    min_z: float = 0.0
    max_x: float = 0.0
    max_y: float = 0.0
    max_z: float = 0.0

fn calculate_face_shading(nx: float, ny: float, nz: float) -> float:
    let x2: float = nx * nx
    let y2: float = ny * ny
    let z2: float = nz * nz
    if ny < 0.0:
        return 0.67082 * x2 + 0.447213 * y2 + 0.83666 * z2
    elif x2 > 0.001 or z2 > 0.001:
        return 0.67082 * x2 + 1.0 * y2 + 0.83666 * z2
    return 1.0

fn vertex_new(x: float, y: float, z: float, nx: float, ny: float, nz: float, u: float, v: float) -> Vertex3D:
    let vert: Vertex3D = Vertex3D()
    vert.x = x
    vert.y = y
    vert.z = z
    vert.nx = nx
    vert.ny = ny
    vert.nz = nz
    vert.u = u
    vert.v = v
    let shade: float = calculate_face_shading(nx, ny, nz)
    vert.r = int(255.0 * shade)
    vert.g = int(255.0 * shade)
    vert.b = int(255.0 * shade)
    return vert

fn mesh_buffer_new() -> MeshBuffer:
    let mb: MeshBuffer = MeshBuffer()
    return mb

fn mesh_buffer_add_vertex(&mb: MeshBuffer, vert: Vertex3D) -> int:
    let idx: int = mb.vertices.size()
    mb.vertices.push(vert)
    return idx

fn mesh_buffer_add_index(&mb: MeshBuffer, idx: int) -> void:
    mb.indices.push(idx)

fn mesh_buffer_add_quad(&mb: MeshBuffer, v0: Vertex3D, v1: Vertex3D, v2: Vertex3D, v3: Vertex3D) -> void:
    let i0: int = mesh_buffer_add_vertex(mb, v0)
    let i1: int = mesh_buffer_add_vertex(mb, v1)
    let i2: int = mesh_buffer_add_vertex(mb, v2)
    let i3: int = mesh_buffer_add_vertex(mb, v3)
    mesh_buffer_add_index(mb, i0)
    mesh_buffer_add_index(mb, i1)
    mesh_buffer_add_index(mb, i2)
    mesh_buffer_add_index(mb, i2)
    mesh_buffer_add_index(mb, i3)
    mesh_buffer_add_index(mb, i0)

fn mesh_3d_new() -> Mesh3D:
    let m: Mesh3D = Mesh3D()
    return m

fn mesh_3d_add_buffer(&m: Mesh3D, buf: MeshBuffer) -> void:
    m.buffers.push(buf)

fn create_cube_mesh(sx: float, sy: float, sz: float) -> Mesh3D:
    let mut m: Mesh3D = mesh_3d_new()
    let mut buf: MeshBuffer = mesh_buffer_new()
    let hx: float = sx * 0.5
    let hy: float = sy * 0.5
    let hz: float = sz * 0.5

    // Top face (+Y)
    mesh_buffer_add_quad(
        buf,
        vertex_new(-hx, hy, -hz, 0.0, 1.0, 0.0, 0.0, 1.0),
        vertex_new(-hx, hy, hz, 0.0, 1.0, 0.0, 0.0, 0.0),
        vertex_new(hx, hy, hz, 0.0, 1.0, 0.0, 1.0, 0.0),
        vertex_new(hx, hy, -hz, 0.0, 1.0, 0.0, 1.0, 1.0)
    )

    // Bottom face (-Y)
    mesh_buffer_add_quad(
        buf,
        vertex_new(-hx, -hy, -hz, 0.0, -1.0, 0.0, 0.0, 0.0),
        vertex_new(hx, -hy, -hz, 0.0, -1.0, 0.0, 1.0, 0.0),
        vertex_new(hx, -hy, hz, 0.0, -1.0, 0.0, 1.0, 1.0),
        vertex_new(-hx, -hy, hz, 0.0, -1.0, 0.0, 0.0, 1.0)
    )

    // North face (+Z)
    mesh_buffer_add_quad(
        buf,
        vertex_new(-hx, -hy, hz, 0.0, 0.0, 1.0, 1.0, 1.0),
        vertex_new(hx, -hy, hz, 0.0, 0.0, 1.0, 0.0, 1.0),
        vertex_new(hx, hy, hz, 0.0, 0.0, 1.0, 0.0, 0.0),
        vertex_new(-hx, hy, hz, 0.0, 0.0, 1.0, 1.0, 0.0)
    )

    // South face (-Z)
    mesh_buffer_add_quad(
        buf,
        vertex_new(-hx, -hy, -hz, 0.0, 0.0, -1.0, 0.0, 1.0),
        vertex_new(-hx, hy, -hz, 0.0, 0.0, -1.0, 0.0, 0.0),
        vertex_new(hx, hy, -hz, 0.0, 0.0, -1.0, 1.0, 0.0),
        vertex_new(hx, -hy, -hz, 0.0, 0.0, -1.0, 1.0, 1.0)
    )

    // East face (+X)
    mesh_buffer_add_quad(
        buf,
        vertex_new(hx, -hy, -hz, 1.0, 0.0, 0.0, 1.0, 1.0),
        vertex_new(hx, hy, -hz, 1.0, 0.0, 0.0, 1.0, 0.0),
        vertex_new(hx, hy, hz, 1.0, 0.0, 0.0, 0.0, 0.0),
        vertex_new(hx, -hy, hz, 1.0, 0.0, 0.0, 0.0, 1.0)
    )

    // West face (-X)
    mesh_buffer_add_quad(
        buf,
        vertex_new(-hx, -hy, -hz, -1.0, 0.0, 0.0, 0.0, 1.0),
        vertex_new(-hx, -hy, hz, -1.0, 0.0, 0.0, 1.0, 1.0),
        vertex_new(-hx, hy, hz, -1.0, 0.0, 0.0, 1.0, 0.0),
        vertex_new(-hx, hy, -hz, -1.0, 0.0, 0.0, 0.0, 0.0)
    )

    mesh_3d_add_buffer(m, buf)
    m.min_x = -hx
    m.min_y = -hy
    m.min_z = -hz
    m.max_x = hx
    m.max_y = hy
    m.max_z = hz
    return m
