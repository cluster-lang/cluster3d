// Luanti Pure Cluster Port
// statusTextHelper: Fading action bar and notification text manager

struct StatusTextHelper:
    text: string
    display_time: float
    display_duration: float
    fade_progress: float
    is_visible: bool
    is_main_menu_style: bool

fn create_status_text_helper() -> StatusTextHelper:
    return StatusTextHelper(
        text: "",
        display_time: 0.0,
        display_duration: 1.5,
        fade_progress: 0.0,
        is_visible: false,
        is_main_menu_style: false
    )

fn status_text_show(sth: mut StatusTextHelper, msg: string):
    sth.text = msg
    sth.display_time = 0.0
    sth.fade_progress = 0.0
    sth.is_visible = true

fn status_text_clear(sth: mut StatusTextHelper):
    sth.text = ""
    sth.display_time = 0.0
    sth.fade_progress = 0.0
    sth.is_visible = false

fn status_text_set_game_style(sth: mut StatusTextHelper):
    sth.display_duration = 1.5
    sth.is_main_menu_style = false

fn status_text_set_main_menu_style(sth: mut StatusTextHelper):
    sth.display_duration = 3.0
    sth.is_main_menu_style = true

fn status_text_update(sth: mut StatusTextHelper, dt: float):
    if not sth.is_visible or len(sth.text) == 0:
        return
    sth.display_time = sth.display_time + dt
    if sth.display_time >= sth.display_duration:
        status_text_clear(sth)
    else:
        sth.fade_progress = sth.display_time / sth.display_duration
