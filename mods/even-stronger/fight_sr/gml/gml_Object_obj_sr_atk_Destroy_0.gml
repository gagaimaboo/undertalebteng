scr_sr_log("atk " + string(atk) + " end t=" + string(t) + " tt=" + string(global.turntimer) + " mn=" + string(global.mnfight) + " myfight=" + string(global.myfight));
with (obj_sr_axe)
    instance_destroy();
with (obj_sr_buster)
    instance_destroy();
global.sr_soul = 0;
with (obj_spearblocker)
    instance_destroy();
with (obj_spearshot)
    instance_destroy();
with (obj_sr_purple)
    instance_destroy();
if (i_ex(obj_heart))
    obj_heart.image_alpha = 1;
with (obj_sr_b)
    instance_destroy();
with (obj_sr_over)
    instance_destroy();
if (i_ex(obj_heart))
    obj_heart.depth = 0;
// on to the next attack
scr_sr_nextattack();
with (obj_sr_hoj)
    instance_destroy();
with (obj_darkshape)
    instance_destroy();
with (obj_darkshape_manager)
    instance_destroy();
with (obj_darkshape_light_aura)
    instance_destroy();
with (obj_gerson_shell_pinball)
    instance_destroy();
with (obj_battle_marker)
    instance_destroy();
// Ralsei stops singing: the music comes back up
if (atk == 14)
    mus_volume(global.currentsong[1], 1, 30);
// attack 10 sped the soul up
with (obj_heart)
    wspeed = global.sp;
// the ult's over: both of them are down to their last
if (atk == 19)
{
    global.monsterhp[0] = 1;
    global.monsterhp[1] = 1;
}
with (obj_sr_pillar)
    instance_destroy();
