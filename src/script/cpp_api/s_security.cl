// Pure Cluster Security and Mod Sandbox Guard
// Translated from Luanti src/script/cpp_api/s_security.h and s_security.cpp

struct ScriptApiSecurity:
    trusted_mods: vector[string]
    secure_mode: bool = true

fn script_api_security_new() -> ScriptApiSecurity:
    let sas: ScriptApiSecurity = ScriptApiSecurity()
    return sas

fn script_api_security_add_trusted(&sas: ScriptApiSecurity, mod_name: string) -> void:
    sas.trusted_mods.push(mod_name)

fn script_api_security_is_trusted(sas: ScriptApiSecurity, mod_name: string) -> bool:
    let i: int = 0
    while i < len(sas.trusted_mods):
        if sas.trusted_mods[i] == mod_name:
            return true
        i = i + 1
    return false
