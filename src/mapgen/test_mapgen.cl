// Test Suite for minecraft-cluster/src/mapgen modules in Pure Cluster Language

import "math/vector3" as vec
import "mapgen/mapgen" as mg
import "mapgen/mg_biome" as bmg
import "mapgen/mg_ore" as ore
import "mapgen/mg_decoration" as deco
import "mapgen/mg_schematic" as sch
import "mapgen/treegen" as tg
import "mapgen/cavegen" as cg
import "mapgen/dungeongen" as dg
import "mapgen/mapgen_singlenode" as m_single
import "mapgen/mapgen_flat" as m_flat
import "mapgen/mapgen_fractal" as m_frac
import "mapgen/mapgen_v5" as m_v5
import "mapgen/mapgen_v6" as m_v6
import "mapgen/mapgen_v7" as m_v7
import "mapgen/mapgen_valleys" as m_val
import "mapgen/mapgen_carpathian" as m_carp

fn main() -> int:
    print("Testing minecraft-cluster/src/mapgen modules...")

    // 1. Mapgen Parameters & Chunk Math
    params := mg::mapgen_params_new(mg::MAPGEN_V7, 123456, 1)
    assert params.chunksize == 5, "chunksize mismatch"
    b_pos := vec::v3s16_new(12, 0, 7)
    c_min := mg::mapgen_get_chunk_min(b_pos)
    c_max := mg::mapgen_get_chunk_max(b_pos)
    assert c_min.x == 10 and c_min.z == 5, "chunk min mismatch"
    assert c_max.x == 14 and c_max.z == 9, "chunk max mismatch"

    // 2. Biome Manager
    bmgr := bmg::biome_manager_new()
    b_grass := bmg::biome_spec_new(1, "grassland", "default:dirt_with_grass", "default:dirt", 50.0, 50.0)
    b_desert := bmg::biome_spec_new(2, "desert", "default:desert_sand", "default:desert_sand", 85.0, 15.0)
    bmg::biome_manager_add(bmgr, b_grass)
    bmg::biome_manager_add(bmgr, b_desert)
    match_b := bmg::biome_manager_find_biome(bmgr, 80.0, 20.0, 10)
    assert match_b.name == "desert", "desert biome match failed"
    match_b2 := bmg::biome_manager_find_biome(bmgr, 45.0, 55.0, 10)
    assert match_b2.name == "grassland", "grassland biome match failed"

    // 3. Ore Generation
    iron_ore := ore::ore_spec_new(1, "default:stone_with_iron", "default:stone", ore::ORE_SCATTER, -100, 0)
    assert ore::ore_should_generate(iron_ore, -50, 0) == true, "ore should generate"
    assert ore::ore_should_generate(iron_ore, 100, 0) == false, "ore above y_max should not generate"

    // 4. Decoration Spec
    flora := deco::deco_spec_new(1, "default:rose", "default:dirt_with_grass", 0.05)
    assert deco::deco_should_place(flora, 10, 0.02) == true, "flora should place"
    assert deco::deco_should_place(flora, 10, 0.08) == false, "flora above fill_ratio should not place"

    // 5. Schematic
    sch_box := sch::schematic_new(vec::v3s16_new(3, 3, 3))
    sch::schematic_set_node(sch_box, 1, 1, 1, "default:glass")
    assert sch::schematic_get_node(sch_box, 1, 1, 1) == "default:glass", "schematic get node mismatch"
    assert sch::schematic_get_node(sch_box, 0, 0, 0) == "air", "schematic air mismatch"

    // 6. Treegen
    apple_tree := tg::treegen_make_apple_tree()
    assert apple_tree.size.y == 7, "apple tree height mismatch"
    assert sch::schematic_get_node(apple_tree, 2, 0, 2) == "default:tree", "trunk bottom mismatch"
    assert sch::schematic_get_node(apple_tree, 2, 4, 2) == "default:tree", "trunk top mismatch"
    assert sch::schematic_get_node(apple_tree, 1, 3, 1) == "default:leaves", "leaves mismatch"

    bush := tg::treegen_make_bush()
    assert sch::schematic_get_node(bush, 1, 0, 1) == "default:bush_stem", "bush stem mismatch"

    // 7. Cavegen
    c_route := cg::cave_route_new()
    cg::cave_route_add_point(c_route, vec::v3s16_new(0, -10, 0), 4)
    assert cg::cave_carve_point(c_route, vec::v3s16_new(1, -10, 1)) == true, "cave carve inside failed"
    assert cg::cave_carve_point(c_route, vec::v3s16_new(10, -10, 10)) == false, "cave carve outside failed"

    // 8. Dungeongen
    dung := dg::dungeon_new()
    dg::dungeon_add_room(dung, vec::v3s16_new(0, -20, 0), vec::v3s16_new(8, -16, 8))
    assert dg::dungeon_is_air_pos(dung, vec::v3s16_new(4, -18, 4)) == true, "dungeon room air failed"
    assert dg::dungeon_is_air_pos(dung, vec::v3s16_new(15, -18, 15)) == false, "dungeon outside failed"

    // 9. Singlenode
    single_mg := m_single::mapgen_singlenode_new(params, "default:air")
    assert m_single::mapgen_singlenode_generate_node(single_mg, vec::v3s16_new(0, 0, 0)) == "default:air", "singlenode mismatch"

    // 10. Flat
    flat_mg := m_flat::mapgen_flat_new(params, 4)
    assert m_flat::mapgen_flat_get_ground_height(flat_mg, 10, 20) == 4, "flat height mismatch"
    assert m_flat::mapgen_flat_sample_node(flat_mg, vec::v3s16_new(10, 4, 20)) == "default:dirt_with_grass", "flat top node mismatch"
    assert m_flat::mapgen_flat_sample_node(flat_mg, vec::v3s16_new(10, 2, 20)) == "default:dirt", "flat filler node mismatch"
    assert m_flat::mapgen_flat_sample_node(flat_mg, vec::v3s16_new(10, -10, 20)) == "default:stone", "flat stone node mismatch"

    // 11. Fractal
    frac_mg := m_frac::mapgen_fractal_new(params)
    assert m_frac::mapgen_fractal_sample(frac_mg, vec::v3s16_new(0, 0, 0)) == true, "fractal origin should be solid"
    assert m_frac::mapgen_fractal_sample(frac_mg, vec::v3s16_new(200, 200, 200)) == false, "fractal far outside should be air"

    // 12. Mapgen V5
    v5_mg := m_v5::mapgen_v5_new(params)
    assert m_v5::mapgen_v5_get_density(v5_mg, vec::v3s16_new(0, -50, 0)) > 0.0, "v5 deep density should be positive"

    // 13. Mapgen V6
    v6_mg := m_v6::mapgen_v6_new(params)
    assert m_v6::mapgen_v6_get_ground_height(v6_mg, 0, 0) >= 8, "v6 ground height mismatch"

    // 14. Mapgen V7
    v7_mg := m_v7::mapgen_v7_new(params)
    assert m_v7::mapgen_v7_get_ground_height(v7_mg, 0, 0) >= 10, "v7 ground height mismatch"

    // 15. Valleys
    val_mg := m_val::mapgen_valleys_new(params)
    assert m_val::mapgen_valleys_get_surface(val_mg, 0, 0) >= -4, "valleys surface mismatch"

    // 16. Carpathian
    carp_mg := m_carp::mapgen_carpathian_new(params)
    assert m_carp::mapgen_carpathian_get_height(carp_mg, 0, 0) >= 8, "carpathian height mismatch"

    print("All 16 src/mapgen modules verified 100% green!")
    return 0
