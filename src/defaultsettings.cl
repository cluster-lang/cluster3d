// Pure Cluster Default Settings Initializer
// Translated from Luanti src/defaultsettings.h and defaultsettings.cpp

import "settings" as st

fn set_default_settings(&s: st.Settings) -> void:
    st.settings_set_value(s, "port", "30000")
    st.settings_set_value(s, "name", "")
    st.settings_set_value(s, "default_game", "minetest")
    st.settings_set_value(s, "motd", "Welcome to Minecraft-Cluster!")
    st.settings_set_value(s, "max_users", "15")
    st.settings_set_value(s, "strict_protocol_version_checking", "false")
    st.settings_set_value(s, "creative_mode", "false")
    st.settings_set_value(s, "enable_damage", "true")
    st.settings_set_value(s, "viewing_range", "100")
    st.settings_set_value(s, "enable_clouds", "true")
    st.settings_set_value(s, "enable_particles", "true")
    st.settings_set_value(s, "enable_fog", "true")
    st.settings_set_value(s, "enable_shaders", "true")
    st.settings_set_value(s, "enable_dynamic_shadows", "true")
