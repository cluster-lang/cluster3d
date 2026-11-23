// Luanti Pure Cluster Port
// guiOpenURL: Confirmation dialog before navigating to external URLs

struct GUIOpenURL:
    x: int
    y: int
    w: int
    h: int
    url: string
    confirmed: bool
    is_open: bool

fn create_open_url_dialog(x: int, y: int, w: int, h: int, url: string) -> GUIOpenURL:
    return GUIOpenURL(
        x: x,
        y: y,
        w: w,
        h: h,
        url: url,
        confirmed: false,
        is_open: true
    )

fn open_url_confirm(dlg: mut GUIOpenURL):
    dlg.confirmed = true
    dlg.is_open = false

fn open_url_cancel(dlg: mut GUIOpenURL):
    dlg.confirmed = false
    dlg.is_open = false
