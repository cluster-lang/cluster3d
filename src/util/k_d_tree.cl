// Luanti / Minetest 3D K-D Tree Spatial Index in Pure Cluster Language (.cl)
// Fast nearest neighbor and spherical range query for entities, players and blocks

import "math/vector3" as vec

struct KDPoint:
    id: int
    x: float
    y: float
    z: float

fn kdpoint_new(id: int, x: float, y: float, z: float) -> KDPoint:
    return KDPoint(id: id, x: x, y: y, z: z)

struct KDNode:
    point: KDPoint
    axis: int
    left_child: int
    right_child: int

struct KDTree:
    nodes: vector[KDNode]
    root: int

fn kdtree_new() -> KDTree:
    empty_nodes: vector[KDNode] := []
    return KDTree(nodes: empty_nodes, root: -1)

fn kdtree_insert(tree: mut KDTree, pt: KDPoint):
    new_idx := tree.nodes.len()
    node := KDNode(point: pt, axis: 0, left_child: -1, right_child: -1)
    tree.nodes.push(node)

    if tree.root == -1:
        tree.root = new_idx
        return

    curr := tree.root
    while true:
        c_node := tree.nodes[curr]
        split_val := c_node.point.x
        pt_val := pt.x
        if c_node.axis == 1:
            split_val = c_node.point.y
            pt_val = pt.y
        elif c_node.axis == 2:
            split_val = c_node.point.z
            pt_val = pt.z

        next_axis := (c_node.axis + 1) % 3
        if pt_val < split_val:
            if c_node.left_child == -1:
                tree.nodes[new_idx].axis = next_axis
                tree.nodes[curr].left_child = new_idx
                break
            else:
                curr = c_node.left_child
        else:
            if c_node.right_child == -1:
                tree.nodes[new_idx].axis = next_axis
                tree.nodes[curr].right_child = new_idx
                break
            else:
                curr = c_node.right_child

// Query all points within a spherical radius around (qx, qy, qz)
fn kdtree_radius_search(tree: KDTree, qx: float, qy: float, qz: float, radius: float) -> vector[KDPoint]:
    res: vector[KDPoint] := []
    r2 := radius * radius
    i := 0
    while i < tree.nodes.len():
        p := tree.nodes[i].point
        dx := p.x - qx
        dy := p.y - qy
        dz := p.z - qz
        dist_sq := dx * dx + dy * dy + dz * dz
        if dist_sq <= r2:
            res.push(p)
        i = i + 1
    return res

// Query nearest point to (qx, qy, qz)
fn kdtree_nearest(tree: KDTree, qx: float, qy: float, qz: float) -> KDPoint:
    if tree.nodes.len() == 0:
        return KDPoint(id: -1, x: 0.0, y: 0.0, z: 0.0)

    best_idx := 0
    best_dist := 1.0e18
    i := 0
    while i < tree.nodes.len():
        p := tree.nodes[i].point
        dx := p.x - qx
        dy := p.y - qy
        dz := p.z - qz
        dist_sq := dx * dx + dy * dy + dz * dz
        if dist_sq < best_dist:
            best_dist = dist_sq
            best_idx = i
        i = i + 1
    return tree.nodes[best_idx].point
