// Luanti / Minetest Database Interfaces & Spatial Integer Encoders in Pure Cluster Language (.cl)

import "math/vector3" as vec

fn get_block_as_integer(pos: vec::V3s16) -> int:
    // Encode 3D block coordinate into a unique 64-bit integer
    return ((pos.z & 16777215) << 24) | ((pos.y & 4095) << 12) | (pos.x & 4095)

fn get_integer_as_block(i: int) -> vec::V3s16:
    // Decode 64-bit integer back into 3D block coordinate
    x := i & 4095
    y := (i >> 12) & 4095
    z := (i >> 24) & 16777215
    if x >= 2048:
        x = x - 4096
    if y >= 2048:
        y = y - 4096
    if z >= 8388608:
        z = z - 16777216
    return vec::v3s16_new(x, y, z)

struct DBAuthEntry:
    id: int
    name: string
    password: string
    privileges: vector[string]
    last_login: int

fn db_auth_new(name: string, password: string) -> DBAuthEntry:
    privs: vector[string] := ["interact", "shout"]
    return DBAuthEntry(
        id: 0,
        name: name,
        password: password,
        privileges: privs,
        last_login: 0
    )
