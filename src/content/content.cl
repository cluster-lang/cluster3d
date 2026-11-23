// Luanti / Minetest Content Specification & Types in Pure Cluster Language (.cl)

const CONTENT_UNKNOWN := 0
const CONTENT_MOD     := 1
const CONTENT_MODPACK := 2
const CONTENT_GAME    := 3
const CONTENT_TXP     := 4

struct ContentSpec:
    content_type: int
    name: string
    title: string
    author: string
    desc: string
    path: string
    textdomain: string
    release_ver: int

fn content_spec_new(name: string, content_type: int, path: string) -> ContentSpec:
    return ContentSpec(
        content_type: content_type,
        name: name,
        title: name,
        author: "",
        desc: "",
        path: path,
        textdomain: name,
        release_ver: 0
    )

fn content_detect_type(marker_file: string) -> int:
    if marker_file == "modpack.txt" or marker_file == "modpack.conf":
        return CONTENT_MODPACK
    if marker_file == "init.lua" or marker_file == "mod.conf":
        return CONTENT_MOD
    if marker_file == "game.conf":
        return CONTENT_GAME
    if marker_file == "texture_pack.conf":
        return CONTENT_TXP
    return CONTENT_UNKNOWN
