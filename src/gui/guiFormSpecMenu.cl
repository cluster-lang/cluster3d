// Luanti Pure Cluster Port
// guiFormSpecMenu: FormSpec parsing, dynamic UI construction, and input dispatch

const FORMSPEC_QUIT_NONE: int = 0
const FORMSPEC_QUIT_ACCEPT: int = 1
const FORMSPEC_QUIT_CANCEL: int = 2

struct FormElement:
    kind: string
    name: string
    label: string
    value: string
    x: float
    y: float
    w: float
    h: float
    is_exit: bool
    options: vector[string]

struct FormSpec:
    form_name: string
    width: float
    height: float
    elements: vector[FormElement]
    field_values: map[string, string]
    submitted: bool
    quit_mode: int

fn create_empty_formspec(form_name: string) -> FormSpec:
    elems: vector[FormElement] := []
    flds: map[string, string] := {}
    return FormSpec(
        form_name: form_name,
        width: 8.0,
        height: 6.0,
        elements: elems,
        field_values: flds,
        submitted: false,
        quit_mode: FORMSPEC_QUIT_NONE
    )

fn parse_formspec_args(args_str: string) -> vector[string]:
    parts: vector[string] := []
    let cur: string = ""
    let i: int = 0
    let n: int = len(args_str)
    while i < n:
        let c: string = args_str[i:i+1]
        if c == ";":
            parts.append(cur)
            cur = ""
        else:
            cur = cur + c
        i = i + 1
    parts.append(cur)
    return parts

fn parse_formspec(form_name: string, spec_str: string) -> FormSpec:
    let fs: FormSpec = create_empty_formspec(form_name)
    let i: int = 0
    let n: int = len(spec_str)
    
    while i < n:
        // Skip whitespace
        let is_ws: bool = true
        while i < n and is_ws:
            let ws_c: string = spec_str[i:i+1]
            if ws_c == " " or ws_c == "\n" or ws_c == "\r":
                i = i + 1
            else:
                is_ws = false
        if i >= n:
            break
            
        // Read tag name until '['
        let tag_name: string = ""
        while i < n and spec_str[i:i+1] != "[":
            tag_name = tag_name + spec_str[i:i+1]
            i = i + 1
        if i >= n:
            break
        i = i + 1 // skip '['
        
        // Read inside '[' ... ']'
        let body: string = ""
        while i < n and spec_str[i:i+1] != "]":
            body = body + spec_str[i:i+1]
            i = i + 1
        if i < n and spec_str[i:i+1] == "]":
            i = i + 1 // skip ']'
            
        let args: vector[string] = parse_formspec_args(body)
        
        if tag_name == "size" and len(args) >= 1:
            // size[w,h]
            wh: vector[string] := []
            let j: int = 0
            let cur_dim: string = ""
            let size_arg: string = args[0]
            while j < len(size_arg):
                let ch: string = size_arg[j:j+1]
                if ch == ",":
                    wh.append(cur_dim)
                    cur_dim = ""
                else:
                    cur_dim = cur_dim + ch
                j = j + 1
            wh.append(cur_dim)
            if len(wh) >= 2:
                fs.width = float(wh[0])
                fs.height = float(wh[1])
        elif tag_name == "button" and len(args) >= 4 or tag_name == "button_exit" and len(args) >= 4:
            opt: vector[string] := []
            let elem: FormElement = FormElement(
                kind: "button",
                name: args[2],
                label: args[3],
                value: "",
                x: 0.0,
                y: 0.0,
                w: 1.0,
                h: 0.8,
                is_exit: tag_name == "button_exit",
                options: opt
            )
            fs.elements.append(elem)
        elif tag_name == "field" and len(args) >= 4:
            let default_val: string = ""
            if len(args) >= 5:
                default_val = args[4]
            opt2: vector[string] := []
            let fld: FormElement = FormElement(
                kind: "field",
                name: args[2],
                label: args[3],
                value: default_val,
                x: 0.0,
                y: 0.0,
                w: 2.0,
                h: 0.8,
                is_exit: false,
                options: opt2
            )
            fs.elements.append(fld)
            fs.field_values[args[2]] = default_val
        elif tag_name == "label" and len(args) >= 2:
            opt3: vector[string] := []
            let lbl: FormElement = FormElement(
                kind: "label",
                name: "",
                label: args[1],
                value: "",
                x: 0.0,
                y: 0.0,
                w: 1.0,
                h: 0.5,
                is_exit: false,
                options: opt3
            )
            fs.elements.append(lbl)
        elif tag_name == "checkbox" and len(args) >= 3:
            let selected: string = "false"
            if len(args) >= 4:
                selected = args[3]
            opt4: vector[string] := []
            let cb: FormElement = FormElement(
                kind: "checkbox",
                name: args[1],
                label: args[2],
                value: selected,
                x: 0.0,
                y: 0.0,
                w: 1.0,
                h: 0.5,
                is_exit: false,
                options: opt4
            )
            fs.elements.append(cb)
            fs.field_values[args[1]] = selected

    return fs

fn formspec_set_field(fs: mut FormSpec, name: string, val: string):
    fs.field_values[name] = val

fn formspec_click_button(fs: mut FormSpec, btn_name: string) -> map[string, string]:
    fs.field_values[btn_name] = "true"
    let i: int = 0
    let n: int = len(fs.elements)
    while i < n:
        let elem: FormElement = fs.elements[i]
        if elem.name == btn_name:
            if elem.is_exit:
                fs.submitted = true
                fs.quit_mode = FORMSPEC_QUIT_ACCEPT
            break
        i = i + 1
    return fs.field_values
