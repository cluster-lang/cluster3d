// minecraft-cluster: Binary Network Packet Framing & Serialization
// Ported from Luanti/Minetest (network/networkpacket.cpp) to 100% Pure Cluster Language

model NetworkPacket:
    command_id: int
    sender_id: int
    payload: string

fn packet_new(cmd: int, sender: int, payload: string) -> NetworkPacket:
    return NetworkPacket(cmd, sender, payload)

fn packet_serialize(p: NetworkPacket) -> string:
    // Packet wire format: CMD|SENDER|PAYLOAD_LEN|PAYLOAD
    p_len := str(p.payload.len())
    return str(p.command_id) + "|" + str(p.sender_id) + "|" + p_len + "|" + p.payload

fn packet_deserialize(raw: string) -> NetworkPacket:
    if raw == "":
        return NetworkPacket(0, 0, "")

    parts := raw.split("|")
    if parts.len() < 4:
        return NetworkPacket(0, 0, "")

    cmd := int(parts[0])
    sender := int(parts[1])
    payload_len := int(parts[2])

    // Reconstruct payload (in case payload contained pipe characters)
    payload := ""
    p_idx := 3
    while p_idx < parts.len():
        if p_idx > 3:
            payload = payload + "|"
        payload = payload + parts[p_idx]
        p_idx = p_idx + 1

    return NetworkPacket(cmd, sender, payload)
