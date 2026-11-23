// Pure Cluster Client Media Downloader & Cache Manager
// Translated from Luanti src/client/clientmedia.h

import "filecache" as fc

struct MediaEntry:
    name: string = ""
    sha1_hash: string = ""
    received: bool = false
    payload: string = ""

struct ClientMediaDownloader:
    cache: fc.FileCache = fc.FileCache()
    files_to_fetch: map[string, MediaEntry]
    remote_servers: vector[string]
    total_files: int = 0
    received_files: int = 0
    started: bool = false

fn media_downloader_new(cache_dir: string) -> ClientMediaDownloader:
    let cmd: ClientMediaDownloader = ClientMediaDownloader()
    cmd.cache = fc.file_cache_new(cache_dir)
    return cmd

fn media_downloader_add_file(&cmd: ClientMediaDownloader, name: string, sha1: string) -> void:
    let entry: MediaEntry = MediaEntry()
    entry.name = name
    entry.sha1_hash = sha1
    entry.received = false
    cmd.files_to_fetch[name] = entry
    cmd.total_files = cmd.total_files + 1

fn media_downloader_on_media_received(&cmd: ClientMediaDownloader, name: string, payload: string) -> bool:
    if not cmd.files_to_fetch.contains(name):
        return false
    let entry: MediaEntry = cmd.files_to_fetch[name]
    entry.received = true
    entry.payload = payload
    cmd.files_to_fetch[name] = entry
    fc.file_cache_update(cmd.cache, entry.sha1_hash, payload)
    cmd.received_files = cmd.received_files + 1
    return true

fn media_downloader_is_done(cmd: ClientMediaDownloader) -> bool:
    return cmd.received_files >= cmd.total_files

fn media_downloader_progress(cmd: ClientMediaDownloader) -> float:
    if cmd.total_files == 0:
        return 1.0
    return float(cmd.received_files) / float(cmd.total_files)
