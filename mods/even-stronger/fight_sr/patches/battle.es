# Susie & Ralsei fight: the encounter, the two monsters and their HP gates

@@ gml_GlobalScript_scr_encountersetup  # encounter 250: Susie and Ralsei
@find
case 777:
@before
case 250:
    scr_sr_encounter();
    break;
@end

@@ gml_GlobalScript_scr_monstersetup  # monster types 120/121
@find
scr_monster_actreset(myself);
@after
if (global.monstertype[myself] == 120 || global.monstertype[myself] == 121)
{
    scr_sr_monstersetup();
    exit;
}
@end

@@ gml_GlobalScript_scr_damage_enemy  # neither goes down for good until the fight allows it
@find
global.monsterhp[arg0] -= arg1;
@before
arg1 = scr_sr_damagefilter(arg0, arg1);
dm.damage = arg1;
@after
scr_sr_hplock(arg0);
@end
