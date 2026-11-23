// Luanti Pure Cluster Port
// guiScrollContainer: Scrollable container clipping view

struct ScrollContainer:
    x: int
    y: int
    w: int
    h: int
    orientation: string
    scrollfactor: float
    content_padding: int
    scroll_pos: int
    offset_x: int
    offset_y: int
    total_content_size: int

fn create_scroll_container(x: int, y: int, w: int, h: int, orientation: string, scrollfactor: float) -> ScrollContainer:
    return ScrollContainer(
        x: x,
        y: y,
        w: w,
        h: h,
        orientation: orientation,
        scrollfactor: scrollfactor,
        content_padding: 0,
        scroll_pos: 0,
        offset_x: 0,
        offset_y: 0,
        total_content_size: 0
    )

fn scroll_container_set_pos(sc: mut ScrollContainer, pos: int):
    sc.scroll_pos = pos
    let offset_px: int = int(float(pos) * sc.scrollfactor)
    if sc.orientation == "vertical":
        sc.offset_y = -offset_px
        sc.offset_x = 0
    else:
        sc.offset_x = -offset_px
        sc.offset_y = 0

fn scroll_container_update_bounds(sc: mut ScrollContainer, content_size: int) -> int:
    sc.total_content_size = content_size + sc.content_padding
    let visible_px: int = sc.h
    if sc.orientation == "horizontal":
        visible_px = sc.w
    let hidden_px: int = sc.total_content_size - visible_px
    if hidden_px < 0:
        return 0
    if sc.scrollfactor == 0.0:
        return 0
    return int(float(hidden_px) / sc.scrollfactor)

fn scroll_container_is_child_visible(sc: ScrollContainer, child_x: int, child_y: int, child_w: int, child_h: int) -> bool:
    let cx: int = child_x + sc.offset_x
    let cy: int = child_y + sc.offset_y
    if cx + child_w < sc.x or cx > sc.x + sc.w:
        return false
    if cy + child_h < sc.y or cy > sc.y + sc.h:
        return false
    return true
