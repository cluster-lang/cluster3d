// Pure Cluster Content Client Active Object (GenericCAO)
// Translated from Luanti src/client/content_cao.h and content_cao.cpp

struct SmoothTranslator:
    val_old_x: float = 0.0
    val_old_y: float = 0.0
    val_old_z: float = 0.0
    val_cur_x: float = 0.0
    val_cur_y: float = 0.0
    val_cur_z: float = 0.0
    val_tgt_x: float = 0.0
    val_tgt_y: float = 0.0
    val_tgt_z: float = 0.0
    anim_time: float = 0.2
    anim_counter: float = 0.0

fn smooth_translator_init(&st: SmoothTranslator, x: float, y: float, z: float) -> void:
    st.val_old_x = x
    st.val_old_y = y
    st.val_old_z = z
    st.val_cur_x = x
    st.val_cur_y = y
    st.val_cur_z = z
    st.val_tgt_x = x
    st.val_tgt_y = y
    st.val_tgt_z = z

fn smooth_translator_update(&st: SmoothTranslator, tx: float, ty: float, tz: float) -> void:
    st.val_old_x = st.val_cur_x
    st.val_old_y = st.val_cur_y
    st.val_old_z = st.val_cur_z
    st.val_tgt_x = tx
    st.val_tgt_y = ty
    st.val_tgt_z = tz
    st.anim_counter = 0.0

fn smooth_translator_step(&st: SmoothTranslator, dtime: float) -> void:
    st.anim_counter = st.anim_counter + dtime
    let f: float = st.anim_counter / st.anim_time
    if f >= 1.0:
        st.val_cur_x = st.val_tgt_x
        st.val_cur_y = st.val_tgt_y
        st.val_cur_z = st.val_tgt_z
    else:
        st.val_cur_x = st.val_old_x + (st.val_tgt_x - st.val_old_x) * f
        st.val_cur_y = st.val_old_y + (st.val_tgt_y - st.val_old_y) * f
        st.val_cur_z = st.val_old_z + (st.val_tgt_z - st.val_old_z) * f

struct GenericCAO:
    id: int = 0
    name: string = ""
    is_player: bool = false
    pos_translator: SmoothTranslator = SmoothTranslator()
    yaw: float = 0.0
    pitch: float = 0.0
    hp: int = 20
    mesh_name: string = "character.b3d"
    texture_name: string = "character.png"
    animation_range_start: int = 0
    animation_range_end: int = 80
    animation_speed: float = 30.0

fn generic_cao_new(id: int, name: string, is_player: bool) -> GenericCAO:
    let cao: GenericCAO = GenericCAO()
    cao.id = id
    cao.name = name
    cao.is_player = is_player
    smooth_translator_init(cao.pos_translator, 0.0, 0.0, 0.0)
    return cao

fn generic_cao_step(&cao: GenericCAO, dtime: float) -> void:
    smooth_translator_step(cao.pos_translator, dtime)
