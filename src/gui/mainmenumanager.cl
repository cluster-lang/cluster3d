// Luanti Pure Cluster Port
// mainmenumanager: Modal menu stack and focus coordinator

struct MenuManager:
    menu_stack: vector[int]
    inhibited_key: int

fn create_menu_manager() -> MenuManager:
    s: vector[int] := []
    return MenuManager(
        menu_stack: s,
        inhibited_key: 0
    )

fn menu_manager_push(mm: mut MenuManager, menu_id: int):
    // If menu already in stack, don't duplicate
    let i: int = 0
    let n: int = len(mm.menu_stack)
    while i < n:
        if mm.menu_stack[i] == menu_id:
            return
        i = i + 1
    mm.menu_stack.append(menu_id)

fn menu_manager_pop(mm: mut MenuManager, menu_id: int) -> bool:
    new_stack: vector[int] := []
    let found: bool = false
    let i: int = 0
    let n: int = len(mm.menu_stack)
    while i < n:
        if mm.menu_stack[i] != menu_id:
            new_stack.append(mm.menu_stack[i])
        else:
            found = true
        i = i + 1
    mm.menu_stack = new_stack
    return found

fn menu_manager_active_menu(mm: MenuManager) -> int:
    if len(mm.menu_stack) == 0:
        return -1
    return mm.menu_stack[len(mm.menu_stack) - 1]

fn menu_manager_count(mm: MenuManager) -> int:
    return len(mm.menu_stack)
