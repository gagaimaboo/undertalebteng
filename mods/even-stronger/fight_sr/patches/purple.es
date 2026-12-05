# Susie & Ralsei fight: Chapter 5's purple soul (transplanted)

@@ gml_Object_obj_purplecontrols_Step_0 all  # the strings reach the whole box (Chapter 5 stopped the soul at 63px)
@find
x_ongrid = min(x_ongrid + _wspeed, 63);
@replace
x_ongrid = min(x_ongrid + _wspeed, scr_sr_purplexmax());
@end

@@ gml_Object_obj_purplecontrols_Step_0 all
@find
x_ongrid = max(x_ongrid - _wspeed, -63);
@replace
x_ongrid = max(x_ongrid - _wspeed, -scr_sr_purplexmax());
@end
