draw_sprite_ext(spr_SnowView, 0, obj_Camera.x - 150, obj_Camera.y - 90, 2, 2.3, 0, c_white, obj_SnowdinEncounter.snow_alpha);
draw_sprite_ext(spr_Chara, 10, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_black, obj_SnowdinEncounter.snow_alpha);
draw_sprite_ext(spr_PapyrusOver, obj_SnowdinEncounter.PapyrusIndexSnowdin, obj_PapsOverworldSnowdin.x, obj_PapsOverworldSnowdin.y, 1, 1, 0, c_black, obj_SnowdinEncounter.snow_alpha);

if (obj_Camera.x - x_snow < obj_Camera.x)
{
    x_snow = x_snow - 0.5;
}
else
{
    x_snow = 159;
}
draw_sprite_ext(spr_SnowView, 0, obj_Camera.x - x_snow - 320, obj_Camera.y - 90, 2, 2.3, 0, c_white, obj_SnowdinEncounter.snow_alpha);
draw_sprite_ext(spr_SnowView, 0, obj_Camera.x - x_snow, obj_Camera.y - 90, 2, 2.3, 0, c_white, obj_SnowdinEncounter.snow_alpha);
draw_sprite_ext(spr_SnowView, 0, obj_Camera.x - x_snow + 320, obj_Camera.y - 90, 2, 2.3, 0, c_white, obj_SnowdinEncounter.snow_alpha);
draw_sprite_ext(spr_Chara, 10, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_black, obj_SnowdinEncounter.snow_alpha);
draw_sprite_ext(spr_PapyrusOver, obj_SnowdinEncounter.PapyrusIndexSnowdin, obj_PapsOverworldSnowdin.x, obj_PapsOverworldSnowdin.y, 1, 1, 0, c_black, obj_SnowdinEncounter.snow_alpha);