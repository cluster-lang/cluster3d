// Luanti Pure Cluster Port
// drawItemStack: Item stack rendering, count formatting and wear bar calculation

const IT_ROT_SELECTED: int = 0
const IT_ROT_HOVERED: int = 1
const IT_ROT_DRAGGED: int = 2
const IT_ROT_OTHER: int = 3
const IT_ROT_NONE: int = 4

struct ItemStackDrawInfo:
    name: string
    count: int
    wear: int
    rotation_kind: int

fn create_item_stack_draw(name: string, count: int, wear: int, rot: int) -> ItemStackDrawInfo:
    return ItemStackDrawInfo(
        name: name,
        count: count,
        wear: wear,
        rotation_kind: rot
    )

fn format_stack_count(count: int) -> string:
    if count <= 1:
        return ""
    return str(count)

fn calculate_wear_bar_ratio(wear: int) -> float:
    if wear <= 0:
        return 0.0
    if wear >= 65535:
        return 1.0
    return float(wear) / 65535.0

fn calculate_wear_bar_color(ratio: float) -> string:
    // Green (full) -> Yellow (half) -> Red (low)
    if ratio < 0.5:
        return "#00ff00"
    elif ratio < 0.8:
        return "#ffff00"
    else:
        return "#ff0000"
