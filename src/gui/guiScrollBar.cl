// Luanti Pure Cluster Port
// guiScrollBar: GUI scroll bar element

struct ScrollBar:
    min_val: int
    max_val: int
    pos: int
    small_step: int
    large_step: int
    page_size: int
    horizontal: bool
    x: int
    y: int
    w: int
    h: int

fn create_scrollbar(x: int, y: int, w: int, h: int, horizontal: bool) -> ScrollBar:
    return ScrollBar(
        min_val: 0,
        max_val: 100,
        pos: 0,
        small_step: 1,
        large_step: 10,
        page_size: 10,
        horizontal: horizontal,
        x: x,
        y: y,
        w: w,
        h: h
    )

fn scrollbar_set_range(sb: mut ScrollBar, min_v: int, max_v: int):
    sb.min_val = min_v
    if max_v < min_v:
        sb.max_val = min_v
    else:
        sb.max_val = max_v
    if sb.pos < sb.min_val:
        sb.pos = sb.min_val
    if sb.pos > sb.max_val:
        sb.pos = sb.max_val

fn scrollbar_set_pos(sb: mut ScrollBar, pos: int):
    sb.pos = pos
    if sb.pos < sb.min_val:
        sb.pos = sb.min_val
    if sb.pos > sb.max_val:
        sb.pos = sb.max_val

fn scrollbar_scroll_up(sb: mut ScrollBar):
    scrollbar_set_pos(sb, sb.pos - sb.small_step)

fn scrollbar_scroll_down(sb: mut ScrollBar):
    scrollbar_set_pos(sb, sb.pos + sb.small_step)

fn scrollbar_page_up(sb: mut ScrollBar):
    scrollbar_set_pos(sb, sb.pos - sb.large_step)

fn scrollbar_page_down(sb: mut ScrollBar):
    scrollbar_set_pos(sb, sb.pos + sb.large_step)

fn scrollbar_thumb_size(sb: ScrollBar) -> int:
    let span: int = sb.max_val - sb.min_val + sb.page_size
    if span <= 0:
        return 0
    let total_pixels: int = sb.h
    if sb.horizontal:
        total_pixels = sb.w
    let thumb: int = (sb.page_size * total_pixels) / span
    if thumb < 8:
        return 8
    return thumb
