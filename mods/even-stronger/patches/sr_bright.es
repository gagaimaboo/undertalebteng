# Susie & Ralsei fight, attacks 15 and 19 (only there: ES's own Titan Spawn battles are left alone): the bright soul. Chapter 2's heart doesn't draw the light; this is Chapter 4's
# own obj_heart Draw block for it, as is.

@@ gml_Object_obj_heart_Draw_0  # the light around the soul (Chapter 4)
@find
draw_self();
@before
if (variable_global_exists("es_srfight") && global.es_srfight == 1)
with (obj_darkshape_light_aura)
{
    var i = 0.25;
    while (i <= 0.5)
    {
        draw_set_alpha((0.5 - (i * 0.5)) * 0.5);
        d_circle_color(other.x + 9, other.y + 9, (radius * i * 2) + (sin(timer) * 0.5), 16777215, 16777215, false);
        i += max(0.025, 0.1 - (((power(i * 10, 1.035) / 10) - 0.25) / 3));
    }
    draw_set_alpha(1);
}
@end

@@ gml_Object_obj_darkshape_Draw_0  # bigger Titan Spawns (Chapter 4's draw, scaled up), and their fire
@prepend
if (scr_sr_dsdraw())
    exit;
@end

@@ gml_Object_obj_darkshape_CleanUp_0  # (the bigger surface)
@prepend
if (variable_instance_exists(id, "sr_surf") && surface_exists(sr_surf))
    surface_free(sr_surf);
@end
