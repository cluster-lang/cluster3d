// Luanti / Minetest Subgames & World Specifications in Pure Cluster Language (.cl)

struct SubgameSpec:
    id: string
    title: string
    author: string
    release_ver: int
    path: string
    gamemods_path: string
    aliases: vector[string]

fn subgame_spec_new(id: string, title: string, path: string) -> SubgameSpec:
    als: vector[string] := []
    return SubgameSpec(
        id: id,
        title: title,
        author: "",
        release_ver: 0,
        path: path,
        gamemods_path: path + "/mods",
        aliases: als
    )

fn subgame_is_valid(sg: SubgameSpec) -> bool:
    return sg.id.len() > 0 and sg.path.len() > 0

fn subgame_add_alias(sg: mut SubgameSpec, alias_name: string):
    sg.aliases.push(alias_name)

fn subgame_matches_id(sg: SubgameSpec, query_id: string) -> bool:
    if sg.id == query_id:
        return true
    i := 0
    while i < sg.aliases.len():
        if sg.aliases[i] == query_id:
            return true
        i = i + 1
    return false

struct WorldSpec:
    path: string
    name: string
    gameid: string

fn world_spec_new(path: string, name: string, gameid: string) -> WorldSpec:
    return WorldSpec(path: path, name: name, gameid: gameid)

fn world_spec_is_valid(w: WorldSpec) -> bool:
    return w.path.len() > 0 and w.name.len() > 0 and w.gameid.len() > 0
