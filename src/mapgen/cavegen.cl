// Luanti / Minetest Procedural Cave Generation in Pure Cluster Language (.cl)

import "math/vector3" as vec

struct CavePoint:
    pos: vec::V3s16
    radius: int

struct CaveRoute:
    points: vector[CavePoint]

fn cave_route_new() -> CaveRoute:
    pts: vector[CavePoint] := []
    return CaveRoute(points: pts)

fn cave_route_add_point(route: mut CaveRoute, p: vec::V3s16, r: int):
    pt := CavePoint(pos: p, radius: r)
    route.points.push(pt)

fn cave_carve_point(route: CaveRoute, p: vec::V3s16) -> bool:
    i := 0
    while i < route.points.len():
        pt := route.points[i]
        dx := p.x - pt.pos.x
        dy := p.y - pt.pos.y
        dz := p.z - pt.pos.z
        if (dx * dx + dy * dy + dz * dz) <= (pt.radius * pt.radius):
            return true
        i = i + 1
    return false
