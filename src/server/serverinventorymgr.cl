// Luanti / Minetest Server Inventory Manager in Pure Cluster Language (.cl)

struct ServerInventoryMgr:
    inventories: map[string, vector[string]]

fn server_inventory_mgr_new() -> ServerInventoryMgr:
    invs: map[string, vector[string]] := {}
    return ServerInventoryMgr(inventories: invs)

fn server_inv_set(mgr: mut ServerInventoryMgr, location: string, items: vector[string]):
    mgr.inventories[location] = items

fn server_inv_get(mgr: ServerInventoryMgr, location: string) -> vector[string]:
    if location in mgr.inventories:
        return mgr.inventories[location]
    empty_list: vector[string] := []
    return empty_list

fn server_inv_has(mgr: ServerInventoryMgr, location: string) -> bool:
    return location in mgr.inventories
