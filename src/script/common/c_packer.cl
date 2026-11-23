// Pure Cluster Script Serialization Packer
// Translated from Luanti src/script/common/c_packer.h and c_packer.cpp

import "c_types" as ct

struct ScriptPacker:
    buffer: string = ""

fn script_packer_new() -> ScriptPacker:
    let sp: ScriptPacker = ScriptPacker()
    return sp

fn script_packer_pack_string(&sp: ScriptPacker, s: string) -> void:
    sp.buffer = sp.buffer + "S:" + s + ";"

fn script_packer_pack_int(&sp: ScriptPacker, val: int) -> void:
    sp.buffer = sp.buffer + "I:" + str(val) + ";"

fn script_packer_get_data(sp: ScriptPacker) -> string:
    return sp.buffer
