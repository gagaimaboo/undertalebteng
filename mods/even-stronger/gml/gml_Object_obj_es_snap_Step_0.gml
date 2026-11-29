t++;
if (t == 1)
    snd_pitch(snd_play(snd_scytheburst), 0.35);
if (t <= 24)
    red = t / 24;

// the swings: in order, each a real slash, faster every time
if (cur < array_length(order) && t >= nexthit)
{
    var s = order[cur];
    hits++;
    lastswing = t;
    array_push(fx, [global.monsterx[s] + random_range(-14, 14), global.monstery[s] + random_range(-14, 14), 0]);
    shk[s] = 6;
    if (interval >= 3 || (hits mod 2) == 0)
    {
        snd_stop(snd_laz_c);
        snd_pitch(snd_play(snd_laz_c), 1 + min(0.5, (24 - interval) / 40));
        snd_stop(snd_damage);
        snd_play(snd_damage);
    }
    if (hits >= 13)
    {
        // the 13th: they come apart
        var m = global.monsterinstance[s];
        if (i_ex(m))
        {
            var d = instance_create(m.x, m.y, obj_deathanim);
            d.sprite_index = variable_instance_exists(m, "hurtsprite") ? m.hurtsprite : m.sprite_index;
            d.image_index = 0;
            d.image_xscale = m.image_xscale;
            d.image_yscale = m.image_yscale;
            m.image_alpha = 0;
        }
        global.monstergold[3] += global.monstergold[s];
        global.monsterexp[3] += global.monsterexp[s];
        global.monsterhp[s] = 0;
        global.flag[51 + s] = 1;
        global.flag[2452] += 1;
        global.monster[s] = 0;
        instance_create(0, 0, obj_shake);
        cur++;
        hits = 0;
    }
    nexthit = t + max(1, round(interval));
    interval = max(1, interval * 0.87);
}
for (var i = 0; i < 3; i++)
    if (shk[i] > 0)
        shk[i] -= 1;
for (var i = array_length(fx) - 1; i >= 0; i--)
{
    var f = fx[i];
    f[2] += 1;
    fx[i] = f;
    if (f[2] >= 10)
        array_delete(fx, i, 1);
}

// all three gone: let the dust settle, then the win
if (cur >= array_length(order) && endt < 0)
    endt = t + 50;
if (endt > 0 && t == endt)
{
    global.flag[63] = 1;
    killed = 1;
    scr_es_snap_rewards();
    scr_es_sweet_teardown();
}
// the red fades over the empty room
if (endt > 0 && t > endt)
    red = max(0, red - 0.03);
if (endt > 0 && t >= endt + 40)
    instance_destroy();
