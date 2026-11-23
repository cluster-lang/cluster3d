// Luanti / Minetest Fair Ticket-Based Ordered Mutex in Pure Cluster Language (.cl)

struct OrderedMutex:
    next_ticket: int
    counter: int

fn ordered_mutex_new() -> OrderedMutex:
    return OrderedMutex(next_ticket: 0, counter: 0)

fn ordered_mutex_lock(m: mut OrderedMutex) -> int:
    ticket := m.next_ticket
    m.next_ticket = m.next_ticket + 1
    while m.counter != ticket:
        pass
    return ticket

fn ordered_mutex_try_lock(m: mut OrderedMutex) -> bool:
    if m.counter != m.next_ticket:
        return false
    m.next_ticket = m.next_ticket + 1
    return true

fn ordered_mutex_unlock(m: mut OrderedMutex):
    m.counter = m.counter + 1

fn ordered_mutex_is_locked(m: OrderedMutex) -> bool:
    return m.counter != m.next_ticket
