// Luanti / Minetest Animated Texture Widget in Pure Cluster Language (.cl)

struct GUIAnimatedImage:
    texture_name: string
    frame_count: int
    current_frame: int
    frame_duration_ms: int
    elapsed_ms: int

fn gui_animated_image_new(tex: string, count: int, duration_ms: int) -> GUIAnimatedImage:
    return GUIAnimatedImage(
        texture_name: tex,
        frame_count: count,
        current_frame: 0,
        frame_duration_ms: duration_ms,
        elapsed_ms: 0
    )

fn gui_animated_image_step(img: mut GUIAnimatedImage, dtime_ms: int):
    if img.frame_count <= 1 or img.frame_duration_ms <= 0:
        return
    img.elapsed_ms = img.elapsed_ms + dtime_ms
    while img.elapsed_ms >= img.frame_duration_ms:
        img.elapsed_ms = img.elapsed_ms - img.frame_duration_ms
        img.current_frame = (img.current_frame + 1) % img.frame_count
