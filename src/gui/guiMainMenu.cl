// Luanti Pure Cluster Port
// guiMainMenu: Main menu state, client credentials, world selection, and tab management

struct MainMenuData:
    address: string
    port: string
    player_name: string
    password: string
    selected_world: int
    do_reconnect: bool
    error_message: string
    active_tab: string

fn create_main_menu_data() -> MainMenuData:
    return MainMenuData(
        address: "127.0.0.1",
        port: "30000",
        player_name: "singleplayer",
        password: "",
        selected_world: 0,
        do_reconnect: false,
        error_message: "",
        active_tab: "singleplayer"
    )

fn main_menu_select_world(mdata: mut MainMenuData, world_idx: int):
    mdata.selected_world = world_idx

fn main_menu_set_tab(mdata: mut MainMenuData, tab: string):
    mdata.active_tab = tab

fn main_menu_set_credentials(mdata: mut MainMenuData, name: string, pw: string):
    mdata.player_name = name
    mdata.password = pw
