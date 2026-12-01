var spr = spr_ralseib_idle, img = siner / 6;
switch (pose)
{
    case 1: spr = spr_ralseib_spell; img = min(9, (40 - posetimer) / 4); break;
    case 3: spr = spr_ralseib_defeat; img = 0; break;
    case 5: spr = spr_ralseib_sing; img = siner / 8; break;
    case 6: spr = spr_ralseib_spell; img = 3 + ((siner div 3) mod 3); break;
}
scr_sr_enemy_draw(spr, img);
