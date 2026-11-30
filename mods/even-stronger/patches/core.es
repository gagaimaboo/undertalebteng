# Even Stronger - hooks into the game's own code. Each edit is found by content, not position.

@@ gml_Object_obj_time_Step_1  # controller
@prepend
if (!instance_exists(obj_es_ctrl))
    instance_create(0, 0, obj_es_ctrl);
@end

@@ gml_Object_obj_heroparent_Alarm_1  # fight damage
@find
damage = round(((global.battleat[myself] * points) / 20) - (global.monsterdf[global.chartarget[myself]] * 3));
@after
if (scr_es_on())
{
    damage = scr_es_fightdmg(damage);
    // a FIGHT kill gets the same death as an X-Slash kill
    if (damage > 0 && !instance_exists(obj_queenshield_enemy))
        scr_es_markslashkill(global.chartarget[myself], damage);
}
@end

@@ gml_GlobalScript_scr_spellinfo  # spell info
@find
switch (arg0)
@before
if (scr_es_on() && scr_es_spellinfo(arg0))
    exit;
@end

@@ gml_GlobalScript_scr_spelltext  # spell text
@find
switch (spell)
@before
if (scr_es_on() && scr_es_spelltext(spell, caster))
    exit;
@end

@@ gml_GlobalScript_scr_spell  # spell effects
@find
switch (spell)
@before
if (scr_es_on() && scr_es_spell(spell, caster))
    exit;
@end

@@ gml_GlobalScript_scr_spell  # iceshock extra damage at Queen
@find
damage = ceil((minbattlemag * 30) + 90 + random(10));
@after
if (scr_es_on())
    damage = ceil(damage * scr_es_abilitymul());
@end

@@ gml_GlobalScript_scr_monsterdefeat  # count kills
@find
global.monster[myself] = 0;
@before
if (scr_es_on())
    scr_es_countkill(myself);
@end

@@ gml_Object_DEVICE_MENU_Step_0  # new file starts at the library
@find
if (global.chapter >= 2)
{
room_goto(room_krisroom);
}
@replace
if (global.chapter >= 2)
{
    if (scr_es_on())
    {
        scr_es_newgame();
        global.plot = 17;
        room_goto(room_library);
    }
    else
    {
        room_goto(room_krisroom);
    }
}
@end

@@ gml_Object_obj_ch2_scene8_Create_0  # library scene
@prepend
if (scr_es_on() && global.chapter == 2 && global.plot < 20)
{
    instance_create(0, 0, obj_es_library);
    instance_destroy();
    exit;
}
@end

@@ gml_Object_obj_ch2_room_cyber_intro_1_Create_0  # landing
@prepend
if (scr_es_on() && global.plot < 50)
{
    instance_create(0, 0, obj_es_land);
    instance_destroy();
    exit;
}
@end

@@ gml_Object_DEVICE_NAMER_Draw_0  # new file (after naming) starts at the library
@find
scr_initialize_charnames();
room_goto(room_krisroom);
@replace
scr_initialize_charnames();
if (scr_es_on())
{
    scr_es_newgame();
    global.plot = 17;
    room_goto(room_library);
}
else
{
    room_goto(room_krisroom);
}
@end

@@ gml_GlobalScript_scr_actselect  # kris skills in the act menu
@find
function scr_actselect(arg0, arg1)
{
@after
if (scr_es_on() && scr_es_actselect(arg0, arg1))
    exit;
@end

@@ gml_Object_obj_ch2_scene9_Step_0  # Queen's entrance + first fight, with Noelle
@prepend
if (scr_es_on())
{
    scr_es_scene9_step();
    exit;
}
@end

@@ gml_GlobalScript_snd_init  # encounter battle theme: Chapter 3's Vapor Buster (battle_vapor.ogg, in the shared mus folder)
@find
initsongvar = dir + arg0;
@before
if (scr_es_on() && arg0 == "battle.ogg")
    arg0 = "battle_vapor.ogg";
// the mod's own tracks (es_*.ogg) live in even_stronger/
if (scr_es_on() && string_copy(arg0, 1, 3) == "es_" && file_exists(working_directory + "even_stronger/" + arg0))
    dir = working_directory + "even_stronger/";
// the city and the trash zone use the alternate Cyber City track
if (scr_es_on() && arg0 == "cybercity.ogg")
    arg0 = "cybercity_alt.ogg";
@end

@@ gml_Object_obj_battlecontroller_Step_0  # battle box text: Hold. / Its burning.. / You are filled with power.
@find
if (!i_ex(battlewriter) || (global.chapter == 2 && !i_ex(battlewriter) && gigaqueencon == 0))
{
global.msg[0] = global.battlemsg[0];
@replace
if (!i_ex(battlewriter) || (global.chapter == 2 && !i_ex(battlewriter) && gigaqueencon == 0))
{
global.msg[0] = global.battlemsg[0];
if (scr_es_on())
{
    // the narrator's line: no leftover speaker portrait (Noelle's face stayed up after her lines)
    global.msg[0] = scr_es_flavor();
    global.fc = 0;
    global.fe = 0;
    global.battletyper = 4;
}
@end

@@ gml_GlobalScript_scr_text  # the mod's own dialogue entries (choice follow-ups)
@find
function scr_text(arg0)
{
@after
if (scr_es_on() && scr_es_text(arg0))
    exit;
@end

@@ gml_GlobalScript_scr_monsterdefeat  # the whole mod is the weird route: a battle that ends in kills counts like an all-frozen one, so vanilla's city weird-route events still advance
@find
if (global.flag[50] == 6)
{
global.flag[926]++;
}
@before
if (scr_es_on() && global.flag[50] == 1)
    global.flag[50] = 6;
@end

@@ gml_Object_obj_darkcontroller_Draw_0  # LV 3 once a Lightner is dead
@find
var ch_y;
@before
if (global.flag[2456] == 1)
    falselv = "3";
@end

@@ gml_Object_obj_darkcontroller_Draw_0  # Noelle froze him first: LV 2 for her
@find
draw_text(xx + 320, yy + 105, string_hash_to_newline(char_desc));
@before
if (charcoord == 4 && global.flag[2456] == 1 && string_copy(char_desc, 1, 2) == "LV")
{
    var _lvp = 3;
    while (_lvp <= string_length(char_desc) && string_digits(string_char_at(char_desc, _lvp)) != "")
        _lvp++;
    char_desc = "LV2" + string_delete(char_desc, 1, _lvp - 1);
}
@end

@@ gml_Object_obj_savepoint_Other_10  # save points count the enemies left in the area, like Undertale
@find
myinteract = 3;
if (nodialogue == 0)
@before
if (scr_es_on())
    scr_es_savepoint_left();
@end

# the save menu prints "LV" + the chapter number (always 2 here): after Berdly, Kris is LV 3

@@ gml_Object_obj_savemenu_Draw_0  # save menu LV
@find
draw_text((200 * d) + xx, (60 * d) + yy, string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
@replace
draw_text((200 * d) + xx, (60 * d) + yy, string_hash_to_newline(stringsetsubloc("LV ~1", scr_es_savelv(), "obj_savemenu_slash_Draw_0_gml_34_0")));
@end

@@ gml_Object_obj_savemenu_Draw_0 all  # save menu LV
@find
draw_text(camerax() + mx + 40, cameray() + 32 + yoff, string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
@replace
draw_text(camerax() + mx + 40, cameray() + 32 + yoff, string_hash_to_newline(stringsetsubloc("LV ~1", scr_es_savelv(), "obj_savemenu_slash_Draw_0_gml_34_0")));
@end

@@ gml_Object_obj_savemenu_Draw_0  # save menu LV
@find
draw_text(camerax() + mx + 40 + 24, cameray() + my + 20 + (i * mspace), string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
@replace
draw_text(camerax() + mx + 40 + 24, cameray() + my + 20 + (i * mspace), string_hash_to_newline(stringsetsubloc("LV ~1", scr_es_savelv(), "obj_savemenu_slash_Draw_0_gml_34_0")));
@end

@@ gml_Object_obj_savemenu_Draw_0  # save menu LV
@find
draw_text(camerax() + horzspace, ((15 + cameray() + 180) - 30) + currentSpace, string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
@replace
draw_text(camerax() + horzspace, ((15 + cameray() + 180) - 30) + currentSpace, string_hash_to_newline(stringsetsubloc("LV ~1", scr_es_savelv(), "obj_savemenu_slash_Draw_0_gml_34_0")));
@end

@@ gml_Object_obj_savemenu_Draw_0  # save menu LV
@find
draw_text(camerax() + horzspace, (15 + cameray() + 180) - 30, string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
@replace
draw_text(camerax() + horzspace, (15 + cameray() + 180) - 30, string_hash_to_newline(stringsetsubloc("LV ~1", scr_es_savelv(), "obj_savemenu_slash_Draw_0_gml_34_0")));
@end

@@ gml_Object_obj_savemenu_Draw_0  # save menu LV
@find
draw_text(camerax() + mx + 40, cameray() + my + 20 + (i * mspace), string_hash_to_newline(stringsetsubloc("LV ~1", global.chapter, "obj_savemenu_slash_Draw_0_gml_34_0")));
@replace
draw_text(camerax() + mx + 40, cameray() + my + 20 + (i * mspace), string_hash_to_newline(stringsetsubloc("LV ~1", scr_es_savelv(), "obj_savemenu_slash_Draw_0_gml_34_0")));
@end
