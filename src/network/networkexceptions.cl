// Luanti / Minetest Network Protocol Exceptions in Pure Cluster Language (.cl)

const NET_ERR_NONE                    := 0
const NET_ERR_SERIALIZATION           := 1
const NET_ERR_PEER_NOT_FOUND          := 2
const NET_ERR_WRONG_PROTOCOL_VERSION  := 3
const NET_ERR_CONNECTION_TIMEOUT      := 4
const NET_ERR_ALREADY_CONNECTED       := 5

struct NetworkException:
    error_code: int
    message: string

fn network_exception_new(code: int, msg: string) -> NetworkException:
    return NetworkException(error_code: code, message: msg)

fn network_exception_to_string(ex: NetworkException) -> string:
    return "NetworkException[" + str(ex.error_code) + "]: " + ex.message
