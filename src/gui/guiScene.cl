// Luanti Pure Cluster Port
// guiScene: 3D embedded scene viewport for player and model previews

struct GUIScene:
    x: int
    y: int
    w: int
    h: int
    camera_yaw: float
    camera_pitch: float
    camera_dist: float
    fov: float
    rot_speed: float
    active: bool

fn create_gui_scene(x: int, y: int, w: int, h: int, dist: float, fov: float) -> GUIScene:
    return GUIScene(
        x: x,
        y: y,
        w: w,
        h: h,
        camera_yaw: 0.0,
        camera_pitch: 0.0,
        camera_dist: dist,
        fov: fov,
        rot_speed: 15.0,
        active: true
    )

fn gui_scene_update(scene: mut GUIScene, dt: float):
    if scene.active:
        scene.camera_yaw = scene.camera_yaw + scene.rot_speed * dt
        if scene.camera_yaw >= 360.0:
            scene.camera_yaw = scene.camera_yaw - 360.0

fn gui_scene_set_camera(scene: mut GUIScene, yaw: float, pitch: float, dist: float):
    scene.camera_yaw = yaw
    scene.camera_pitch = pitch
    scene.camera_dist = dist
