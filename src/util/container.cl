// Luanti / Minetest Specialized Data Structures in Pure Cluster Language (.cl)
// UniqueQueue, LRU Cache, and Fast Ring Buffers

struct UniqueQueueString:
    items: vector[string]
    seen: map[string, bool]

fn unique_queue_new() -> UniqueQueueString:
    q: vector[string] := []
    s: map[string, bool] := {}
    return UniqueQueueString(items: q, seen: s)

fn unique_queue_push(q: mut UniqueQueueString, val: string) -> bool:
    if val in q.seen:
        if q.seen[val] == true:
            return false
    q.seen[val] = true
    q.items.push(val)
    return true

fn unique_queue_pop(q: mut UniqueQueueString) -> string:
    if q.items.len() == 0:
        return ""
    front_val := q.items[0]
    q.seen[front_val] = false
    // Shift left
    new_items: vector[string] := []
    i := 1
    while i < q.items.len():
        new_items.push(q.items[i])
        i = i + 1
    q.items = new_items
    return front_val

fn unique_queue_size(q: UniqueQueueString) -> int:
    return q.items.len()

struct LRUCacheItem:
    key: string
    val: string

struct LRUCache:
    capacity: int
    items: vector[LRUCacheItem]

fn lru_cache_new(cap: int) -> LRUCache:
    empty_items: vector[LRUCacheItem] := []
    return LRUCache(capacity: cap, items: empty_items)

fn lru_cache_get(cache: mut LRUCache, key: string) -> string:
    idx := -1
    i := 0
    while i < cache.items.len():
        if cache.items[i].key == key:
            idx = i
            break
        i = i + 1
    if idx == -1:
        return ""
    found := cache.items[idx]
    // Move to front (MRU)
    new_items: vector[LRUCacheItem] := [found]
    j := 0
    while j < cache.items.len():
        if j != idx:
            new_items.push(cache.items[j])
        j = j + 1
    cache.items = new_items
    return found.val

fn lru_cache_put(cache: mut LRUCache, key: string, val: string):
    // Check if key already exists
    idx := -1
    i := 0
    while i < cache.items.len():
        if cache.items[i].key == key:
            idx = i
            break
        i = i + 1
    if idx != -1:
        cache.items[idx].val = val
        // Promoted to front
        lru_cache_get(cache, key)
        return

    // New item insertion at front
    new_item := LRUCacheItem(key: key, val: val)
    new_items: vector[LRUCacheItem] := [new_item]
    limit := cache.capacity - 1
    count := 0
    j := 0
    while j < cache.items.len() and count < limit:
        new_items.push(cache.items[j])
        count = count + 1
        j = j + 1
    cache.items = new_items
