# Even Stronger - Chapter 4's Titan Spawns (transplanted from the player's Chapter 4, see transplant4.txt)

@@ gml_GlobalScript_scr_encountersetup  # some later city encounters are Titan Spawns now
@find
switch (arg0)
@before
if (scr_es_on() && arg0 != 240 && arg0 != 241 && arg0 != 242 && arg0 != 250 && scr_es_titan_flag(global.flag[54]))
    arg0 = (global.flag[54] == 534 || global.flag[54] == 570) ? 242 : 241;
@end

@@ gml_GlobalScript_scr_encountersetup  # encounters 241/242: one or two Titan Spawns
@find
case 240:
@before
case 241:
    scr_es_titan_encounter(0);
    break;
case 242:
    scr_es_titan_encounter(1);
    break;
@end

@@ gml_GlobalScript_scr_monstersetup  # monster type 109: the Titan Spawn
@find
scr_monster_actreset(myself);
@after
if (scr_es_on() && global.monstertype[myself] == 109)
{
    scr_es_titan_setup();
    exit;
}
@end

@@ gml_Object_obj_titan_spawn_enemy_Step_0  # no Susie or Ralsei in this party
@find
if (obj_heroralsei.thissprite == spr_ralsei_spell && obj_herosusie.state == 8 && obj_heroralsei.image_index == 3)
@replace
if (i_ex(obj_heroralsei) && i_ex(obj_herosusie) && obj_heroralsei.thissprite == spr_ralsei_spell && obj_herosusie.state == 8 && obj_heroralsei.image_index == 3)
@end

@@ gml_Object_obj_titan_spawn_enemy_Step_0  # no Susie in this party
@find
if (obj_herosusie.sprite_index == spr_susie_heal_end && obj_herosusie.image_index > 13)
@replace
if (i_ex(obj_herosusie) && obj_herosusie.sprite_index == spr_susie_heal_end && obj_herosusie.image_index > 13)
@end

@@ gml_Object_obj_purify_event_Draw_0  # BANISH is a kill, not a spare
@find
scr_spareanim();
scr_monsterdefeat();
@replace
if (global.flag[51 + myself] == 0)
    global.flag[51 + myself] = 1;
fatal = 1;
scr_spareanim();
scr_monsterdefeat();
@end

@@ gml_Object_obj_caradventure_car_enemy_Collision_obj_caradventure_car  # run over: dust
@prepend
if (scr_es_on() && scr_es_titan_runover())
    exit;
@end

@@ gml_Object_obj_titan_spawn_enemy_Create_0  # Chapter 4 resets the party to Susie + Ralsei here: not in this mod
@find
scr_setchar(1, 1);
@replace
if (!scr_es_on())
    scr_setchar(1, 1);
@end
