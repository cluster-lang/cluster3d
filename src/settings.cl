// Pure Cluster Engine Settings Container
// Translated from Luanti src/settings.h and settings.cpp

struct Settings:
    keys: vector[string]
    values: vector[string]

fn settings_new() -> Settings:
    let s: Settings = Settings()
    return s

fn settings_set_value(&s: Settings, key: string, val: string) -> void:
    let n: int = len(s.keys)
    let mut i: int = 0
    while i < n:
        if s.keys[i] == key:
            s.values[i] = val
            return
        i = i + 1
    s.keys.push(key)
    s.values.push(val)

fn settings_get_value(&s: Settings, key: string) -> string:
    let n: int = len(s.keys)
    let mut i: int = 0
    while i < n:
        if s.keys[i] == key:
            return s.values[i]
        i = i + 1
    return ""

fn settings_get_bool(&s: Settings, key: string, default_val: bool) -> bool:
    let v: string = settings_get_value(s, key)
    if v == "true" or v == "1" or v == "yes":
        return true
    if v == "false" or v == "0" or v == "no":
        return false
    return default_val

fn settings_get_int(&s: Settings, key: string, default_val: int) -> int:
    let v: string = settings_get_value(s, key)
    if len(v) > 0:
        return int(float(v))
    return default_val

fn settings_has_key(&s: Settings, key: string) -> bool:
    let n: int = len(s.keys)
    let mut i: int = 0
    while i < n:
        if s.keys[i] == key:
            return true
        i = i + 1
    return false
