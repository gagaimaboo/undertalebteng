# Even Stronger: the empty Sweet Cap'n Cakes shop, the new items, and the shop crash with Noelle

@@ gml_Object_obj_shop_ch2_music_Create_0  # nobody behind the counter: new stock, free, slow music
@append
if (scr_es_on())
    scr_es_shop_create();
@end

@@ gml_Object_obj_shop_ch2_music_Draw_0  # Take / Steal / Read / Exit, no keepers
@prepend
if (scr_es_on())
{
    scr_es_shop_draw();
    exit;
}
@end

@@ gml_GlobalScript_scr_shopmenu  # Noelle (4) has no canequip slot in any shop: that crashed the item preview
@find
if (canequip[menuc[1]][which] == 0)
@replace
if (scr_es_canequip(menuc[1], which) == 0)
@end

@@ gml_GlobalScript_scr_shopmenu  # and she gets her own head icon
@find
if (global.char[i] == 3)
{
    facetype = spr_headralsei;
}
@after
if (global.char[i] == 4)
{
    facetype = spr_headnoelle;
}
@end

@@ gml_GlobalScript_scr_iteminfo  # items 60-63: CDDonut, DJMeal, RhythmTension
@find
switch (arg0)
@before
if (scr_es_on() && scr_es_iteminfo(arg0))
    exit;
@end

@@ gml_GlobalScript_scr_itemuse  # (out of battle)
@find
switch (arg0)
@before
if (scr_es_on() && scr_es_itemuse(arg0))
    exit;
@end

@@ gml_GlobalScript_scr_armorinfo  # armor 60: FrozenDrop
@find
case 22:
@before
case 60:
    scr_es_frozendrop_info();
    break;
@end

@@ gml_GlobalScript_scr_itemnamelist  # the overworld ITEM menu's names for 60-63 (without them it read past the list and crashed)
@find
switch (itemid)
@before
if (scr_es_on() && scr_es_itemnamelist(itemid))
    exit;
@end

@@ gml_GlobalScript_scr_itemdesc_single  # and their descriptions
@find
switch (arg0)
@before
if (scr_es_on() && scr_es_itemdesc(arg0) != "")
    return scr_es_itemdesc(arg0);
@end
