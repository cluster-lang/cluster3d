// Pure Cluster Image Filters & Color Operations
// Translated from Luanti src/client/imagefilters.h and imagefilters.cpp

struct PixelRGBA:
    r: int = 255
    g: int = 255
    b: int = 255
    a: int = 255

fn blend_pixels(bg: PixelRGBA, fg: PixelRGBA) -> PixelRGBA:
    let out: PixelRGBA = PixelRGBA()
    let alpha_fg: float = float(fg.a) / 255.0
    let inv_alpha: float = 1.0 - alpha_fg
    out.r = int(float(fg.r) * alpha_fg + float(bg.r) * inv_alpha)
    out.g = int(float(fg.g) * alpha_fg + float(bg.g) * inv_alpha)
    out.b = int(float(fg.b) * alpha_fg + float(bg.b) * inv_alpha)
    out.a = int(float(fg.a) + float(bg.a) * inv_alpha)
    return out

fn colorize_pixel(p: PixelRGBA, cr: int, cg: int, cb: int) -> PixelRGBA:
    let out: PixelRGBA = PixelRGBA()
    out.r = (p.r * cr) / 255
    out.g = (p.g * cg) / 255
    out.b = (p.b * cb) / 255
    out.a = p.a
    return out
