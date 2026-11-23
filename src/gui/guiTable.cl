// Luanti Pure Cluster Port
// guiTable: Multi-column data table with tree rows and sorting

struct TableColumn:
    title: string
    col_type: string
    width: int

struct TableRow:
    cells: vector[string]
    indent: int
    expanded: bool

struct GUITable:
    x: int
    y: int
    w: int
    h: int
    columns: vector[TableColumn]
    rows: vector[TableRow]
    selected_row: int
    scroll_pos: int
    row_height: int
    sort_column: int
    sort_ascending: bool

fn create_table(x: int, y: int, w: int, h: int, row_height: int) -> GUITable:
    c: vector[TableColumn] := []
    r: vector[TableRow] := []
    return GUITable(
        x: x,
        y: y,
        w: w,
        h: h,
        columns: c,
        rows: r,
        selected_row: -1,
        scroll_pos: 0,
        row_height: row_height,
        sort_column: -1,
        sort_ascending: true
    )

fn table_add_column(tbl: mut GUITable, title: string, col_type: string, width: int):
    let col: TableColumn = TableColumn(
        title: title,
        col_type: col_type,
        width: width
    )
    tbl.columns.append(col)

fn table_add_row(tbl: mut GUITable, cells: vector[string], indent: int):
    let r: TableRow = TableRow(
        cells: cells,
        indent: indent,
        expanded: false
    )
    tbl.rows.append(r)

fn table_select_row(tbl: mut GUITable, row_idx: int):
    if row_idx >= 0 and row_idx < len(tbl.rows):
        tbl.selected_row = row_idx
    else:
        tbl.selected_row = -1

fn table_toggle_row_expanded(tbl: mut GUITable, row_idx: int):
    if row_idx >= 0 and row_idx < len(tbl.rows):
        let r: TableRow = tbl.rows[row_idx]
        let is_exp: bool = r.expanded == false
        let new_r: TableRow = TableRow(
            cells: r.cells,
            indent: r.indent,
            expanded: is_exp
        )
        tbl.rows[row_idx] = new_r

fn table_get_visible_row_count(tbl: GUITable) -> int:
    if tbl.row_height <= 0:
        return 0
    return tbl.h / tbl.row_height
