// Luanti / Minetest Background Image in Pure Cluster Language (.cl)

struct GUIBackgroundImage:
    texture_name: string
    is_fullscreen: bool
    tile: bool
    middle_coord: string

fn gui_background_image_new(tex: string, fullscreen: bool) -> GUIBackgroundImage:
    return GUIBackgroundImage(
        texture_name: tex,
        is_fullscreen: fullscreen,
        tile: false,
        middle_coord: ""
    )
