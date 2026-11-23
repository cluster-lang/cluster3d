// Luanti / Minetest Authentication & Password Hashing in Pure Cluster Language (.cl)

import "util/sha1" as sha1
import "util/base64" as b64
import "util/string" as str_util

// Translates raw player credentials into a legacy salted hash
fn translate_password(name: string, password: string) -> string:
    if password.len() == 0:
        return ""
    combined := str_util::lowercase(name) + password
    digest := sha1::sha1_hex(combined)
    return b64::base64_encode(digest)

struct AuthEntry:
    username: string
    password_hash: string
    privileges: vector[string]
    last_login: int

fn auth_entry_new(username: string, password_hash: string) -> AuthEntry:
    empty_privs: vector[string] := ["interact", "shout"]
    return AuthEntry(
        username: username,
        password_hash: password_hash,
        privileges: empty_privs,
        last_login: 0
    )

fn auth_check_password(entry: AuthEntry, input_password: string) -> bool:
    hashed := translate_password(entry.username, input_password)
    return entry.password_hash == hashed
