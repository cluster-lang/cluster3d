// Pure Cluster Script Helper Functions
// Translated from Luanti src/script/common/helper.h and helper.cpp

import "c_types" as ct

fn get_string_field(tbl: ct.ScriptValue, key: string, default_val: string) -> string:
    let val: string = ct.script_table_get(tbl, key)
    if len(val) > 0:
        return val
    return default_val

fn get_int_field(tbl: ct.ScriptValue, key: string, default_val: int) -> int:
    let val: string = ct.script_table_get(tbl, key)
    if len(val) > 0:
        return int(float(val))
    return default_val

fn get_bool_field(tbl: ct.ScriptValue, key: string, default_val: bool) -> bool:
    let val: string = ct.script_table_get(tbl, key)
    if val == "true":
        return true
    elif val == "false":
        return false
    return default_val
