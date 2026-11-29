# Even Stronger - the Roaring Knight's real fight (copied from Chapter 3 by transplant.txt), adjusted

@@ gml_Object_obj_knight_enemy_Step_0  # it only fights Kris + Susie + Ralsei in Chapter 3: let it fight Kris + Noelle
@find
if (!i_ex(obj_herosusie) || !i_ex(obj_heroralsei))
@replace
if (!scr_es_on() && (!i_ex(obj_herosusie) || !i_ex(obj_heroralsei)))
@end

@@ gml_Object_obj_knight_enemy_Step_0  # no Susie here to talk back to it
@find
if (createballoon)
@replace
if (scr_es_on())
    createballoon = false;
if (createballoon)
@end

@@ gml_Object_obj_knight_enemy_Step_0 all  # its last phase starts at 50% instead of 80%
@find
if (global.monsterhp[myself] <= (global.monstermaxhp[myself] * 0.8))
@replace
if (global.monsterhp[myself] <= (global.monstermaxhp[myself] * (scr_es_on() ? 0.5 : 0.8)))
@end

@@ gml_Object_obj_knight_enemy_Step_0  # its last phase starts at 50% instead of 80%
@find
if (global.monsterhp[myself] <= (global.monstermaxhp[myself] * 0.8) && haveusedroaring == false && phase != 4)
@replace
if (global.monsterhp[myself] <= (global.monstermaxhp[myself] * (scr_es_on() ? 0.5 : 0.8)) && haveusedroaring == false && phase != 4)
@end

@@ gml_Object_obj_knight_enemy_Draw_0  # the fight ends at 50% instead of 80%
@find
if (haveusedroaring == true && end_cutscene_version == 0 && global.monsterhp[myself] <= (global.monstermaxhp[myself] * 0.8) && endcon != 1)
@replace
if (haveusedroaring == true && end_cutscene_version == 0 && global.monsterhp[myself] <= (global.monstermaxhp[myself] * (scr_es_on() ? 0.5 : 0.8)) && endcon != 1)
@end

@@ gml_Object_obj_knight_enemy_Step_0  # 50% catches it off guard: the fight ends (Kris cuts it down afterwards, on the track)
@find
if (endcon == 1 && endtimer > 45)
@replace
if (scr_es_on() && endcon == 1 && endtimer > 45)
{
    endcon = 2;
    global.es_kfight = 0;
    global.es_kdone = 1;
    scr_es_battle_teardown();
    exit;
}
if (!scr_es_on() && endcon == 1 && endtimer > 45)
@end

@@ gml_Object_obj_knight_enemy_Other_22  # its stats for a Chapter 2 party
@append
if (scr_es_on())
    scr_es_knight_stats();
@end

@@ gml_GlobalScript_scr_damage  # the knight's attacks are tuned for a Chapter 3 party (206 a hit): 30% against this one
@find
tdamage = ceil(tdamage * scr_element_damage_reduction(__element, global.char[target]));
@after
if (scr_es_knightfight())
    tdamage = max(1, ceil(tdamage * 0.3));
if (scr_es_on() && scr_es_blackknife())
    tdamage = max(1, ceil(tdamage * (1 - scr_es_inthedark())));
@end

@@ gml_Object_obj_knight_enemy_Step_0  # HoldBreath stacks: the second one speeds the SOUL up again
@find
if (holdbreathcount > 0 && i_ex(obj_heart))
{
    obj_heart.wspeed = 5;
}
if (holdbreathcount > 0 && i_ex(obj_knight_roaring2) && i_ex(obj_heart))
{
    obj_heart.wspeed = 6;
}
@replace
if (holdbreathcount > 0 && i_ex(obj_heart))
{
    obj_heart.wspeed = 4 + min(holdbreathcount, 2);
}
if (holdbreathcount > 0 && i_ex(obj_knight_roaring2) && i_ex(obj_heart))
{
    obj_heart.wspeed = 5 + min(holdbreathcount, 2);
}
@end

@@ gml_Object_obj_knight_enemy_Step_0  # HoldBreath: twice, with Chapter 1's SOUL shine (Red Buster / Dual Heal)
@find
holdbreathcount++;
if (holdbreathcount <= 1)
{
    msgsetloc(0, "* Kris held their breath.&* Their heartbeat quickened.&* The SOUL now moves faster./%", "obj_knight_enemy_slash_Step_0_gml_497_0");
}
if (holdbreathcount > 1)
{
    msgsetloc(0, "* Kris held their breath...&* Kris smiled.&* Nothing happened./%", "obj_knight_enemy_slash_Step_0_gml_415_0");
}
scr_battletext_default();
holdbreathcount = 1;
@replace
holdbreathcount++;
if (holdbreathcount <= 1)
{
    msgsetloc(0, "* Kris held their breath.&* Their heartbeat quickened.&* The SOUL now moves faster./%", "obj_knight_enemy_slash_Step_0_gml_497_0");
    scr_es_soulshine();
}
else if (holdbreathcount == 2)
{
    msgsetloc(0, "* Kris smiled^1, and through sheer&  determination^1, they managed&  to speed up./", "es_hb_1");
    msgnextloc("* The SOUL moves even faster!/%", "es_hb_2");
    scr_es_soulshine();
}
else
{
    msgsetloc(0, "* Kris held their breath...&* Kris smiled.&* Nothing happened./%", "obj_knight_enemy_slash_Step_0_gml_415_0");
}
scr_battletext_default();
holdbreathcount = min(holdbreathcount, 3);
@end

@@ gml_Object_obj_knight_enemy_Other_10  # every attack Chapter 3 coded but never uses, mixed into the fight
@append
if (scr_es_on())
    scr_es_knight_pick();
@end

@@ gml_Object_obj_ch3_PTB02_roaringknight_pull_test_Draw_0  # the reach aims at Noelle (es_ex/es_ey) instead of off-screen left
@find
var trix = x + handx + 16;
@after
var _ex = variable_instance_exists(id, "es_ex") ? es_ex : (camerax() - 100);
var _ey = variable_instance_exists(id, "es_ey") ? es_ey : triy;
@end

@@ gml_Object_obj_ch3_PTB02_roaringknight_pull_test_Draw_0  # (the beam)
@find
draw_triangle(trix, triy, camerax() - 100, triy + triheight, camerax() - 80, triy - triheight, false);
@replace
draw_triangle(trix, triy, camerax() - 100, _ey + triheight, camerax() - 80, _ey - triheight, false);
@end

@@ gml_Object_obj_ch3_PTB02_roaringknight_pull_test_Draw_0  # (its particles come from her)
@find
var particle = instance_create(camerax() - 80, triy + random_range(-triheight * 0.8, triheight * 0.8), obj_marker);
@replace
var particle = instance_create(_ex, _ey + random_range(-triheight * 0.5, triheight * 0.5), obj_marker);
@end
