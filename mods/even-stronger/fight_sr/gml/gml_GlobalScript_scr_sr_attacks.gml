// Susie & Ralsei: the attacks. Runs in obj_sr_atk (t = frames since the turn's bullets started).
// Built like Gerson's patterns: a beat, waits in fractions/multiples of it, shots that arrive on the beat
// from different distances, and a flourish at the end. The first time something shows up it's slow and alone.

function scr_sr_pose(_who, _pose, _time)
{
    with (_who)
    {
        pose = _pose;
        posetimer = _time;
    }
}

// the lane (0-2) a purple axe rides
function scr_sr_laney(_lane)
{
    var tt = scr_sr_box_t(), b = scr_sr_box_b();
    return tt + (((b - tt) * (_lane + 1)) / 4);
}

// one axe down each listed lane
function scr_sr_laneaxes(_lanes, _hs)
{
    for (var i = 0; i < array_length(_lanes); i++)
    {
        var ax = scr_sr_axe(scr_sr_laney(_lanes[i]), _hs, 0);
        ax.image_xscale = 1.4;
        ax.image_yscale = 1.4;
    }
    scr_sr_pose(obj_sr_susie_enemy, 1, 18);
}

// Susie winds up, the box edge flashes, then a buster as big as the box hits the soul
function scr_sr_bigbuster_warn(_col)
{
    warn = 22;
    warncol = _col;
    warnside = 0;
    scr_sr_pose(obj_sr_susie_enemy, 2, 45);
    snd_play(snd_rudebuster_swing);
}

function scr_sr_bigbuster(_mode, _col)
{
    var bb = instance_create(scr_sr_box_r() + 60, obj_growtangle.y, obj_sr_buster);
    bb.mode = _mode;
    bb.col = _col;
    bb.scale = (scr_sr_box_b() - scr_sr_box_t()) / 40;
    snd_play(snd_rudebuster_swing);
    return bb;
}

function scr_sr_atk_setup()
{
    gq = [];
    gqi = 0;
    gqt = 0;
    g0 = 0;
    switch (atk)
    {
        case 1:
            dur = 330;
            break;
        case 2:
            dur = 470;
            scr_sr_soul(2);
            // after the green buster: the three things to learn, each one alone and slow
            g0 = 130;
            scr_sr_g("u", 6, 50, 34, 0);
            scr_sr_g("r", 6, 50, 34, 0);
            scr_sr_g("d", 6, 50, 34, 0);
            scr_sr_g("l", 6, 50, 60, 0);
            // the yellow one: it goes past and comes back from behind
            scr_sr_g("u", 5, 60, 80, 1);
            scr_sr_g("l", 5, 60, 80, 1);
            // a rude buster: two blocks
            scr_sr_g("r", 7, 45, 95, 2);
            scr_sr_g("u", 10, 40, 18, 0);
            scr_sr_g("d", 10, 40, 40, 1);
            break;
        case 3:
            // Gerson's first lesson, with axes: a steady beat, then it doubles
            dur = 330;
            scr_sr_soul(1);
            g0 = 20;
            var beat = 16, spd = 6, f = 50, ft = f;
            scr_sr_g("u", spd * 0.8, ft, 0, 0); ft += beat;
            scr_sr_g("u", spd * 0.8, ft, 0, 0); ft += beat;
            scr_sr_g("r", spd * 0.8, ft, 0, 0); ft += beat;
            scr_sr_g("l", spd * 0.8, ft, 0, 0); ft += beat * 2;
            scr_sr_g("d", spd * 0.6, ft, 0, 0); ft += beat * 0.5;
            spd = 18;
            beat = 8;
            scr_sr_g("r", spd, ft, 0, 0); ft += beat;
            scr_sr_g("r", spd, ft, 0, 0); ft += beat;
            scr_sr_g("l", spd, ft, 0, 0); ft += beat;
            scr_sr_g("l", spd, ft, 0, 0); ft += beat;
            scr_sr_g("u", spd, ft, 0, 0); ft += beat;
            scr_sr_g("d", spd, ft, 0, 0); ft += beat * 1.2;
            scr_sr_g("u", spd * 0.7, ft, 0, 0); ft += beat * 0.35;
            scr_sr_g("u", spd * 0.7, ft, 0, 0); ft += beat * 0.35;
            scr_sr_g("u", spd * 0.7, ft, 0, 0);
            break;
        case 4:
            // the second lesson: everything leaves at once, but at different speeds, so it lands in a rhythm
            dur = 300;
            scr_sr_soul(1);
            g0 = 20;
            scr_sr_g("l", 6, 110, 0, 0);
            scr_sr_g("r", 14, 40, 0, 0);
            scr_sr_g("u", 10, 50, 0, 0);
            scr_sr_g("d", 10, 60, 0, 0);
            scr_sr_g("r", 14, 70, 0, 0);
            scr_sr_g("d", 10, 80, 0, 0);
            scr_sr_g("u", 10, 90, 0, 0);
            scr_sr_g("r", 18, 117, 0, 0);
            scr_sr_g("u", 10, 130, 0, 0);
            scr_sr_g("d", 10, 140, 0, 0);
            scr_sr_g("l", 14, 150, 0, 0);
            scr_sr_g("d", 10, 160, 0, 0);
            scr_sr_g("u", 10, 170, 0, 0);
            scr_sr_g("l", 14, 180, 0, 0);
            scr_sr_g("l", 18, 190, 0, 0);
            scr_sr_g("r", 6, 207, 0, 0);
            scr_sr_g("u", 16, 222, 0, 0);
            scr_sr_g("d", 16, 226, 0, 0);
            break;
        default:
            dur = 200;
            scr_sr_soul(1);
            g0 = 20;
            scr_sr_g("u", 8, 50, 30, 0);
            scr_sr_g("d", 8, 50, 30, 0);
            scr_sr_g("l", 8, 50, 30, 0);
            scr_sr_g("r", 8, 50, 30, 0);
            break;
    }
}

function scr_sr_atk_tick()
{
    switch (atk)
    {
        case 1:
            // red: Susie's old axes, the way she threw them in Chapter 1
            if (t == 18 || t == 36 || t == 54)
            {
                var tt = scr_sr_box_t(), b = scr_sr_box_b();
                scr_sr_axe(tt + 20 + random(b - tt - 40), -7.6 - random(1.5), -2 + random(4));
                scr_sr_pose(obj_sr_susie_enemy, 1, 18);
            }
            if (t == 72)
            {
                scr_sr_axe(scr_sr_box_t() + 22, -8.2, 1.2);
                scr_sr_axe(scr_sr_box_b() - 22, -8.2, -1.2);
                scr_sr_pose(obj_sr_susie_enemy, 1, 18);
            }
            // ...then a red buster as big as the box: purple
            if (t == 92)
                scr_sr_bigbuster_warn(c_red);
            if (t == 114)
                scr_sr_bigbuster(2, c_red);
            // purple: the axes ride the strings, and come back down them
            // short throws stop before the far left of the string; long ones sweep all of it
            var seq = [[1], [0], [2], [0, 2], [1], [2], [0, 1]];
            var spd1 = [-5.6, -5.6, -6.6, -5.6, -6.6, -5.6, -6.6];
            var k = (t - 150) / 24;
            if (t >= 150 && k == floor(k) && k < array_length(seq))
                scr_sr_laneaxes(seq[k], spd1[k]);
            break;
        case 2:
            // purple first: the same strings
            var seq2 = [[1], [0, 2], [1], [2]];
            var k2 = (t - 12) / 20;
            if (t >= 12 && k2 == floor(k2) && k2 < array_length(seq2))
                scr_sr_laneaxes(seq2[k2], -5.8);
            // ...then a green buster: Gerson's soul
            if (t == 96)
                scr_sr_bigbuster_warn(c_lime);
            if (t == 118)
                scr_sr_bigbuster(1, c_lime);
            break;
    }
}
