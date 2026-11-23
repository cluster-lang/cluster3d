// Luanti Pure Cluster Port
// guiHyperText: Rich formatted hypertext element and tag parser

struct HyperTag:
    tag_type: string
    text: string
    color: string
    param: string
    halign: string

struct HyperText:
    raw_text: string
    tags: vector[HyperTag]
    x: int
    y: int
    w: int
    h: int
    scroll_pos: int
    total_height: int

fn create_hypertext(x: int, y: int, w: int, h: int, raw_text: string) -> HyperText:
    t: vector[HyperTag] := []
    return HyperText(
        raw_text: raw_text,
        tags: t,
        x: x,
        y: y,
        w: w,
        h: h,
        scroll_pos: 0,
        total_height: 0
    )

fn parse_hypertext(ht: mut HyperText):
    ht.tags.clear()
    let i: int = 0
    let n: int = len(ht.raw_text)
    let cur_color: string = "#ffffff"
    let cur_align: string = "left"
    let current_text: string = ""

    while i < n:
        let c: string = ht.raw_text[i:i+1]
        if c == "<":
            if len(current_text) > 0:
                let tag: HyperTag = HyperTag(
                    tag_type: "text",
                    text: current_text,
                    color: cur_color,
                    param: "",
                    halign: cur_align
                )
                ht.tags.append(tag)
                current_text = ""
            
            // Look for closing >
            let close_pos: int = -1
            let j: int = i + 1
            while j < n:
                if ht.raw_text[j:j+1] == ">":
                    close_pos = j
                    break
                j = j + 1
            
            if close_pos != -1:
                let tag_str: string = ht.raw_text[i+1:close_pos]
                if len(tag_str) >= 6 and tag_str[0:6] == "color=":
                    cur_color = tag_str[6:len(tag_str)]
                elif len(tag_str) >= 7 and tag_str[0:7] == "action=":
                    let action_val: string = tag_str[7:len(tag_str)]
                    let act_tag: HyperTag = HyperTag(
                        tag_type: "action",
                        text: "",
                        color: cur_color,
                        param: action_val,
                        halign: cur_align
                    )
                    ht.tags.append(act_tag)
                elif len(tag_str) >= 4 and tag_str[0:4] == "img=":
                    let img_name: string = tag_str[4:len(tag_str)]
                    let img_tag: HyperTag = HyperTag(
                        tag_type: "img",
                        text: "",
                        color: cur_color,
                        param: img_name,
                        halign: cur_align
                    )
                    ht.tags.append(img_tag)
                elif len(tag_str) >= 5 and tag_str[0:5] == "item=":
                    let item_name: string = tag_str[5:len(tag_str)]
                    let itm_tag: HyperTag = HyperTag(
                        tag_type: "item",
                        text: "",
                        color: cur_color,
                        param: item_name,
                        halign: cur_align
                    )
                    ht.tags.append(itm_tag)
                elif tag_str == "center":
                    cur_align = "center"
                elif tag_str == "right":
                    cur_align = "right"
                elif tag_str == "left":
                    cur_align = "left"
                i = close_pos + 1
            else:
                current_text = current_text + c
                i = i + 1
        else:
            current_text = current_text + c
            i = i + 1

    if len(current_text) > 0:
        let last_tag: HyperTag = HyperTag(
            tag_type: "text",
            text: current_text,
            color: cur_color,
            param: "",
            halign: cur_align
        )
        ht.tags.append(last_tag)
