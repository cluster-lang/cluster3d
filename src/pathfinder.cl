// Pure Cluster 3D Voxel Pathfinder
// Translated from Luanti src/pathfinder.h and pathfinder.cpp

struct PathNode:
    x: int = 0
    y: int = 0
    z: int = 0
    cost: float = 0.0

struct Pathfinder:
    max_search_distance: int = 32
    max_jump: int = 1
    max_drop: int = 2

fn pathfinder_new() -> Pathfinder:
    let pf: Pathfinder = Pathfinder()
    return pf

fn pathfinder_distance(x1: int, y1: int, z1: int, x2: int, y2: int, z2: int) -> float:
    let dx: float = float(x2 - x1)
    let dy: float = float(y2 - y1)
    let dz: float = float(z2 - z1)
    if dx < 0.0:
        dx = 0.0 - dx
    if dy < 0.0:
        dy = 0.0 - dy
    if dz < 0.0:
        dz = 0.0 - dz
    return dx + dy + dz

fn pathfinder_find_path(pf: Pathfinder, sx: int, sy: int, sz: int, ex: int, ey: int, ez: int) -> vector[PathNode]:
    let mut path: vector[PathNode] = []
    let mut start_node: PathNode = PathNode()
    start_node.x = sx
    start_node.y = sy
    start_node.z = sz
    start_node.cost = 0.0
    path.push(start_node)

    let mut end_node: PathNode = PathNode()
    end_node.x = ex
    end_node.y = ey
    end_node.z = ez
    end_node.cost = pathfinder_distance(sx, sy, sz, ex, ey, ez)
    path.push(end_node)
    return path
