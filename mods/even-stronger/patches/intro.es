# Even Stronger - the boot intro: the wireframe Queen freezes over and turns to dust instead of exploding

@@ gml_Object_obj_intro_ch2_Step_0  # freeze instead of explode
@find
if (timer == 130)
{
snd_play(snd_explosion_mmx3);
queen_sprite = spr_queen_wireframe_explode;
}
if (timer == 170)
{
scr_lerpvar("queen_alpha", 1, 0, 10);
}
if (timer == 200)
{
con = 99;
room_goto(PLACE_MENU);
}
@replace
if (scr_es_on())
{
    scr_es_intro_freeze();
}
else
{
    if (timer == 130)
    {
        snd_play(snd_explosion_mmx3);
        queen_sprite = spr_queen_wireframe_explode;
    }
    if (timer == 170)
    {
        scr_lerpvar("queen_alpha", 1, 0, 10);
    }
    if (timer == 200)
    {
        con = 99;
        room_goto(PLACE_MENU);
    }
}
@end

@@ gml_Object_obj_intro_ch2_Draw_0  # (the ice over her)
@find
draw_sprite_ext(queen_sprite, queen_sprite_index, view_wport[0] / 4, queen_y_pos, 1, 1, 0, c_white, queen_alpha);
@after
if (scr_es_on())
    scr_es_intro_ice();
@end

@@ gml_Object_obj_deathanim_Draw_0  # a frozen thing breaks apart in ice, not red dust (set es_icy on the instance)
@prepend
var _es_icy = variable_instance_exists(id, "es_icy");
if (_es_icy)
    d3d_set_fog(true, merge_color(c_navy, c_white, 0.8), 0, 0);
@end

@@ gml_Object_obj_deathanim_Draw_0  # (fog off again)
@append
if (_es_icy)
    d3d_set_fog(false, c_white, 0, 0);
@end
