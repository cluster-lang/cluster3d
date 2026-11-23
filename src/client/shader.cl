// Pure Cluster Shader Manager
// Translated from Luanti src/client/shader.h and shader.cpp

struct ShaderProgram:
    name: string = ""
    vertex_source: string = ""
    fragment_source: string = ""
    defines: map[string, string]

struct ShaderSource:
    shaders: map[string, ShaderProgram]

fn shader_source_new() -> ShaderSource:
    let ss: ShaderSource = ShaderSource()
    return ss

fn shader_source_get_shader(&ss: ShaderSource, name: string) -> ShaderProgram:
    if ss.shaders.contains(name):
        return ss.shaders[name]
    let mut p: ShaderProgram = ShaderProgram()
    p.name = name
    ss.shaders[name] = p
    return p

fn shader_program_set_define(&sp: ShaderProgram, key: string, val: string) -> void:
    sp.defines[key] = val
