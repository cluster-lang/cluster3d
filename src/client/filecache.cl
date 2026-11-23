// Pure Cluster File Cache
// Translated from Luanti src/client/filecache.h

struct FileCache:
    cache_dir: string = ""
    entries: map[string, string]

fn file_cache_new(dir_path: string) -> FileCache:
    let fc: FileCache = FileCache()
    fc.cache_dir = dir_path
    return fc

fn file_cache_update(&fc: FileCache, name: string, payload: string) -> bool:
    fc.entries[name] = payload
    return true

fn file_cache_exists(fc: FileCache, name: string) -> bool:
    return fc.entries.contains(name)

fn file_cache_load(fc: FileCache, name: string) -> string:
    if fc.entries.contains(name):
        return fc.entries[name]
    return ""

fn file_cache_remove(&fc: FileCache, name: string) -> bool:
    if fc.entries.contains(name):
        fc.entries.erase(name)
        return true
    return false

fn file_cache_clear(&fc: FileCache) -> void:
    fc.entries.clear()

fn file_cache_count(fc: FileCache) -> int:
    return fc.entries.size()
