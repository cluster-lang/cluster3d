// Luanti Pure Cluster Port
// guiEditBoxWithScrollbar: Multi-line editable text box with scrollbar

struct EditBoxWithScrollBar:
    x: int
    y: int
    w: int
    h: int
    text: string
    lines: vector[string]
    cursor_pos: int
    selection_start: int
    selection_end: int
    writable: bool
    has_scrollbar: bool
    scroll_pos: int
    max_visible_lines: int
    line_height: int
    border: bool

fn create_editbox(x: int, y: int, w: int, h: int, text: string, writable: bool, has_scrollbar: bool, line_height: int) -> EditBoxWithScrollBar:
    let max_lines: int = 1
    if line_height > 0:
        max_lines = h / line_height
    lines_arr: vector[string] := []
    return EditBoxWithScrollBar(
        x: x,
        y: y,
        w: w,
        h: h,
        text: text,
        lines: lines_arr,
        cursor_pos: len(text),
        selection_start: -1,
        selection_end: -1,
        writable: writable,
        has_scrollbar: has_scrollbar,
        scroll_pos: 0,
        max_visible_lines: max_lines,
        line_height: line_height,
        border: true
    )

fn editbox_break_text(eb: mut EditBoxWithScrollBar):
    eb.lines.clear()
    let current_line: string = ""
    let i: int = 0
    let n: int = len(eb.text)
    while i < n:
        let c: string = eb.text[i:i+1]
        if c == "\n":
            eb.lines.append(current_line)
            current_line = ""
        else:
            current_line = current_line + c
        i = i + 1
    eb.lines.append(current_line)

fn editbox_set_text(eb: mut EditBoxWithScrollBar, text: string):
    eb.text = text
    eb.cursor_pos = len(text)
    editbox_break_text(eb)

fn editbox_insert_char(eb: mut EditBoxWithScrollBar, ch: string):
    if eb.writable == false:
        return
    let left: string = eb.text[0:eb.cursor_pos]
    let right: string = eb.text[eb.cursor_pos:len(eb.text)]
    eb.text = left + ch + right
    eb.cursor_pos = eb.cursor_pos + len(ch)
    editbox_break_text(eb)

fn editbox_delete_backwards(eb: mut EditBoxWithScrollBar):
    if eb.writable == false or eb.cursor_pos <= 0:
        return
    let left: string = eb.text[0:eb.cursor_pos - 1]
    let right: string = eb.text[eb.cursor_pos:len(eb.text)]
    eb.text = left + right
    eb.cursor_pos = eb.cursor_pos - 1
    editbox_break_text(eb)

fn editbox_scroll(eb: mut EditBoxWithScrollBar, delta: int):
    let max_scroll: int = len(eb.lines) - eb.max_visible_lines
    if max_scroll < 0:
        max_scroll = 0
    eb.scroll_pos = eb.scroll_pos + delta
    if eb.scroll_pos < 0:
        eb.scroll_pos = 0
    if eb.scroll_pos > max_scroll:
        eb.scroll_pos = max_scroll
