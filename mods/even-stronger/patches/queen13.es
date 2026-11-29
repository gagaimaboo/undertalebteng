# Even Stronger - the battery acid scene (obj_ch2_scene13): rewritten, with the sword at the end

@@ gml_Object_obj_ch2_scene13_Step_0  # the mod's version replaces vanilla's from con 2 on
@find
if (con == 2 || scr_cutscene_loaded())
@before
if (scr_es_on() && con == 2)
{
    con = 70;
    scr_es_scene13();
}
@end

@@ gml_Object_obj_ch2_scene13_Step_0  # when it's over: hand control back, the scene is done for good
@prepend
if (scr_es_on() && con == 70 && !i_ex(obj_cutscene_master))
{
    con = 71;
    global.interact = 0;
    global.facing = 0;
    global.plot = max(global.plot, 75);
    snd_free_all();
    with (obj_caterpillarchara)
    {
        scr_caterpillar_interpolate();
        visible = 1;
    }
}
@end

@@ gml_Object_obj_ch2_scene13_Create_0  # no Berdly statue: he never built it
@append
if (scr_es_on() && variable_instance_exists(id, "statuenpc") && i_ex(statuenpc))
{
    with (statuenpc)
        instance_destroy();
}
@end
