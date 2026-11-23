// Pure Cluster Texture Path Discovery
// Translated from Luanti src/client/texturepaths.h and texturepaths.cpp

struct TexturePaths:
    search_paths: vector[string]

fn texture_paths_new() -> TexturePaths:
    let tp: TexturePaths = TexturePaths()
    tp.search_paths.push("textures")
    tp.search_paths.push("games/default/textures")
    return tp

fn texture_paths_add_path(&tp: TexturePaths, path: string) -> void:
    tp.search_paths.push(path)
