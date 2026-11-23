// Luanti / Minetest Enum String Bidirectional Mapping in Pure Cluster Language (.cl)

struct EnumEntry:
    num: int
    name: string

struct EnumSpec:
    entries: vector[EnumEntry]

fn enum_spec_new() -> EnumSpec:
    empty_entries: vector[EnumEntry] := []
    return EnumSpec(entries: empty_entries)

fn enum_spec_add(spec: mut EnumSpec, num: int, name: string):
    entry := EnumEntry(num: num, name: name)
    spec.entries.push(entry)

fn string_to_enum(spec: EnumSpec, str_val: string) -> int:
    i := 0
    while i < spec.entries.len():
        if spec.entries[i].name == str_val:
            return spec.entries[i].num
        i = i + 1
    return -1

fn enum_to_string(spec: EnumSpec, num_val: int) -> string:
    i := 0
    while i < spec.entries.len():
        if spec.entries[i].num == num_val:
            return spec.entries[i].name
        i = i + 1
    return ""
