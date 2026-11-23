// Luanti / Minetest Counting Semaphore in Pure Cluster Language (.cl)

struct Semaphore:
    count: int

fn semaphore_new(val: int) -> Semaphore:
    init_val := val if val >= 0 else 0
    return Semaphore(count: init_val)

fn semaphore_post(s: mut Semaphore, num: int):
    if num > 0:
        s.count = s.count + num

fn semaphore_wait(s: mut Semaphore):
    while s.count <= 0:
        pass
    s.count = s.count - 1

fn semaphore_try_wait(s: mut Semaphore) -> bool:
    if s.count > 0:
        s.count = s.count - 1
        return true
    return false

fn semaphore_get_count(s: Semaphore) -> int:
    return s.count
