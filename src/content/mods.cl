// Luanti / Minetest Mod Specification & Dependencies in Pure Cluster Language (.cl)

struct ModSpec:
    name: string
    author: string
    path: string
    desc: string
    release_ver: int
    depends: vector[string]
    optdepends: vector[string]
    unsatisfied_depends: vector[string]
    is_modpack: bool
    modpack_depth: int
    virtual_path: string

fn mod_spec_new(name: string, path: string) -> ModSpec:
    deps: vector[string] := []
    optdeps: vector[string] := []
    unsat: vector[string] := []
    return ModSpec(
        name: name,
        author: "",
        path: path,
        desc: "",
        release_ver: 0,
        depends: deps,
        optdepends: optdeps,
        unsatisfied_depends: unsat,
        is_modpack: false,
        modpack_depth: 0,
        virtual_path: name
    )

fn mod_add_dependency(mod: mut ModSpec, dep_name: string):
    mod.depends.push(dep_name)

fn mod_add_optdependency(mod: mut ModSpec, dep_name: string):
    mod.optdepends.push(dep_name)

fn mod_has_dependency(mod: ModSpec, dep_name: string) -> bool:
    i := 0
    while i < mod.depends.len():
        if mod.depends[i] == dep_name:
            return true
        i = i + 1
    return false
