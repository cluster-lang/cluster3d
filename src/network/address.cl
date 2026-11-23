// Luanti / Minetest Network Address Representation in Pure Cluster Language (.cl)

const ADDR_FAMILY_UNSPEC := 0
const ADDR_FAMILY_IPV4   := 1
const ADDR_FAMILY_IPV6   := 2

struct Address:
    family: int
    ipv4_str: string
    ipv6_str: string
    port: int

fn address_new_ipv4(ip: string, port: int) -> Address:
    return Address(
        family: ADDR_FAMILY_IPV4,
        ipv4_str: ip,
        ipv6_str: "",
        port: port
    )

fn address_new_ipv6(ip: string, port: int) -> Address:
    return Address(
        family: ADDR_FAMILY_IPV6,
        ipv4_str: "",
        ipv6_str: ip,
        port: port
    )

fn address_new_any(port: int) -> Address:
    return address_new_ipv4("0.0.0.0", port)

fn address_is_localhost(addr: Address) -> bool:
    if addr.family == ADDR_FAMILY_IPV4:
        return addr.ipv4_str == "127.0.0.1" or addr.ipv4_str == "localhost"
    elif addr.family == ADDR_FAMILY_IPV6:
        return addr.ipv6_str == "::1"
    return false

fn address_is_any(addr: Address) -> bool:
    if addr.family == ADDR_FAMILY_IPV4:
        return addr.ipv4_str == "0.0.0.0"
    elif addr.family == ADDR_FAMILY_IPV6:
        return addr.ipv6_str == "::"
    return false

fn address_serialize(addr: Address) -> string:
    if addr.family == ADDR_FAMILY_IPV4:
        return addr.ipv4_str + ":" + str(addr.port)
    elif addr.family == ADDR_FAMILY_IPV6:
        return "[" + addr.ipv6_str + "]:" + str(addr.port)
    return "0.0.0.0:0"
