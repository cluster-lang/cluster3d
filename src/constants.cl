// Pure Cluster Engine Constants
// Translated from Luanti src/constants.h

const MAP_BLOCKSIZE: int = 16
const BS: float = 10.0 // 1 node = 10 units in Irrlicht coordinates
const MAX_MAP_GENERATION_LIMIT: int = 31000
const MIN_MAP_GENERATION_LIMIT: int = -31000
const PLAYER_INVENTORY_SIZE: int = 32
const DEFAULT_SERVER_PORT: int = 30000
const PROTOCOL_VERSION: int = 42
const SER_FMT_VER_HIGHEST_READ: int = 29
const SER_FMT_VER_HIGHEST_WRITE: int = 29

fn get_block_size() -> int:
    return MAP_BLOCKSIZE

fn get_node_scale() -> float:
    return BS

fn is_valid_position(x: int, y: int, z: int) -> bool:
    if x < MIN_MAP_GENERATION_LIMIT or x > MAX_MAP_GENERATION_LIMIT:
        return false
    if y < MIN_MAP_GENERATION_LIMIT or y > MAX_MAP_GENERATION_LIMIT:
        return false
    if z < MIN_MAP_GENERATION_LIMIT or z > MAX_MAP_GENERATION_LIMIT:
        return false
    return true
