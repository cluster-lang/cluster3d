// Luanti / Minetest Ban Manager in Pure Cluster Language (.cl)

struct BanManager:
    banned_ips: map[string, string]
    banned_names: map[string, string]
    ban_list: vector[string]
    modified: bool

fn ban_manager_new() -> BanManager:
    ips: map[string, string] := {}
    names: map[string, string] := {}
    lst: vector[string] := []
    return BanManager(
        banned_ips: ips,
        banned_names: names,
        ban_list: lst,
        modified: false
    )

fn ban_manager_add(mgr: mut BanManager, ip: string, name: string):
    mgr.banned_ips[ip] = name
    mgr.banned_names[name] = ip
    mgr.ban_list.push(ip)
    mgr.modified = true

fn ban_manager_remove(mgr: mut BanManager, ip_or_name: string):
    if ip_or_name in mgr.banned_ips:
        name := mgr.banned_ips[ip_or_name]
        mgr.banned_ips[ip_or_name] = ""
        mgr.banned_names[name] = ""
        mgr.modified = true
    elif ip_or_name in mgr.banned_names:
        ip := mgr.banned_names[ip_or_name]
        mgr.banned_names[ip_or_name] = ""
        mgr.banned_ips[ip] = ""
        mgr.modified = true

fn ban_manager_is_ip_banned(mgr: BanManager, ip: string) -> bool:
    return ip in mgr.banned_ips and mgr.banned_ips[ip].len() > 0

fn ban_manager_is_name_banned(mgr: BanManager, name: string) -> bool:
    return name in mgr.banned_names and mgr.banned_names[name].len() > 0
