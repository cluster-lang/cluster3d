// Pure Cluster Engine Configuration
// Cluster3D: Modern 3D Voxel Game Development Toolkit & Engine

const PROJECT_NAME: string = "Cluster3D"
const PROJECT_NAME_C: string = "cluster3d"
const STATIC_SHAREDIR: string = "/usr/share/cluster3d"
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
