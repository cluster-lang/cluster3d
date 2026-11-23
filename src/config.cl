// Pure Cluster Engine Configuration
// Translated from Luanti src/config.h

const PROJECT_NAME: string = "Minecraft-Cluster"
const PROJECT_NAME_C: string = "minecraft-cluster"
const STATIC_SHAREDIR: string = "/usr/share/minetest"
const BUILD_TYPE: string = "Release"
const USE_CURSES: bool = false
const USE_SOUND: bool = true
const USE_CURL: bool = true
const USE_LUAJIT: bool = true
const ENABLE_PROMETHEUS: bool = false

fn get_project_name() -> string:
    return PROJECT_NAME

fn is_sound_enabled() -> bool:
    return USE_SOUND

fn is_curl_enabled() -> bool:
    return USE_CURL
