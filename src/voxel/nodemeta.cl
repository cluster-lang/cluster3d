// minecraft-cluster: Node Metadata & Container Storage
// Ported from Luanti/Minetest (nodemetadata.h / content_nodemeta.cpp) to 100% Pure Cluster Language

model NodeMetadata:
    pos_x: int
    pos_y: int
    pos_z: int
    meta_type: string // "chest", "furnace", "sign"
    text: string
    burn_time: int
    fuel_total: int
    slot_names: vector[string]
    slot_counts: vector[int]

fn nodemeta_new_chest(gx: int, gy: int, gz: int) -> NodeMetadata:
    names: vector[string] := []
    counts: vector[int] := []
    i := 0
    while i < 32:
        names.push("")
        counts.push(0)
        i = i + 1
    return NodeMetadata(gx, gy, gz, "chest", "", 0, 0, names, counts)

fn nodemeta_new_furnace(gx: int, gy: int, gz: int) -> NodeMetadata:
    // Slot 0: Source/Input, Slot 1: Fuel, Slot 2: Output
    names: vector[string] := ["", "", ""]
    counts: vector[int] := [0, 0, 0]
    return NodeMetadata(gx, gy, gz, "furnace", "", 0, 0, names, counts)

fn nodemeta_new_sign(gx: int, gy: int, gz: int, text: string) -> NodeMetadata:
    names: vector[string] := []
    counts: vector[int] := []
    return NodeMetadata(gx, gy, gz, "sign", text, 0, 0, names, counts)

fn nodemeta_chest_add_item(&m: NodeMetadata, item_name: string, count: int) -> int:
    // Returns remaining count that couldn't fit
    remaining := count
    i := 0
    // First pass: stack onto matching existing items (max stack 64)
    while i < m.slot_names.len() and remaining > 0:
        if m.slot_names[i] == item_name:
            cur := m.slot_counts[i]
            avail := 64 - cur
            if avail > 0:
                take := avail if remaining > avail else remaining
                m.slot_counts[i] = cur + take
                remaining = remaining - take
        i = i + 1

    // Second pass: place in first empty slot
    i = 0
    while i < m.slot_names.len() and remaining > 0:
        if m.slot_names[i] == "":
            take := 64 if remaining > 64 else remaining
            m.slot_names[i] = item_name
            m.slot_counts[i] = take
            remaining = remaining - take
        i = i + 1

    return remaining

fn nodemeta_furnace_smelt_result(input_item: string) -> string:
    if input_item == "cobblestone":
        return "stone"
    elif input_item == "iron_ore":
        return "iron_ingot"
    elif input_item == "gold_ore":
        return "gold_ingot"
    elif input_item == "wood":
        return "coal"
    elif input_item == "sand":
        return "glass"
    return ""

fn nodemeta_furnace_step(&m: NodeMetadata, ticks: int):
    if m.meta_type != "furnace":
        return

    // Fuel burning
    if m.burn_time > 0:
        m.burn_time = m.burn_time - ticks
        if m.burn_time < 0:
            m.burn_time = 0

    // If out of fuel, check if fuel slot has coal/wood
    if m.burn_time == 0 and m.slot_counts[1] > 0:
        fuel := m.slot_names[1]
        fuel_val := 0
        if fuel == "coal":
            fuel_val = 160
        elif fuel == "wood" or fuel == "wood_planks":
            fuel_val = 60

        if fuel_val > 0:
            m.slot_counts[1] = m.slot_counts[1] - 1
            if m.slot_counts[1] == 0:
                m.slot_names[1] = ""
            m.burn_time = fuel_val
            m.fuel_total = fuel_val

    // If burning and input slot has smeltable item
    if m.burn_time > 0 and m.slot_counts[0] > 0:
        out_prod := nodemeta_furnace_smelt_result(m.slot_names[0])
        if out_prod != "":
            can_fit := false
            if m.slot_names[2] == "":
                can_fit = true
            elif m.slot_names[2] == out_prod and m.slot_counts[2] < 64:
                can_fit = true

            if can_fit:
                m.slot_counts[0] = m.slot_counts[0] - 1
                if m.slot_counts[0] == 0:
                    m.slot_names[0] = ""
                m.slot_names[2] = out_prod
                m.slot_counts[2] = m.slot_counts[2] + 1
