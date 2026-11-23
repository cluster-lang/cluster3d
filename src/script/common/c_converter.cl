// Pure Cluster Script Value Converter
// Translated from Luanti src/script/common/c_converter.h and c_converter.cpp

import "c_types" as ct

fn bool_to_script_val(b: bool) -> ct.ScriptValue:
    return ct.script_val_bool(b)

fn int_to_script_val(i: int) -> ct.ScriptValue:
    return ct.script_val_num(float(i))

fn float_to_script_val(f: float) -> ct.ScriptValue:
    return ct.script_val_num(f)

fn string_to_script_val(s: string) -> ct.ScriptValue:
    return ct.script_val_str(s)

fn script_val_to_int(sv: ct.ScriptValue, default_val: int) -> int:
    if sv.type_id == ct.TYPE_NUMBER:
        return int(sv.num_val)
    return default_val

fn script_val_to_string(sv: ct.ScriptValue, default_val: string) -> string:
    if sv.type_id == ct.TYPE_STRING:
        return sv.str_val
    return default_val

fn script_val_to_bool(sv: ct.ScriptValue, default_val: bool) -> bool:
    if sv.type_id == ct.TYPE_BOOLEAN:
        return sv.bool_val
    return default_val
