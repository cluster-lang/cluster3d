// minecraft-cluster: First-Person 3D Camera & View Frustum
// Ported from Luanti/Minetest (client/camera.cpp) to 100% Pure Cluster Language

model Camera:
    pos_x: float
    pos_y: float
    pos_z: float
    pitch: float // Radians (-PI/2 to +PI/2)
    yaw: float   // Radians (0 to 2*PI)
    fov: float

fn deg_to_rad(deg: float) -> float:
    return deg * 3.1415926535 / 180.0

fn camera_new(x: float, y: float, z: float) -> Camera:
    return Camera(x, y, z, 0.0, 0.0, 70.0)

fn camera_set_angles(&c: Camera, pitch_deg: float, yaw_deg: float):
    p := pitch_deg
    if p > 89.0:
        p = 89.0
    if p < -89.0:
        p = -89.0
    c.pitch = deg_to_rad(p)
    c.yaw = deg_to_rad(yaw_deg)

fn camera_forward(c: Camera) -> vector[float]:
    // Standard spherical coordinates:
    // forward_x = cos(pitch) * sin(yaw)
    // forward_y = sin(pitch)
    // forward_z = cos(pitch) * cos(yaw)
    cp := cos(c.pitch)
    sp := sin(c.pitch)
    cy := cos(c.yaw)
    sy := sin(c.yaw)
    f: vector[float] := [cp * sy, sp, cp * cy]
    return f

fn camera_right(c: Camera) -> vector[float]:
    // Right is perpendicular in horizontal plane: (cos(yaw), 0, -sin(yaw))
    cy := cos(c.yaw)
    sy := sin(c.yaw)
    r: vector[float] := [cy, 0.0, -sy]
    return r

fn camera_up(c: Camera) -> vector[float]:
    // Cross product of right x forward:
    f := camera_forward(c)
    r := camera_right(c)
    ux := r[1] * f[2] - r[2] * f[1]
    uy := r[2] * f[0] - r[0] * f[2]
    uz := r[0] * f[1] - r[1] * f[0]
    u: vector[float] := [ux, uy, uz]
    return u

fn camera_ray_dir(c: Camera, screen_u: float, screen_v: float) -> vector[float]:
    // screen_u: -1.0 (left) to +1.0 (right)
    // screen_v: -1.0 (bottom) to +1.0 (top)
    f := camera_forward(c)
    r := camera_right(c)
    u := camera_up(c)

    aspect := 1.6
    fov_scale := tan(deg_to_rad(c.fov * 0.5))

    dx := f[0] + r[0] * screen_u * aspect * fov_scale + u[0] * screen_v * fov_scale
    dy := f[1] + r[1] * screen_u * aspect * fov_scale + u[1] * screen_v * fov_scale
    dz := f[2] + r[2] * screen_u * aspect * fov_scale + u[2] * screen_v * fov_scale

    len := sqrt(dx * dx + dy * dy + dz * dz)
    if len > 0.0:
        dx = dx / len
        dy = dy / len
        dz = dz / len

    dir: vector[float] := [dx, dy, dz]
    return dir
