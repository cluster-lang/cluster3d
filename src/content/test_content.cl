// Test Suite for minecraft-cluster/src/content modules in Pure Cluster Language

import "content/content" as cnt
import "content/mods" as mods
import "content/mod_configuration" as mc
import "content/subgames" as sg

fn main() -> int:
    print("Testing minecraft-cluster/src/content modules...")

    // 1. Content Spec & Detection
    spec := cnt::content_spec_new("minetest_game", cnt::CONTENT_GAME, "/games/minetest_game")
    assert spec.name == "minetest_game", "content name mismatch"
    assert spec.content_type == cnt::CONTENT_GAME, "content type mismatch"
    assert cnt::content_detect_type("game.conf") == cnt::CONTENT_GAME, "detect game failed"
    assert cnt::content_detect_type("mod.conf") == cnt::CONTENT_MOD, "detect mod failed"
    assert cnt::content_detect_type("modpack.txt") == cnt::CONTENT_MODPACK, "detect modpack failed"
    assert cnt::content_detect_type("texture_pack.conf") == cnt::CONTENT_TXP, "detect txp failed"

    // 2. Mod Spec
    m_default := mods::mod_spec_new("default", "/games/minetest_game/mods/default")
    assert m_default.name == "default", "mod name mismatch"
    assert mods::mod_has_dependency(m_default, "stairs") == false, "should not have stairs dep"

    m_doors := mods::mod_spec_new("doors", "/games/minetest_game/mods/doors")
    mods::mod_add_dependency(m_doors, "default")
    assert mods::mod_has_dependency(m_doors, "default") == true, "doors should depend on default"

    m_home := mods::mod_spec_new("homedecor", "/mods/homedecor")
    mods::mod_add_dependency(m_home, "doors")

    // 3. Mod Configuration & Dependency Resolution
    cfg := mc::mod_config_new()
    // Add in reverse order: homedecor -> doors -> default
    mc::mod_config_add_mod(cfg, m_home)
    mc::mod_config_add_mod(cfg, m_doors)
    mc::mod_config_add_mod(cfg, m_default)

    resolved := mc::mod_config_resolve(cfg)
    assert resolved == true, "mod resolution should succeed"
    assert mc::mod_config_is_consistent(cfg) == true, "mod config should be consistent"
    assert mc::mod_config_get_sorted_count(cfg) == 3, "sorted mods count mismatch"

    // Order must be: default (0 deps) -> doors (depends on default) -> homedecor (depends on doors)
    assert cfg.sorted_mods[0].name == "default", "first mod must be default"
    assert cfg.sorted_mods[1].name == "doors", "second mod must be doors"
    assert cfg.sorted_mods[2].name == "homedecor", "third mod must be homedecor"

    // Test unsatisfied dependency
    m_broken := mods::mod_spec_new("broken_mod", "/mods/broken")
    mods::mod_add_dependency(m_broken, "non_existent_library")
    cfg2 := mc::mod_config_new()
    mc::mod_config_add_mod(cfg2, m_broken)
    resolved2 := mc::mod_config_resolve(cfg2)
    assert resolved2 == false, "mod resolution should fail for missing dependency"
    assert mc::mod_config_is_consistent(cfg2) == false, "config should be inconsistent"
    assert cfg2.unsatisfied_mods.len() == 1, "should have 1 unsatisfied mod"
    assert cfg2.unsatisfied_mods[0].name == "broken_mod", "unsatisfied mod name mismatch"

    // 4. Subgames & World Spec
    game := sg::subgame_spec_new("devtest", "Development Test", "/games/devtest")
    assert sg::subgame_is_valid(game) == true, "subgame should be valid"
    assert game.id == "devtest", "game id mismatch"
    sg::subgame_add_alias(game, "minimal")
    assert sg::subgame_matches_id(game, "devtest") == true, "match devtest failed"
    assert sg::subgame_matches_id(game, "minimal") == true, "match alias failed"
    assert sg::subgame_matches_id(game, "other") == false, "match other should be false"

    w := sg::world_spec_new("/worlds/world1", "My World", "devtest")
    assert sg::world_spec_is_valid(w) == true, "world should be valid"
    assert w.name == "My World", "world name mismatch"
    assert w.gameid == "devtest", "world gameid mismatch"

    print("All 4 src/content modules verified 100% green!")
    return 0
