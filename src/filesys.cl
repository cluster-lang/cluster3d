// Pure Cluster File System Utilities
// Translated from Luanti src/filesys.h and filesys.cpp

struct FileSystemUtils:
    share_path: string = "/usr/share/minetest"
    user_path: string = "/home/user/.minetest"

fn filesys_new(share: string, user: string) -> FileSystemUtils:
    let mut fs: FileSystemUtils = FileSystemUtils()
    fs.share_path = share
    fs.user_path = user
    return fs

fn filesys_path_share(&fs: FileSystemUtils) -> string:
    return fs.share_path

fn filesys_path_user(&fs: FileSystemUtils) -> string:
    return fs.user_path

fn filesys_combine_path(p1: string, p2: string) -> string:
    if len(p1) == 0:
        return p2
    if len(p2) == 0:
        return p1
    let last_char: string = p1[len(p1) - 1:len(p1)]
    if last_char == "/" or last_char == "\\":
        return p1 + p2
    return p1 + "/" + p2

fn filesys_get_extension(path: string) -> string:
    let n: int = len(path)
    let mut i: int = n - 1
    while i >= 0:
        if path[i:i + 1] == ".":
            return path[i + 1:n]
        if path[i:i + 1] == "/" or path[i:i + 1] == "\\":
            return ""
        i = i - 1
    return ""
