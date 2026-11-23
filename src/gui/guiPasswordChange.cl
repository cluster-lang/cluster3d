// Luanti Pure Cluster Port
// guiPasswordChange: Change player password dialog

struct GUIPasswordChange:
    x: int
    y: int
    w: int
    h: int
    old_pw: string
    new_pw: string
    confirm_pw: string
    error_message: string
    is_active: bool

fn create_password_dialog(x: int, y: int, w: int, h: int) -> GUIPasswordChange:
    return GUIPasswordChange(
        x: x,
        y: y,
        w: w,
        h: h,
        old_pw: "",
        new_pw: "",
        confirm_pw: "",
        error_message: "",
        is_active: true
    )

fn password_dialog_validate(dlg: mut GUIPasswordChange) -> bool:
    if len(dlg.new_pw) == 0:
        dlg.error_message = "New password cannot be empty"
        return false
    if dlg.new_pw != dlg.confirm_pw:
        dlg.error_message = "Passwords do not match"
        return false
    dlg.error_message = ""
    return true
