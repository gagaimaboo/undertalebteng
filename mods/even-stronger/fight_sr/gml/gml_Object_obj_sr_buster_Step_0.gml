life++;
spd = min(spd + 1.6, 22);
x -= spd;
if (!hit && i_ex(obj_heart) && x <= (obj_heart.x + 10))
{
    hit = 1;
    snd_play(snd_rudebuster_hit);
    snd_play_pitch(snd_bell, 0.7);
    scr_sr_soul(mode);
    with (obj_growtangle)
    {
        x += 6;
    }
    var sh = instance_create(0, 0, obj_shake);
    sh.shakex = 6;
    sh.shakey = 4;
}
if (hit)
    fade -= 0.08;
if (fade <= 0 || x < (camerax() - 200))
    instance_destroy();
