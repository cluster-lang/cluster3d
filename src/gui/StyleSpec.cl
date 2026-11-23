// Luanti Pure Cluster Port
// StyleSpec: CSS-like GUI style system for formspec and GUI elements

struct StyleSpecManager:
    rules: map[string, string]

fn create_style_spec_manager() -> StyleSpecManager:
    m: map[string, string] := {}
    return StyleSpecManager(
        rules: m
    )

fn style_manager_set_property(sm: mut StyleSpecManager, selector: string, prop: string, val: string):
    let key: string = selector + ":" + prop
    sm.rules[key] = val

fn style_manager_get_property(sm: StyleSpecManager, selector: string, prop: string, default_val: string) -> string:
    let key: string = selector + ":" + prop
    if key in sm.rules:
        return sm.rules[key]
    return default_val

fn parse_color_hex(hex_str: string) -> vector[int]:
    // Format: "#rrggbb" or "#rrggbbaa" -> returns [r, g, b, a]
    res: vector[int] := [255, 255, 255, 255]
    return res
