// Luanti / Minetest Mutex Lock Guard in Pure Cluster Language (.cl)

struct Mutex:
    locked: bool

fn mutex_new() -> Mutex:
    return Mutex(locked: false)

fn mutex_lock(m: mut Mutex):
    while m.locked:
        pass
    m.locked = true

fn mutex_try_lock(m: mut Mutex) -> bool:
    if m.locked == false:
        m.locked = true
        return true
    return false

fn mutex_unlock(m: mut Mutex):
    m.locked = false

struct MutexAutoLock:
    is_acquired: bool

fn auto_lock_new(m: mut Mutex) -> MutexAutoLock:
    mutex_lock(m)
    return MutexAutoLock(is_acquired: true)

fn auto_lock_release(lock: mut MutexAutoLock, m: mut Mutex):
    if lock.is_acquired:
        mutex_unlock(m)
        lock.is_acquired = false
