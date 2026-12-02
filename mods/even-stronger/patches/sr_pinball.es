# Susie & Ralsei fight, attack 12: Gerson's shell pinball (transplanted from Chapter 4) as Susie's rude buster

@@ gml_Object_obj_gerson_shell_pinball_Create_0  # its damage is Susie's, not Chapter 4 Susie's HP
@find
damage = lerp(12, 90, aa);
@replace
damage = global.monsterat[0] * 5;
@end

@@ gml_Object_obj_gerson_shell_pinball_Other_15  # (when it hits)
@find
damage = lerp(12, 90, a);
@replace
damage = global.monsterat[0] * 5;
@end

@@ gml_Object_obj_gerson_shell_pinball_Step_0 all  # the trail and the burst
@find
damage = lerp(12, 90, aa);
@replace
damage = global.monsterat[0] * 4;
@end

@@ gml_Object_obj_gerson_shell_pinball_Draw_0  # a rude buster points where it flies
@prepend
if (speed > 0)
    image_angle = direction;
@end

@@ gml_Object_obj_gerson_shell_pinball_Draw_0 all  # afterimages in the buster's pink, not Gerson's green
@find
d3d_set_fog(true, c_lime, 0, 1);
@replace
d3d_set_fog(true, make_color_rgb(235, 60, 200), 0, 1);
@end

@@ gml_Object_obj_gerson_shell_pinball_Step_0  # the trail: rude buster afterimages instead of Gerson's stars
@find
if ((timer % 4) == 0 && !top_timer)
@replace
if (scr_sr_pintrail())
@end

@@ gml_Object_obj_gerson_shell_pinball_Step_0 all  # the slam: Ralsei's dark fire instead of falling stars
@find
with (scr_fire_bullet(x, y, obj_regularbullet, 0, 0, spr_gerson_star7))
@replace
with (scr_sr_slamfire(x, y))
@end

@@ gml_Object_obj_gerson_shell_pinball_Step_0  # (the right-hand stars)
@find
with (scr_fire_bullet(x + 24, y, obj_regularbullet, 0, 0, spr_gerson_star7))
@replace
with (scr_sr_slamfire(x + 24, y))
@end

@@ gml_Object_obj_gerson_shell_pinball_Step_0  # (the left-hand stars)
@find
with (scr_fire_bullet(x - 24, y, obj_regularbullet, 0, 0, spr_gerson_star7))
@replace
with (scr_sr_slamfire(x - 24, y))
@end
