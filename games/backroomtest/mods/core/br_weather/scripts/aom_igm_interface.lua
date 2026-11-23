local S = minetest.get_translator(minetest.get_current_modname())

local aom_settings = (core.get_modpath("aom_settings") ~= nil) and _G.aom_settings
if aom_settings then
    -- TL: setting name
    aom_settings.register_setting("sound_weather_volume", 1, S("Weather Volume"))
end
br_weather.aom_igm_get_setting = function (player, settingname, default)
    if not aom_settings then return default end
    return aom_settings.get_setting(player, settingname)
end
