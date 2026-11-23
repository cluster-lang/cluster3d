// minecraft-cluster: Real-Time 3D ANSI Terminal Viewport Renderer
// Ported from Luanti/Minetest (client/renderingengine.cpp) to 100% Pure Cluster Language

import "../world/world_map" as wm
import "../physics/raycast" as ray
import "../voxel/mapnode" as node
import "camera" as cam

fn get_node_ansi_color(c: int, normal_y: int, dist: float) -> string:
    // Normal directional lighting factor:
    shade := 1.0
    if normal_y == 1:
        shade = 1.15
    elif normal_y == -1:
        shade = 0.55
    else:
        shade = 0.85

    // Distance fog factor
    fog := 1.0 - (dist / 32.0)
    if fog < 0.2:
        fog = 0.2

    mult := shade * fog

    r := 100
    g := 100
    b := 100

    if c == 1: // Stone
        r = int(130.0 * mult)
        g = int(130.0 * mult)
        b = int(130.0 * mult)
    elif c == 2: // Grass
        if normal_y == 1:
            r = int(50.0 * mult)
            g = int(180.0 * mult)
            b = int(40.0 * mult)
        else:
            r = int(110.0 * mult)
            g = int(80.0 * mult)
            b = int(45.0 * mult)
    elif c == 3: // Dirt
        r = int(115.0 * mult)
        g = int(75.0 * mult)
        b = int(40.0 * mult)
    elif c == 4: // Water
        r = int(35.0 * mult)
        g = int(85.0 * mult)
        b = int(220.0 * mult)
    elif c == 5: // Wood
        r = int(140.0 * mult)
        g = int(95.0 * mult)
        b = int(50.0 * mult)
    elif c == 6: // Leaves
        r = int(35.0 * mult)
        g = int(130.0 * mult)
        b = int(35.0 * mult)
    elif c == 7: // Sand
        r = int(210.0 * mult)
        g = int(195.0 * mult)
        b = int(115.0 * mult)
    elif c == 8: // Bedrock
        r = int(45.0 * mult)
        g = int(45.0 * mult)
        b = int(45.0 * mult)
    elif c == 9: // Torch
        r = 255
        g = 220
        b = 50
    elif c == 13: // Coal Ore
        r = int(60.0 * mult)
        g = int(60.0 * mult)
        b = int(60.0 * mult)
    elif c == 14: // Iron Ore
        r = int(180.0 * mult)
        g = int(140.0 * mult)
        b = int(110.0 * mult)
    elif c == 16: // Diamond Ore
        r = int(70.0 * mult)
        g = int(210.0 * mult)
        b = int(220.0 * mult)
    elif c == 17: // Wood Planks
        r = int(175.0 * mult)
        g = int(135.0 * mult)
        b = int(80.0 * mult)
    elif c == 18: // Cobblestone
        r = int(110.0 * mult)
        g = int(110.0 * mult)
        b = int(110.0 * mult)

    if r > 255:
        r = 255
    if g > 255:
        g = 255
    if b > 255:
        b = 255
    if r < 0:
        r = 0
    if g < 0:
        g = 0
    if b < 0:
        b = 0

    return "\033[48;2;" + str(r) + ";" + str(g) + ";" + str(b) + "m"

fn render_viewport_frame(w: wm::World, c: cam::Camera, time_of_day: int,
                          cols: int, rows: int) -> string:
    frame := "\033[H" // Move to top left of screen

    center_r := rows / 2
    center_c := cols / 2

    // Determine sky background color based on time of day
    // time_of_day: 0 to 24000 (6000=sunrise, 12000=noon, 18000=sunset, 24000=midnight)
    is_night := time_of_day < 5000 or time_of_day > 19000
    sky_r := 15 if is_night else 90
    sky_g := 20 if is_night else 150
    sky_b := 45 if is_night else 235
    sky_ansi := "\033[48;2;" + str(sky_r) + ";" + str(sky_g) + ";" + str(sky_b) + "m"

    r_idx := 0
    while r_idx < rows:
        // Normalized v: +1.0 at top row, -1.0 at bottom row
        v := 1.0 - (r_idx * 2.0 / (rows * 1.0))
        line := ""

        c_idx := 0
        while c_idx < cols:
            // Normalized u: -1.0 at left, +1.0 at right
            u := (c_idx * 2.0 / (cols * 1.0)) - 1.0

            ray_dir := cam::camera_ray_dir(c, u, v)
            hit := ray::raycast_voxel(w, c.pos_x, c.pos_y, c.pos_z, ray_dir[0], ray_dir[1], ray_dir[2], 28.0)

            pixel_char := "  "
            if r_idx == center_r and c_idx == center_c:
                pixel_char = "+ "

            if hit.hit:
                node_c := wm::world_get_node(w, hit.hit_x, hit.hit_y, hit.hit_z)
                color_code := get_node_ansi_color(node_c, hit.normal_y, hit.distance)
                line = line + color_code + pixel_char + "\033[0m"
            else:
                // Horizon sky shading
                abs_v := v if v >= 0.0 else -v
                horizon_factor := 1.0 - (abs_v * 0.4)
                cur_sky_r := int(sky_r * horizon_factor)
                cur_sky_g := int(sky_g * horizon_factor)
                cur_sky_b := int(sky_b * horizon_factor)
                cur_sky_ansi := "\033[48;2;" + str(cur_sky_r) + ";" + str(cur_sky_g) + ";" + str(cur_sky_b) + "m"
                line = line + cur_sky_ansi + pixel_char + "\033[0m"

            c_idx = c_idx + 1

        frame = frame + line + "\n"
        r_idx = r_idx + 1

    return frame
