// Luanti / Minetest Server List Reporter in Pure Cluster Language (.cl)

struct ServerListEntry:
    name: string
    description: string
    address: string
    port: int
    clients: int
    max_clients: int
    version: string
    game_id: string

fn server_list_entry_new(name: string, desc: string, addr: string, port: int) -> ServerListEntry:
    return ServerListEntry(
        name: name,
        description: desc,
        address: addr,
        port: port,
        clients: 0,
        max_clients: 32,
        version: "5.10.0",
        game_id: "minetest_game"
    )

fn server_list_serialize_json(e: ServerListEntry) -> string:
    return "{\"name\":\"" + e.name + "\",\"address\":\"" + e.address + "\",\"port\":" + str(e.port) + ",\"clients\":" + str(e.clients) + ",\"max_clients\":" + str(e.max_clients) + ",\"gameid\":\"" + e.game_id + "\"}"
