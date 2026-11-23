// Luanti / Minetest Live Runtime Parameter Tuning in Pure Cluster Language (.cl)

const QVT_FLOAT := 1
const QVT_INT   := 2

struct QuicktuneValue:
    name: string
    val_type: int
    cur_float: float
    min_float: float
    max_float: float
    cur_int: int
    min_int: int
    max_int: int
    modified: bool

fn quicktune_new_float(name: string, initial_val: float, min_val: float, max_val: float) -> QuicktuneValue:
    return QuicktuneValue(
        name: name,
        val_type: QVT_FLOAT,
        cur_float: initial_val,
        min_float: min_val,
        max_float: max_val,
        cur_int: 0,
        min_int: 0,
        max_int: 0,
        modified: false
    )

fn quicktune_new_int(name: string, initial_val: int, min_val: int, max_val: int) -> QuicktuneValue:
    return QuicktuneValue(
        name: name,
        val_type: QVT_INT,
        cur_float: 0.0,
        min_float: 0.0,
        max_float: 0.0,
        cur_int: initial_val,
        min_int: min_val,
        max_int: max_val,
        modified: false
    )

fn quicktune_adjust(v: mut QuicktuneValue, delta: float):
    if v.val_type == QVT_FLOAT:
        v.cur_float = v.cur_float + delta
        if v.cur_float < v.min_float:
            v.cur_float = v.min_float
        if v.cur_float > v.max_float:
            v.cur_float = v.max_float
        v.modified = true
    elif v.val_type == QVT_INT:
        delta_i := int(delta)
        if delta_i == 0:
            delta_i = 1 if delta > 0.0 else -1
        v.cur_int = v.cur_int + delta_i
        if v.cur_int < v.min_int:
            v.cur_int = v.min_int
        if v.cur_int > v.max_int:
            v.cur_int = v.max_int
        v.modified = true
