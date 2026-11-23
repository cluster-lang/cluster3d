// Pure Cluster Engine Version Information
// Translated from Luanti src/version.h and version.cpp

const VERSION_MAJOR: int = 5
const VERSION_MINOR: int = 10
const VERSION_PATCH: int = 0
const VERSION_EXTRA: string = "-dev"
const VERSION_STRING: string = "5.10.0-dev-cluster"
const VERSION_HASH: string = "cluster-pure-native-2026"

fn get_version_major() -> int:
    return VERSION_MAJOR

fn get_version_minor() -> int:
    return VERSION_MINOR

fn get_version_patch() -> int:
    return VERSION_PATCH

fn get_version_string() -> string:
    return VERSION_STRING

fn get_version_hash() -> string:
    return VERSION_HASH
