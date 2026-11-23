// Luanti Pure Cluster Port
// guiVolumeChange: Audio and music volume settings dialog

struct GUIVolumeChange:
    x: int
    y: int
    w: int
    h: int
    sound_volume: float
    music_volume: float
    muted: bool
    is_active: bool

fn create_volume_dialog(x: int, y: int, w: int, h: int, sound_vol: float, music_vol: float) -> GUIVolumeChange:
    return GUIVolumeChange(
        x: x,
        y: y,
        w: w,
        h: h,
        sound_volume: sound_vol,
        music_volume: music_vol,
        muted: false,
        is_active: true
    )

fn volume_dialog_set_sound(dlg: mut GUIVolumeChange, vol: float):
    if vol < 0.0:
        dlg.sound_volume = 0.0
    elif vol > 1.0:
        dlg.sound_volume = 1.0
    else:
        dlg.sound_volume = vol

fn volume_dialog_set_music(dlg: mut GUIVolumeChange, vol: float):
    if vol < 0.0:
        dlg.music_volume = 0.0
    elif vol > 1.0:
        dlg.music_volume = 1.0
    else:
        dlg.music_volume = vol

fn volume_dialog_toggle_mute(dlg: mut GUIVolumeChange):
    dlg.muted = not dlg.muted
