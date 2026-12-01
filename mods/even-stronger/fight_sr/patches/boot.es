# Susie & Ralsei fight test: Chapter 2 boots straight into the fight menu

@@ gml_Object_obj_initializer2_Step_0  # the first room is the fight
@find
room_goto(roomchoice);
@replace
if (!scr_sr_boot())
    room_goto(roomchoice);
@end

@@ gml_Object_obj_gameover_init_Step_0  # a game over goes back to the menu
@find
room_goto(PLACE_FAILURE);
@replace
scr_sr_retry();
@end

@@ gml_Object_obj_gameover_init_Step_0  # skipping the game over screen too
@find
scr_tempload();
@replace
scr_sr_retry();
@end
