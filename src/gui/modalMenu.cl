// Luanti Pure Cluster Port
// modalMenu: Base modal menu lifecycle and pointer event tracking

struct PointerAction:
    x: int
    y: int
    time_ms: int

fn pointer_is_related(a: PointerAction, b: PointerAction, max_dist_sq: int, max_time_ms: int) -> bool:
    let dx: int = a.x - b.x
    let dy: int = a.y - b.y
    let dist_sq: int = dx * dx + dy * dy
    if dist_sq > max_dist_sq:
        return false
    let dt: int = a.time_ms - b.time_ms
    if dt < 0:
        dt = -dt
    return dt <= max_time_ms

struct ModalMenu:
    id: int
    is_visible: bool
    pauses_game: bool
    can_take_focus: bool
    last_click: PointerAction

fn create_modal_menu(id: int, pauses_game: bool) -> ModalMenu:
    return ModalMenu(
        id: id,
        is_visible: true,
        pauses_game: pauses_game,
        can_take_focus: true,
        last_click: PointerAction(x: 0, y: 0, time_ms: 0)
    )

fn modal_menu_quit(menu: mut ModalMenu):
    menu.is_visible = false
