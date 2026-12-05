// five cuts, no speeding up: one every 8 frames
if (slash == 1)
{
    st++;
    if ((st mod 8) == 1 && nslash < 5)
    {
        nslash++;
        if (i_ex(kr))
        {
            kr.sprite_index = spr_krisb_attack;
            kr.image_index = 0;
            kr.image_speed = 1;
        }
        snd_stop(snd_laz_c);
        snd_pitch(snd_play(snd_laz_c), 1 + (nslash * 0.06));
        snd_stop(snd_damage);
        snd_play(snd_damage);
        if (i_ex(ra))
            array_push(fx, [ra.x + 22 + random_range(-10, 10), ra.y + 34 + random_range(-12, 12), 0]);
        rshk = 6;
    }
    if (nslash >= 5 && st > 44)
        slash = 2;
}
if (i_ex(kr) && kr.sprite_index == spr_krisb_attack && kr.image_index >= 6)
{
    kr.image_speed = 0;
    kr.image_index = 6;
}
if (rshk > 0)
    rshk--;
for (var i = array_length(fx) - 1; i >= 0; i--)
{
    var f = fx[i];
    f[2] += 1;
    fx[i] = f;
    if (f[2] >= 10)
        array_delete(fx, i, 1);
}
