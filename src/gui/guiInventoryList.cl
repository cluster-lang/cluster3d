// Luanti Pure Cluster Port
// guiInventoryList: 2D inventory item slot grid element

struct InventoryItemSpec:
    loc: string
    listname: string
    index: int
    slot_w: int
    slot_h: int

struct GUIInventoryList:
    x: int
    y: int
    w: int
    h: int
    loc: string
    listname: string
    geom_cols: int
    geom_rows: int
    start_item_i: int
    slot_w: int
    slot_h: int
    spacing_x: int
    spacing_y: int
    slot_border: bool
    slot_border_color: string
    slot_bg_normal: string
    slot_bg_hover: string
    hovered_index: int

fn create_inventory_list(x: int, y: int, w: int, h: int, loc: string, listname: string, cols: int, rows: int, start_i: int, slot_w: int, slot_h: int, sp_x: int, sp_y: int) -> GUIInventoryList:
    return GUIInventoryList(
        x: x,
        y: y,
        w: w,
        h: h,
        loc: loc,
        listname: listname,
        geom_cols: cols,
        geom_rows: rows,
        start_item_i: start_i,
        slot_w: slot_w,
        slot_h: slot_h,
        spacing_x: sp_x,
        spacing_y: sp_y,
        slot_border: true,
        slot_border_color: "#444444",
        slot_bg_normal: "#808080",
        slot_bg_hover: "#c0c0c0",
        hovered_index: -1
    )

fn inventory_list_get_slot_pos(il: GUIInventoryList, slot_i: int) -> vector[int]:
    let col: int = slot_i % il.geom_cols
    let row: int = slot_i / il.geom_cols
    let sx: int = il.x + col * (il.slot_w + il.spacing_x)
    let sy: int = il.y + row * (il.slot_h + il.spacing_y)
    res: vector[int] := [sx, sy]
    return res

fn inventory_list_get_slot_at_point(il: GUIInventoryList, px: int, py: int) -> int:
    let rel_x: int = px - il.x
    let rel_y: int = py - il.y
    if rel_x < 0 or rel_y < 0:
        return -1
    let step_x: int = il.slot_w + il.spacing_x
    let step_y: int = il.slot_h + il.spacing_y
    if step_x <= 0 or step_y <= 0:
        return -1
    let col: int = rel_x / step_x
    let row: int = rel_y / step_y
    if col >= il.geom_cols or row >= il.geom_rows:
        return -1
    // Check if within slot bounds (not spacing padding)
    let in_slot_x: int = rel_x % step_x
    let in_slot_y: int = rel_y % step_y
    if in_slot_x >= il.slot_w or in_slot_y >= il.slot_h:
        return -1
    let idx: int = row * il.geom_cols + col
    return il.start_item_i + idx
