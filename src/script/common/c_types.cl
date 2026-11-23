// Pure Cluster Script Types
// Translated from Luanti src/script/common/c_types.h

const TYPE_NIL: int = 0
const TYPE_BOOLEAN: int = 1
const TYPE_NUMBER: int = 2
const TYPE_STRING: int = 3
const TYPE_TABLE: int = 4
const TYPE_FUNCTION: int = 5

struct ScriptValue:
    type_id: int = 0
    bool_val: bool = false
    num_val: float = 0.0
    str_val: string = ""
    table_keys: vector[string]
    table_values: vector[string]

fn script_val_nil() -> ScriptValue:
    let sv: ScriptValue = ScriptValue()
    sv.type_id = TYPE_NIL
    return sv

fn script_val_bool(b: bool) -> ScriptValue:
    let sv: ScriptValue = ScriptValue()
    sv.type_id = TYPE_BOOLEAN
    sv.bool_val = b
    return sv

fn script_val_num(n: float) -> ScriptValue:
    let sv: ScriptValue = ScriptValue()
    sv.type_id = TYPE_NUMBER
    sv.num_val = n
    return sv

fn script_val_str(s: string) -> ScriptValue:
    let sv: ScriptValue = ScriptValue()
    sv.type_id = TYPE_STRING
    sv.str_val = s
    return sv

fn script_val_table() -> ScriptValue:
    let sv: ScriptValue = ScriptValue()
    sv.type_id = TYPE_TABLE
    return sv

fn script_table_set(&sv: ScriptValue, key: string, val: string) -> void:
    sv.table_keys.push(key)
    sv.table_values.push(val)

fn script_table_get(sv: ScriptValue, key: string) -> string:
    let i: int = 0
    while i < len(sv.table_keys):
        if sv.table_keys[i] == key:
            return sv.table_values[i]
        i = i + 1
    return ""
