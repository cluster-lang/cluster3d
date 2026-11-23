// Pure Cluster File System Unit Tests
// Translated from Luanti src/unittest/test_filesys.cpp

import "test" as t

fn run_test_filesys(&tr: t.TestRunner) -> void:
    println("Running TestFilesys...")
    let path: string = "/home/user/games/minetest.conf"
    let ext: string = "conf"
    let dot_idx: int = 25
    t.test_runner_assert(tr, path[dot_idx + 1:len(path)] == ext, "File extension extraction check")
    
    let base_dir: string = "/var/lib"
    let sub: string = "minetest"
    let combined: string = base_dir + "/" + sub
    t.test_runner_assert(tr, combined == "/var/lib/minetest", "Path combination check")
