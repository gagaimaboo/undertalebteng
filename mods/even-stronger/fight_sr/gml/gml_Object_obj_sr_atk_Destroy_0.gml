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
