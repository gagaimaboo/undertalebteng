# Susie & Ralsei fight: Gerson's green-soul spears carry Susie's axes and busters (transplanted from Chapter 4)

@@ gml_Object_obj_spearshot_Draw_0  # axes and rude busters instead of Gerson's spears and shells
@prepend
if (variable_instance_exists(id, "sr_kind"))
{
    scr_sr_spear_draw();
    exit;
}
@end

@@ gml_Object_obj_spearshot_Step_0  # yellow axes swing around to the other side
@prepend
scr_sr_spear_step();
@end
