// Luanti / Minetest Procedural Tree & Plant Generator in Pure Cluster Language (.cl)

import "math/vector3" as vec
import "mapgen/mg_schematic" as sch

fn treegen_make_apple_tree() -> sch::Schematic:
    // Standard 5x7x5 tree schematic
    tree_sch := sch::schematic_new(vec::v3s16_new(5, 7, 5))
    // Trunk: x=2, z=2, y=0..4
    y := 0
    while y <= 4:
        sch::schematic_set_node(tree_sch, 2, y, 2, "default:tree")
        y = y + 1

    // Leaves canopy: y=3..5
    ly := 3
    while ly <= 5:
        lx := 0
        while lx <= 4:
            lz := 0
            while lz <= 4:
                if lx != 2 or lz != 2 or ly > 4:
                    sch::schematic_set_node(tree_sch, lx, ly, lz, "default:leaves")
                lz = lz + 1
            lx = lx + 1
        ly = ly + 1

    // Crown: y=6, 3x3
    cx := 1
    while cx <= 3:
        cz := 1
        while cz <= 3:
            sch::schematic_set_node(tree_sch, cx, 6, cz, "default:leaves")
            cz = cz + 1
        cx = cx + 1
    return tree_sch

fn treegen_make_bush() -> sch::Schematic:
    bush_sch := sch::schematic_new(vec::v3s16_new(3, 2, 3))
    sch::schematic_set_node(bush_sch, 1, 0, 1, "default:bush_stem")
    y := 0
    while y <= 1:
        x := 0
        while x <= 2:
            z := 0
            while z <= 2:
                if x != 1 or z != 1 or y != 0:
                    sch::schematic_set_node(bush_sch, x, y, z, "default:bush_leaves")
                z = z + 1
            x = x + 1
        y = y + 1
    return bush_sch
