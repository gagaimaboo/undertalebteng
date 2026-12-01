depth = -10;
// one enemy turn of the Susie & Ralsei fight: attack number atk (set by obj_sr_susie_enemy)
atk = 1;
if (!i_ex(obj_sr_heart))
    instance_create(0, 0, obj_sr_heart);
t = 0;
dur = 300;
mytarget = 0;
gq = [];
gqi = 0;
gqt = 0;
g0 = 0;
warn = 0;
warncol = c_red;
warnside = 0;
s = 0;
boxs = 2;
killed = 0;
boxsx = 2;
boxsy = 2;
over = instance_create(0, 0, obj_sr_over);
ringnext = 0;
ringint = 60;
ringgap = 100;
ringat = 0;
ringdir = 1;
with (obj_sr_hoj)
    instance_destroy();
instance_create(0, 0, obj_sr_hoj);gend = 0;
tend = 0;
full_timer = 999;
global.sr_slamn = 0;
btimer13 = 0;
gx13 = 3;
gy13 = 0;
ph13 = 0;
global.sr_target = 0;
gap13 = 40;
