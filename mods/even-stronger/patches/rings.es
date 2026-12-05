# Even Stronger - Noelle's secret rings: ToxicRing (Spamton's shop) and BloodRing (the weird route's manhole)

@@ gml_GlobalScript_scr_weaponinfo  # weapons 61/62: ToxicRing, BloodRing
@find
case 22:
@before
case 61:
    scr_es_toxicring_info();
    break;
case 62:
    scr_es_bloodring_info();
    break;
@end

@@ gml_GlobalScript_scr_spellinfo_all  # the rings make ice spells cheaper
@find
global.spellcost[j][i] = cost;
@before
if (scr_es_on())
    cost = scr_es_ringcost(spellid, cost);
@end

@@ gml_Object_obj_battlecontroller_Step_0  # the rings hurt like the ThornRing, only worse
@find
if (global.charweapon[4] == 13)
{
    if ((t_siner % 6) == 0)
@before
if (scr_es_on())
    scr_es_ring_pain(t_siner);
@end

@@ gml_Object_obj_ch2_city_berdly_Create_0  # Berdly is dead: the weird route's way to the manhole opens
@append
// (vanilla's own weird-route branch above already did this when flag 915 > 5 and 916 == 0)
if (scr_es_on() && !(global.flag[915] > 5 && global.flag[916] == 0))
{
    if (i_ex(north_collider))
    {
        with (north_collider)
            instance_destroy();
    }
    dogcone2.x -= 30;
    dogcone2.y += 35;
    dogcone1.x += 67;
    dogcone1.y += 47;
    dogcone1.image_angle -= 90;
    // the save point sits in the doorway: put it where the weird route has it
    if (i_ex(savepoint))
    {
        savepoint.x = 386;
        savepoint.y = 97;
    }
}
@end

@@ gml_Object_obj_weirdroute_sewerEntrance_Other_10  # the manhole holds the BloodRing (and leads nowhere)
@prepend
if (scr_es_on())
{
    scr_es_sewer_interact();
    exit;
}
@end

@@ gml_Object_obj_ch2_city05_Step_0  # Spamton's city fight is over, however it ended
@find
con = (global.flag[309] == 1) ? 9 : 19;
@before
if (scr_es_on())
    global.flag[2459] = 1;
@end

@@ gml_Object_obj_ch2_room_spamton_shop_exterior_Create_0  # his shop stays open even if he died
@find
else if (global.flag[309] == 0 || global.flag[309] > 2)
@replace
else if (!(scr_es_on() && global.flag[2459] == 1) && (global.flag[309] == 0 || global.flag[309] > 2))
@end

@@ gml_Object_obj_readable_room1_Other_10  # ...so its door isn't locked
@find
if (global.flag[309] == 0)
{
    var haveNoelle = scr_havechar(4) && global.flag[446] == 0;
@replace
if (global.flag[309] == 0 && !(scr_es_on() && global.flag[2459] == 1))
{
    var haveNoelle = scr_havechar(4) && global.flag[446] == 0;
@end

@@ gml_Object_obj_shop_ch2_spamton_Create_0  # the ToxicRing on the shelf
@find
for (i = 0; i < itemtotal; i += 1)
@before
if (scr_es_on() && global.flag[2459] == 1)
    scr_es_spamton_stock();
@end

@@ gml_Object_obj_shop_ch2_spamton_Draw_0  # five rows: tighter list
@find
if (menu == 1)
{
    menumax = 4;
@replace
if (menu == 1)
{
    menumax = itemtotal;
@end

@@ gml_Object_obj_shop_ch2_spamton_Draw_0  # five rows: tighter list
@find
draw_sprite(spr_heart, 0, 30, 270 + (menuc[1] * 40));
@replace
draw_sprite(spr_heart, 0, 30, 270 + (menuc[1] * ((itemtotal > 4) ? 34 : 40)));
@end

@@ gml_Object_obj_shop_ch2_spamton_Draw_0  # five rows: tighter list
@find
if (soldout[i] < 1)
{
    draw_text(60, 260 + (i * 40), string_hash_to_newline(shopitemname[i]));
    draw_text_transformed(240, 260 + (i * 40), string_hash_to_newline(stringsetsubloc("~1 KROMER", string(buyvalue[i]), "obj_shop_ch2_spamton_slash_Draw_0_gml_337_0")), 0.5, 1, 0);
}
else
{
    draw_set_color(c_gray);
    draw_text(60, 260 + (i * 40), stringsetloc("--SOLD OUT--", "obj_shop_ch2_spamton_slash_Draw_0_gml_339_0"));
}
}
draw_text_transformed(60, 260 + (itemtotal * 40), stringsetloc("RUN AWAY", "obj_shop_ch2_spamton_slash_Draw_0_gml_342_0"), 2 + runawayscale, 1.4 + runawayscale, 0);
@replace
var _rs = (itemtotal > 4) ? 34 : 40;
if (soldout[i] < 1)
{
    draw_text(60, 260 + (i * _rs), string_hash_to_newline(shopitemname[i]));
    draw_text_transformed(240, 260 + (i * _rs), string_hash_to_newline(stringsetsubloc("~1 KROMER", string(buyvalue[i]), "obj_shop_ch2_spamton_slash_Draw_0_gml_337_0")), 0.5, 1, 0);
}
else
{
    draw_set_color(c_gray);
    draw_text(60, 260 + (i * _rs), stringsetloc("--SOLD OUT--", "obj_shop_ch2_spamton_slash_Draw_0_gml_339_0"));
}
}
draw_text_transformed(60, 260 + (itemtotal * ((itemtotal > 4) ? 34 : 40)), stringsetloc("RUN AWAY", "obj_shop_ch2_spamton_slash_Draw_0_gml_342_0"), 2 + runawayscale, 1.4 + runawayscale, 0);
@end

@@ gml_Object_obj_shop_ch2_spamton_Draw_0  # the stat preview covers the fifth row
@find
if (menuc[1] < 4)
@replace
if (menuc[1] < itemtotal)
@end

@@ gml_Object_obj_shop_ch2_spamton_Draw_0  # one ToxicRing only
@find
scr_weaponget(item[menuc[1]]);
@after
if (scr_es_on() && item[menuc[1]] == 61 && noroom == 0)
{
    soldout[menuc[1]] = 1;
    global.flag[2457] = 1;
}
@end

@@ gml_Object_obj_icespell_Draw_0  # IceShock kills: dust with the BloodRing, acid with the ToxicRing
@find
if (global.monsterinstance[star].freezable == 1)
{
    global.flag[51 + star] = 6;
}
@replace
if (scr_es_on() && scr_es_noellekill(star, damage))
{
}
else if (global.monsterinstance[star].freezable == 1)
{
    global.flag[51 + star] = 6;
}
@end

@@ gml_Object_obj_icespell_hexagon_Create_0  # IceShock in blood red / acid green
@append
if (scr_es_on())
    image_blend = scr_es_ringtint();
@end

@@ gml_GlobalScript_scr_defeatrun  # an acid kill melts instead of turning to dust
@find
defeatanim = instance_create(x, y, obj_deathanim);
@replace
defeatanim = instance_create(x, y, (scr_es_on() && variable_instance_exists(id, "es_melt") && es_melt == 1) ? obj_es_melt : obj_deathanim);
@end
