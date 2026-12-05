var spr = spr_susieb_idle, img = siner / 6;
switch (pose)
{
    case 1: spr = spr_susieb_attack; img = min(5, (30 - posetimer) / 3); break;
    case 2: spr = spr_susie_rudebuster; img = min(14, (45 - posetimer) / 3); break;
    case 3: spr = spr_susieb_defeat; img = 0; break;
    case 4: spr = spr_susieb_defend; img = min(5, (20 - posetimer) / 2); break;
}
scr_sr_enemy_draw(spr, img);
