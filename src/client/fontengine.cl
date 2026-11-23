// Pure Cluster Font Engine
// Translated from Luanti src/client/fontengine.h and fontengine.cpp

const FONT_MODE_STANDARD: int = 0
const FONT_MODE_MONO: int = 1
const FONT_MODE_FALLBACK: int = 2

struct FontSpec:
    size: int = 14
    mode: int = 0
    bold: bool = false
    italic: bool = false

struct FontEngine:
    default_font: FontSpec = FontSpec()
    char_width: int = 8
    line_height: int = 16

fn font_engine_new(size: int) -> FontEngine:
    let fe: FontEngine = FontEngine()
    fe.default_font.size = size
    fe.char_width = (size * 6) / 10
    fe.line_height = (size * 12) / 10
    return fe

fn font_engine_get_text_width(fe: FontEngine, text: string) -> int:
    return len(text) * fe.char_width

fn font_engine_get_line_height(fe: FontEngine) -> int:
    return fe.line_height
