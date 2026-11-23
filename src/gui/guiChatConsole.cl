// Luanti Pure Cluster Port
// guiChatConsole: In-game animated chat console with history, prompt and scrolling

struct ChatConsole:
    is_open: bool
    height: float
    desired_height: float
    screen_h: int
    open_speed: float
    prompt: string
    cursor_pos: int
    cursor_blink: bool
    history: vector[string]
    history_index: int
    buffer: vector[string]
    scroll_pos: int
    close_on_enter: bool

fn create_chat_console(screen_h: int) -> ChatConsole:
    h: vector[string] := []
    b: vector[string] := []
    return ChatConsole(
        is_open: false,
        height: 0.0,
        desired_height: 0.0,
        screen_h: screen_h,
        open_speed: 5.0,
        prompt: "",
        cursor_pos: 0,
        cursor_blink: true,
        history: h,
        history_index: -1,
        buffer: b,
        scroll_pos: 0,
        close_on_enter: false
    )

fn chat_console_open(cc: mut ChatConsole, scale: float):
    cc.is_open = true
    cc.desired_height = float(cc.screen_h) * scale

fn chat_console_close(cc: mut ChatConsole):
    cc.is_open = false
    cc.desired_height = 0.0

fn chat_console_update(cc: mut ChatConsole, dt: float):
    let diff: float = cc.desired_height - cc.height
    let step: float = float(cc.screen_h) * cc.open_speed * dt
    if diff > step:
        cc.height = cc.height + step
    elif diff < -step:
        cc.height = cc.height - step
    else:
        cc.height = cc.desired_height

fn chat_console_add_message(cc: mut ChatConsole, msg: string):
    cc.buffer.append(msg)

fn chat_console_input_char(cc: mut ChatConsole, ch: string):
    let left: string = cc.prompt[0:cc.cursor_pos]
    let right: string = cc.prompt[cc.cursor_pos:len(cc.prompt)]
    cc.prompt = left + ch + right
    cc.cursor_pos = cc.cursor_pos + len(ch)

fn chat_console_backspace(cc: mut ChatConsole):
    if cc.cursor_pos > 0:
        let left: string = cc.prompt[0:cc.cursor_pos - 1]
        let right: string = cc.prompt[cc.cursor_pos:len(cc.prompt)]
        cc.prompt = left + right
        cc.cursor_pos = cc.cursor_pos - 1

fn chat_console_enter(cc: mut ChatConsole) -> string:
    let line: string = cc.prompt
    if len(line) > 0:
        cc.history.append(line)
        cc.history_index = -1
    cc.prompt = ""
    cc.cursor_pos = 0
    if cc.close_on_enter:
        chat_console_close(cc)
    return line

fn chat_console_history_prev(cc: mut ChatConsole):
    if len(cc.history) == 0:
        return
    if cc.history_index == -1:
        cc.history_index = len(cc.history) - 1
    elif cc.history_index > 0:
        cc.history_index = cc.history_index - 1
    let hist_line: string = cc.history[cc.history_index]
    cc.prompt = hist_line
    cc.cursor_pos = len(hist_line)

fn chat_console_history_next(cc: mut ChatConsole):
    if cc.history_index == -1:
        return
    if cc.history_index + 1 < len(cc.history):
        cc.history_index = cc.history_index + 1
        let hist_line: string = cc.history[cc.history_index]
        cc.prompt = hist_line
        cc.cursor_pos = len(hist_line)
    else:
        cc.history_index = -1
        cc.prompt = ""
        cc.cursor_pos = 0
