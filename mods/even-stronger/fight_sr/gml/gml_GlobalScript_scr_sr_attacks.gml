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

// the lane (0-2) a purple axe or note rides: Chapter 5's strings are 56 apart round the middle of the box
function scr_sr_laney(_lane)
{
    var cy = (i_ex(obj_growtangle)) ? obj_growtangle.y : (cameray() + 170);
    with (obj_purplecontrols)
        cy = y;
    return cy + ((_lane - 1) * 56);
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
    gend = 0;
    g0 = 0;
    tend = 0;
    switch (atk)
    {
        case 1:
            dur = 420;
            break;
        case 2:
            dur = 470;
            tend = 130;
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
        case 5:
            // the rude buster: alone first, so you can watch it swing round after you block it
            dur = 360;
            scr_sr_soul(1);
            g0 = 20;
            scr_sr_g("r", 7, 45, 80, 2);
            scr_sr_g("u", 7, 45, 80, 2);
            scr_sr_g("l", 10, 40, 14, 0);
            scr_sr_g("d", 7, 45, 75, 2);
            // axes on the beat, busters off it
            scr_sr_g("u", 10, 40, 14, 0);
            scr_sr_g("r", 10, 40, 14, 0);
            scr_sr_g("l", 8, 45, 28, 2);
            scr_sr_g("d", 10, 40, 14, 0);
            scr_sr_g("u", 10, 40, 42, 2);
            scr_sr_g("r", 16, 30, 4, 0);
            scr_sr_g("r", 16, 30, 4, 0);
            scr_sr_g("r", 16, 30, 0, 0);
            break;
        case 6:
            // yellow axes: they fly past the sword and come back from behind
            dur = 380;
            scr_sr_soul(1);
            g0 = 20;
            scr_sr_g("u", 5, 60, 85, 1);
            scr_sr_g("r", 5, 60, 85, 1);
            scr_sr_g("u", 9, 40, 10, 0);
            scr_sr_g("u", 6, 60, 70, 1);
            // the yellow one from the left ends up on the right, right as a white one gets there too
            scr_sr_g("l", 8, 50, 0, 1);
            scr_sr_g("r", 8, 68, 60, 0);
            scr_sr_g("u", 8, 44, 14, 1);
            scr_sr_g("r", 8, 44, 14, 1);
            scr_sr_g("d", 8, 44, 14, 1);
            scr_sr_g("l", 8, 44, 40, 1);
            scr_sr_g("d", 16, 30, 0, 0);
            break;
        case 7:
            dur = 380;
            scr_sr_soul(1);
            g0 = 20;
            scr_sr_g("u", 7, 45, 30, 2);
            scr_sr_g("l", 6, 55, 40, 1);
            scr_sr_g("d", 7, 45, 24, 2);
            scr_sr_g("r", 10, 40, 12, 0);
            scr_sr_g("r", 7, 50, 40, 1);
            scr_sr_g("l", 8, 40, 26, 2);
            scr_sr_g("u", 8, 45, 10, 1);
            scr_sr_g("d", 8, 45, 50, 1);
            scr_sr_g("u", 14, 30, 7, 0);
            scr_sr_g("r", 14, 30, 7, 0);
            scr_sr_g("d", 14, 30, 7, 0);
            scr_sr_g("l", 14, 30, 0, 0);
            break;
        case 8:
            // eight ways now (Gerson's diagonal shield)
            dur = 420;
            scr_sr_soul(1);
            with (obj_sr_hoj)
                diagonal_enabled = 1;
            with (obj_spearblocker)
                diagonal_transform = 1;
            g0 = 30;
            scr_sr_g("ul", 9, 45, 12, 0);
            scr_sr_g("u", 9, 45, 12, 0);
            scr_sr_g("ur", 9, 45, 26, 0);
            scr_sr_g("dl", 9, 45, 12, 0);
            scr_sr_g("d", 9, 45, 12, 0);
            scr_sr_g("dr", 9, 45, 34, 0);
            scr_sr_g("ul", 6, 55, 44, 1);
            scr_sr_g("r", 10, 40, 10, 0);
            scr_sr_g("l", 10, 40, 30, 0);
            // a sweep: turn the sword all the way round
            scr_sr_g("u", 11, 38, 8, 0);
            scr_sr_g("ur", 11, 38, 8, 0);
            scr_sr_g("r", 11, 38, 8, 0);
            scr_sr_g("dr", 11, 38, 8, 0);
            scr_sr_g("d", 11, 38, 34, 0);
            scr_sr_g("ur", 7, 50, 0, 1);
            scr_sr_g("dl", 9, 48, 40, 0);
            scr_sr_g("dr", 14, 30, 6, 0);
            scr_sr_g("dl", 14, 30, 6, 0);
            scr_sr_g("ul", 14, 30, 6, 0);
            scr_sr_g("ur", 14, 30, 0, 0);
            break;
        case 9:
            // all busters: red ones circle the sword and peel off one by one (circles in tick),
            // then a zig-zag of small red busters, then a buster over the whole box and an axe from behind
            dur = 560;
            tend = 540;
            scr_sr_soul(1);
            g0 = 400;
            scr_sr_g("u", 12, 26, 9, 4);
            scr_sr_g("d", 12, 26, 9, 4);
            scr_sr_g("u", 12, 26, 9, 4);
            scr_sr_g("d", 12, 26, 13, 4);
            scr_sr_g("l", 12, 26, 9, 4);
            scr_sr_g("d", 12, 26, 9, 4);
            scr_sr_g("r", 12, 26, 13, 4);
            scr_sr_g("u", 12, 26, 6, 4);
            scr_sr_g("u", 12, 26, 6, 4);
            scr_sr_g("r", 12, 26, 0, 4);
            break;
        case 10:
            // red soul. Busters circle in (the carousel turns the other way each time), and Susie
            // throws busters onto the box that burst into an X
            dur = 560;
            boxsx = 2.4;
            boxsy = 2.4;
            scr_sr_soul(0);
            break;
        case 11:
            dur = 500;
            boxsx = 2.3;
            boxsy = 2.3;
            scr_sr_soul(0);
            break;
        case 12:
            // Gerson's shell, Susie's buster: it ends 80 frames after the slam (full_timer, set by the shell)
            dur = 1200;
            full_timer = 999;
            scr_sr_soul(0);
            break;
        case 13:
            // Ralsei: the pink fight's grid. Fires on the points, then they burst along their row and column
            dur = 520;
            scr_sr_soul(3);
            scr_sr_pose(obj_sr_ralsei_enemy, 1, 40);
            break;
        case 14:
            // Ralsei sings: notes ride the strings, warn before they jump, the yellow ones leave TP behind
            dur = 500;
            boxsx = 3.4;
            boxsy = 2.2;
            // the box is wide from the start (the purple soul reads its size when it's made)
            with (obj_growtangle)
            {
                image_xscale = other.boxsx;
                image_yscale = other.boxsy;
            }
            mus_volume(global.currentsong[1], 0.35, 20);
            scr_sr_soul(2);
            scr_sr_pose(obj_sr_ralsei_enemy, 5, 500);
            break;
        case 15:
            // Titan Spawns. The soul shines; keep them in its light (hold Z to shine brighter) until they burn away
            dur = 900;
            boxsx = 2.6;
            boxsy = 2.4;
            scr_sr_soul(0);
            booms = 0;
            scr_sr_pose(obj_sr_ralsei_enemy, 1, 40);
            // Chapter 4's Titan Spawn bullets: they chase the soul and burn away in its light
            var dm = instance_create(0, 0, obj_darkshape_manager);
            // what Chapter 4's bullet controller would have handed it (scr_bullet_inherit)
            dm.damage = global.monsterat[1] * 5;
            dm.target = mytarget;
            dm.grazepoints = 3;
            dm.timepoints = 0;
            dm.inv = 60;
            with (dm)
            {
                sr_spawned = 0;
                pattern_to_use = function()
                {
                    if (sr_spawned < 10 && timer >= 20 && ((timer - 20) mod 28) == 0)
                    {
                        if (sr_spawned == 0)
                            snd_play(snd_ominous);
                        var tdir = irandom(360);
                        var tdist = 150 + irandom(40);
                        scr_bullet_create(obj_growtangle.x + lengthdir_x(tdist, tdir), obj_growtangle.y + lengthdir_y(tdist, tdir), obj_darkshape);
                        sr_spawned++;
                    }
                };
            }
            with (obj_darkshape_light_aura)
                radius_goal = 56;
            break;
        case 16:
            dur = 620;
            boxsx = 2.7;
            boxsy = 2.7;
            scr_sr_soul(0);
            scr_sr_pose(obj_sr_ralsei_enemy, 1, 40);
            break;
        case 17:
            // the walls burn, and Ralsei does the Roaring Knight's star attack with fire: three volleys
            dur = 700;
            boxsx = 2.5;
            boxsy = 2.3;
            scr_sr_soul(0);
            v17t = -1;
            v17n = -1;
            v17state = 0;
            v17lerp = 0;
            v17hold = 0;
            v17made = 0;
            v17bt = 0;
            v17size = 0;
            v17spec = 0;
            v17full = 60;
            v17burst = 0;
            break;
        case 18:
            // Susie's back: a barrage of red busters, then a whole circle of rude ones (in tick)
            dur = 560;
            tend = 440;
            scr_sr_soul(1);
            with (obj_sr_hoj)
                diagonal_enabled = 1;
            with (obj_spearblocker)
                diagonal_transform = 1;
            g0 = 20;
            var dirs = ["u", "r", "d", "l", "ul", "ur", "dl", "dr"];
            var prev = -1, gap = 17;
            for (var i = 0; i < 14; i++)
            {
                var d = irandom(3);
                if (i >= 6)
                    d = irandom(7);
                if (d == prev)
                    d = (d + 1 + irandom(2)) mod ((i >= 6) ? 8 : 4);
                prev = d;
                scr_sr_g(dirs[d], 11, 28, gap, 3);
                gap = max(10, gap - 1);
            }
            break;
        case 19:
            // ULT: Ralsei's fire takes the whole screen. Walls of fire up both sides (Snowgrave's pillar, as fire), heat
            // raining down (Snowgrave's snow, as heat), and Titan Spawns crawling out of the fire, faster the longer
            // you last; at the end a crowd of them comes out and bursts, then Ralsei lets it all melt away
            dur = 820;
            // the battle box is the whole screen, its borders hidden: the screen's edges are the only edges, and the walls
            // of fire on either side are what you can't go through (they burn)
            boxsx = 640 / 75;
            boxsy = 480 / 75;
            scr_sr_soul(0);
            scr_sr_pose(obj_sr_ralsei_enemy, 1, 60);
            scr_sr_pose(obj_sr_susie_enemy, 2, 45);
            var dm19 = instance_create(0, 0, obj_darkshape_manager);
            dm19.damage = global.monsterat[1] * 5;
            dm19.target = mytarget;
            dm19.grazepoints = 3;
            dm19.timepoints = 0;
            dm19.inv = 60;
            with (dm19)
            {
                sr_spawned = 0;
                pattern_to_use = function()
                {
                };
            }
            with (obj_darkshape_light_aura)
                radius_goal = 56;
            unext = 60;
            ugap = 46;
            melt = 0;
            // the fire walls' burn zones (the solid part of each pillar)
            for (var wi = 0; wi < 2; wi++)
            {
                var ww19 = scr_sr_bnew("wall", camerax() + ((wi == 0) ? 0 : 536), cameray());
                ww19.image_xscale = 104 / 4;
                ww19.image_yscale = 480 / 4;
                ww19.maxlife = dur + 10;
                ww19.active = 0;
                ww19.side = 9;
            }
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
    // a green attack lasts until its last shot has landed (obj_sr_atk ends it early once they're all gone)
    if (g0 > 0)
        dur = max(dur, g0 + gend + 60);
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
        case 9:
            // three circles of red busters: each launches in order round the circle, the other way each time
            var rounds = [20, 150, 280];
            for (var q = 0; q < 3; q++)
            {
                if (t == rounds[q])
                {
                    var wsgn = (q == 1) ? 1 : -1;
                    // four red busters appear round the sword and stay put, then launch one after another
                    // in order round the circle (the way it goes flips each round, the last round is faster)
                    var stg = (q == 2) ? 18 : 24;
                    for (var i9 = 0; i9 < 4; i9++)
                        scr_sr_gorbit(90 - (90 * i9 * wsgn), 0, 20 + (stg * i9), 100, 3, 8);
                    scr_sr_pose(obj_sr_susie_enemy, 2, 30);
                    snd_play(snd_rudebuster_swing);
                }
            }
            // after the zig-zag: a rude buster over the whole box, and while you're blinded, an axe from behind
            if (t == 500)
                scr_sr_bigbuster_warn(c_white);
            if (t == 520)
            {
                var bb9 = scr_sr_bigbuster(1, -1);
            }
            if (t == 532)
                scr_sr_gbehind(13, 16, 0);
            break;
        case 10:
            // the soul is quicker here (6 instead of 4), to get round the ring in time
            with (obj_heart)
                wspeed = 6;
            // Susie's ring: busters fly in round the box, then one after another round the circle they blast
            // through the middle. Follow the circle behind them. Every ring turns the other way.
            //   [time, busters, fall-in, frames between, size]
            var rings10 = [[10, 8, 0.3, 6, 1], [120, 10, 0.35, 5, 1], [235, 10, 0.45, 4, 1], [345, 6, 2.4, 8, 1.5], [445, 6, 0.4, 6, 1]];
            for (var q10 = 0; q10 < 5; q10++)
            {
                if (t == rings10[q10][0])
                {
                    var rg = rings10[q10];
                    var sa = random(360);
                    scr_sr_bring(rg[1], rg[2], rg[3], q10 mod 2, rg[4], sa);
                    // the last one: a second ring at the same time, from the other side
                    if (q10 == 4)
                        scr_sr_bring(rg[1], rg[2], rg[3], q10 mod 2, rg[4], sa + 180 + (180 / rg[1]));
                    scr_sr_pose(obj_sr_susie_enemy, 2, 30);
                }
            }
            // between rings she throws one onto the box: it bursts into an X
            if (t == 92 || t == 205 || t == 318)
                scr_sr_throw(clamp(obj_heart.x + 10 + irandom_range(-30, 30), scr_sr_box_l() + 20, scr_sr_box_r() - 20), clamp(obj_heart.y + 10 + irandom_range(-30, 30), scr_sr_box_t() + 20, scr_sr_box_b() - 20), "x", 1);
            break;
        case 11:
            // bigger bursts, and busters thrown into the corners that split into three (squeeze between them)
            // three big busters at once, thrown fast: left, middle and right of the box, high and low alternating,
            // so the X's cross over each other but there's always room between them
            if (t == 30 || t == 125 || t == 215 || t == 300 || t == 385)
            {
                var bl11 = scr_sr_box_l(), bw11 = scr_sr_box_r() - scr_sr_box_l();
                var bt11 = scr_sr_box_t(), bh11 = scr_sr_box_b() - scr_sr_box_t();
                var hi11 = irandom(1);
                for (var k11 = 0; k11 < 3; k11++)
                {
                    var up11 = ((k11 + hi11) mod 2) == 0;
                    scr_sr_throw(bl11 + (bw11 * (0.18 + (k11 * 0.32))), bt11 + (bh11 * (up11 ? 0.28 : 0.72)) + irandom_range(-8, 8), "x", 2.1, 20);
                }
            }
            if (t == 80 || t == 170 || t == 255 || t == 340)
            {
                var cnr = irandom(3);
                var cxx = (cnr == 0 || cnr == 2) ? (scr_sr_box_l() + 8) : (scr_sr_box_r() - 8);
                var cyy = (cnr < 2) ? (scr_sr_box_t() + 8) : (scr_sr_box_b() - 8);
                scr_sr_throw(cxx, cyy, "corner3", 1);
            }
            break;
        case 12:
            // Susie throws her buster like Gerson kicks his shell; it bounces off the walls, and every time it
            // flies out a side she pops up there and bats it back in (seven times), then slams it down
            if (t == 10)
            {
                scr_sr_pose(obj_sr_susie_enemy, 2, 30);
                snd_play(snd_boost);
            }
            if (t == 32)
            {
                snd_play(snd_rudebuster_swing);
                var sx12 = obj_sr_susie_enemy.x + 10, sy12 = obj_sr_susie_enemy.y + 40;
                var pb = instance_create(sx12, sy12, obj_gerson_shell_pinball);
                with (pb)
                {
                    scr_bullet_init();
                    direction = point_direction(x, y, obj_heart.x + 10, obj_heart.y + 10);
                    speed = scr_sr_spd(12);
                    sprite_index = spr_rudebuster_beam;
                    image_xscale = 1.1;
                    image_yscale = 1.1;
                    active = 1;
                    target = other.mytarget;
                    damage = global.monsterat[0] * 5;
                    grazed = 0;
                    grazepoints = 2.5;
                    timepoints = 0;
                    destroyonhit = false;
                }
            }
            // after the slam: purple, then the turn ends
            if (full_timer < 999)
            {
                full_timer--;
                if (full_timer == 46)
                    scr_sr_bigbuster_warn(make_color_rgb(213, 53, 217));
                if (full_timer == 24)
                    scr_sr_bigbuster(2, make_color_rgb(213, 53, 217));
                if (full_timer <= 2 && global.turntimer > 1)
                    global.turntimer = 1;
            }
            break;
        case 13:
            // Ralsei lobs fire onto the grid like Pink's bombs: while it's in the air, the point it'll land on and
            // the whole row and column it'll burn flash. It lands, flickers, and the fire shoots along both lines.
            // Each one lands a step or two from the last one, and they come faster and faster.
            if (t >= 20 && t <= (dur - 80))
            {
                btimer13++;
                if (btimer13 >= gap13)
                {
                    btimer13 = 0;
                    var pcx = obj_growtangle.x, pcy = obj_growtangle.y;
                    with (obj_purplecontrols)
                    {
                        pcx = x;
                        pcy = y;
                    }
                    var gf = scr_sr_bnew("gridfire", obj_sr_ralsei_enemy.x + 20, obj_sr_ralsei_enemy.y + 30);
                    gf.x0 = gf.x;
                    gf.y0 = gf.y;
                    gf.tx = pcx + ((gx13 - 1.5) * 40);
                    gf.ty = pcy + ((gy13 - 1.5) * 40);
                    gf.tt = 23;
                    gf.fuse = 10;
                    gf.big = 0;
                    scr_sr_pose(obj_sr_ralsei_enemy, 1, 20);
                    snd_play(snd_whip_throw_only);
                    var ox = gx13, oy = gy13;
                    repeat (10)
                    {
                        gx13 = (ox + choose(-2, -1, 1, 2) + 4) mod 4;
                        gy13 = (oy + irandom_range(-1, 1) + 4) mod 4;
                        if (irandom(1) == 0)
                        {
                            gx13 = (ox + irandom_range(-1, 1) + 4) mod 4;
                            gy13 = (oy + choose(-2, -1, 1, 2) + 4) mod 4;
                        }
                        if (gx13 != ox || gy13 != oy)
                            break;
                    }
                    // Pink's cadence: 35, 25, 25, 18, 18, 11, 11, 8, 6, 6, 6 frames apart, then a long breath (99)
                    var cad = [35, 25, 25, 18, 18, 11, 11, 8, 6, 6, 6, 99];
                    gap13 = scr_sr_wait(cad[ph13 mod 12]);
                    ph13++;
                }
            }
            break;
        case 14:
            // Ralsei sings THE WORLD REVOLVING: every note of the song is sung on its beat, and every note of
            // the lead flies at you down a string (one of them jumps to another string, warned first)
            var song = scr_sr_songnotes();
            for (var si = 0; si < array_length(song); si++)
            {
                if ((t - 20) == song[si][0])
                {
                    scr_sr_sing(song[si][1]);
                    if (song[si][2] == 1)
                    {
                        var two = (song[si][0] > 220) && (irandom(2) == 0);
                        var la = irandom(2), lb = (la + 1 + irandom(1)) mod 3;
                        var nb = scr_sr_bnew("note", scr_sr_box_r() + 16, scr_sr_laney(la));
                        nb.lane = la;
                        nb.ly = nb.y;
                        nb.spd = scr_sr_spd(6.4);
                        nb.trail = (irandom(3) == 0);
                        if (irandom(1) == 0)
                        {
                            nb.jumpat = scr_sr_box_l() + 30 + irandom(scr_sr_box_r() - scr_sr_box_l() - 60);
                            nb.tolane = two ? (3 - la - lb) : ((la + 1 + irandom(1)) mod 3);
                        }
                        if (two)
                        {
                            var nb2 = scr_sr_bnew("note", scr_sr_box_r() + 16, scr_sr_laney(lb));
                            nb2.lane = lb;
                            nb2.ly = nb2.y;
                            nb2.spd = nb.spd;
                        }
                    }
                }
            }
            break;
        case 15:
            // the Titan Spawns are bigger here, breathe fire at the soul (they glow first), and now and then one swells
            // up and bursts into a ring of fire (never one right next to the soul, at most four a turn)
            scr_sr_dsupdate(mytarget);
            if (t > 90 && booms < 4 && (t mod 95) == 0)
            {
                var pick = noone;
                with (obj_darkshape)
                {
                    if (pick == noone && active && light < 0.3 && sr_boom == 0 && point_distance(x, y, obj_heart.x + 10, obj_heart.y + 10) > 80)
                        pick = id;
                }
                if (pick != noone)
                {
                    pick.sr_boom = 1;
                    pick.sr_warm = 0;
                    booms++;
                    snd_play_pitch(snd_chargeshot_charge, 1.2);
                }
            }
            // done once all ten are gone
            var dmn = noone;
            with (obj_darkshape_manager)
                dmn = id;
            if (dmn != noone && dmn.sr_spawned >= 10 && !instance_exists(obj_darkshape) && global.turntimer > 24)
                global.turntimer = 24;
            break;
        case 16:
            // a dark fire in the middle; every so often a ring of fire spins out of it: evenly spaced flames with short
            // gaps between them to slip through (wider the further out it gets), a few more flames each time
            if (t == 2)
            {
                // the soul starts clear of the fire in the middle
                if (i_ex(obj_heart))
                {
                    obj_heart.x = obj_growtangle.x - 10;
                    obj_heart.y = obj_growtangle.y - 10 + ((atk == 19) ? -110 : 70);
                }
                var core = scr_sr_bnew("dark", obj_growtangle.x, obj_growtangle.y);
                core.spd = 0;
                core.image_xscale = (atk == 19) ? 0.9 : 0.7;
                core.image_yscale = core.image_xscale;
                core.maxlife = dur + 10;
                ringnext = 40;
                ringint = (atk == 19) ? 52 : 64;
                ringn = (atk == 19) ? 12 : 11;
                ringat = irandom(359);
                ringdir = 1;
            }
            if (t == ringnext && t < (dur - 60))
            {
                ringat += irandom_range(-70, 70);
                ringdir = -ringdir;
                scr_sr_ring(obj_growtangle.x, obj_growtangle.y, ringn, 0, 0, 14, (atk == 19) ? 1.5 : 1.3, ((atk == 19) ? 1.1 : 0.8) * ringdir, 0, 0, ringat);
                snd_play_pitch(snd_spellcast, 0.7);
                ringn = min((atk == 19) ? 16 : 14, ringn + 1);
                ringint = max((atk == 19) ? 26 : 34, ringint - 3);
                ringnext = t + scr_sr_wait(ringint);
                scr_sr_pose(obj_sr_ralsei_enemy, 1, 30);
            }
            break;
        case 19:
            // the box is the whole screen and you don't see it
            with (obj_growtangle)
            {
                x = lerp(x, camerax() + 320, 0.25);
                y = lerp(y, cameray() + 240, 0.25);
                visible = (other.melt && other.t > 760);
            }
            var won19 = (t > 30 && !melt);
            with (obj_sr_b)
            {
                if (kind == "wall" && side == 9)
                    active = won19;
            }
            if (i_ex(obj_heart))
            {
                obj_heart.depth = -30;
                if (t == 6)
                {
                    obj_heart.x = camerax() + 310;
                    obj_heart.y = cameray() + 220;
                }
            }
            if (!melt)
            {
                over.black = min(0.9, over.black + 0.05);
                over.ult = min(1, over.ult + 0.04);
            }
            // the walls of fire: Snowgrave's pillar, three columns of it up each side of the screen
            if (t >= 4 && (!melt || (t mod 2) == 0) && t < (dur - 30))
            {
                var cols = [20, 62, 104, 536, 578, 620];
                var cy0 = [560, 600, 520, 520, 600, 560];
                for (var ci = 0; ci < 6; ci++)
                {
                    var fl = scr_sr_bnew("fflake", camerax() + cols[ci], cameray() + cy0[ci]);
                    fl.gravity = melt ? 0.5 : -2;
                    fl.vspeed = sin(t / 2) * 0.5;
                    if (melt)
                        fl.y = cameray() - 20 - random(60);
                    fl.siner = t / 2;
                    fl.fframe = ((ci + t) mod 2) * 3;
                    fl.melt = melt;
                }
            }
            if (t == 4)
                snd_play_pitch(snd_snowgrave, 0.6);
            // Titan Spawns crawl out of the fire on either side, more and more often
            if (t >= unext && t < 540)
            {
                var side19 = irandom(1);
                var sy19 = cameray() + 50 + random(380);
                with (obj_darkshape_manager)
                {
                    scr_bullet_create(camerax() + (side19 ? 605 : 35), sy19, obj_darkshape);
                    sr_spawned++;
                }
                unext = t + max(scr_sr_wait(16), ugap);
                ugap -= 2;
            }
            // they're huge here (2.6x) but slow: slower than normal at first, picking up the longer you last
            var fast19 = 0.6 + min(0.65, t / 450);
            // inside the fire they're behind it (you only see them once they come out), and they burn the whole time
            with (obj_darkshape)
            {
                if (!variable_instance_exists(id, "sr_scale"))
                {
                    sr_scale = 2.6;
                    image_xscale = sr_scale;
                    image_yscale = sr_scale;
                    pushback_radius = 42 * sr_scale;
                }
                speed_max_multiplier = fast19;
                var infire = (x < (camerax() + 85) || x > (camerax() + 555));
                depth = infire ? -20 : -25;
                sr_burning = 1;
                if (!infire && (other.t mod 3) == 0)
                    scr_sr_dsember(x, y, 1);
                // and when the light finishes one, it goes up in embers
                if (light >= 0.97 && !variable_instance_exists(id, "sr_embered"))
                {
                    sr_embered = 1;
                    scr_sr_dsember(x, y, 12);
                    snd_play_pitch(snd_rocket, 1.8);
                }
            }
            scr_sr_dsupdate(mytarget);
            // the end of it: a crowd of them comes out of the walls and they go off one after another
            if (t == 560)
            {
                snd_play_pitch(snd_chargeshot_charge, 0.9);
                for (var fi = 0; fi < 8; fi++)
                {
                    var fy19 = cameray() + 70 + ((fi div 2) * 110);
                    var fx19 = camerax() + (((fi mod 2) == 0) ? 118 : 522);
                    with (obj_darkshape_manager)
                    {
                        var nb19 = scr_bullet_create(fx19, fy19, obj_darkshape);
                        nb19.sr_boomat = 600 + (fi * 12);
                    }
                }
            }
            with (obj_darkshape)
            {
                if (variable_instance_exists(id, "sr_boomat") && variable_instance_exists(id, "sr_boom") && sr_boom == 0 && other.t >= sr_boomat)
                {
                    sr_boom = 1;
                    sr_warm = 0;
                }
            }
            // Ralsei lets it melt: the walls drip down and go out, the heat stops, the dark lifts
            if (t == 720)
            {
                melt = 1;
                boxsx = 2.6;
                boxsy = 2.4;
                snd_play_pitch(snd_snowgrave, 0.4);
                scr_sr_pose(obj_sr_ralsei_enemy, 1, 60);
            }
            if (melt)
            {
                over.ult = max(0, over.ult - 0.02);
                over.black = max(0, over.black - 0.015);
                with (obj_darkshape)
                {
                    if (!variable_instance_exists(id, "sr_boomat"))
                        light = min(1, light + 0.05);
                }
            }
            break;
        case 17:
            // the walls are burning: flames lick in from every side (drawn by obj_sr_over), and only the last few
            // pixels against a wall burn you, where the flames are solid
            if (t == 2)
            {
                for (var i17 = 0; i17 < 4; i17++)
                {
                    var wb = scr_sr_bnew("wall", x, y);
                    wb.side = i17;
                    wb.maxlife = dur + 10;
                    wb.active = 0;
                }
                snd_play(snd_spellcast);
            }
            over.walls = min(1, t / 20);
            // the strips follow the box (it's still growing in when they're made). The soul's hitbox stops 6.75 /
            // 6.25 / 4.75 / 4.25 px short of the left / top / right / bottom edge of this box: each strip reaches
            // 3px past that, so it only burns while you're pressed against the wall
            var l17 = scr_sr_box_l(), r17 = scr_sr_box_r(), t17 = scr_sr_box_t(), b17 = scr_sr_box_b();
            var wl = [[l17, t17, r17 - l17, 9], [l17, b17 - 7, r17 - l17, 7], [l17, t17, 10, b17 - t17], [r17 - 8, t17, 8, b17 - t17]];
            var on17 = t > 24;
            with (obj_sr_b)
            {
                if (kind == "wall")
                {
                    x = wl[side][0];
                    y = wl[side][1];
                    image_xscale = wl[side][2] / 4;
                    image_yscale = wl[side][3] / 4;
                    active = on17;
                }
            }
            // a volley: Ralsei raises his hand, a line of fire flickers across the screen, then it opens into a band of fire
            // as tall as the box and fire stars pour through it growing; it shuts, the stars brake, float up and burst
            var vstarts = [16, 236, 456];
            for (var vi = 0; vi < 3; vi++)
            {
                if (t == vstarts[vi])
                {
                    v17n = vi;
                    v17t = t;
                    v17state = 0;
                    v17lerp = 0;
                    v17hold = 0;
                    v17made = 0;
                    v17bt = 0;
                    var fulls = [60, 72, 66];
                    v17full = fulls[vi];
                    v17burst = (vi == 2 || (vi == 1 && global.sr_hard)) ? 1 : 0;
                    scr_sr_pose(obj_sr_ralsei_enemy, 6, 400);
                    // not out of his hand: a band of fire straight across the whole screen, as tall as the box
                    over.cn_on = 1;
                    over.cn_x = camerax() + 660;
                    over.cn_y = obj_growtangle.y;
                    over.cn_dir = 180;
                    over.cn_ang = 0;
                    over.cn_warn = 0;
                    v17full *= (scr_sr_box_b() - scr_sr_box_t()) / 60;
                    snd_play_pitch(snd_spellcast, 0.7);
                    snd_play_pitch(snd_chargeshot_charge, 0.7);
                }
            }
            if (v17t >= 0)
            {
                var vt = t - v17t;
                if (v17state == 0)
                {
                    over.cn_warn = vt;
                    if (vt >= 30)
                    {
                        over.cn_warn = -1;
                        v17state = 1;
                        snd_play_pitch(snd_rocket_long, 0.6);
                    }
                }
                else if (v17state == 1)
                {
                    // the band opens (fast, then settling), then holds
                    v17lerp = min(1, v17lerp + 0.025);
                    over.cn_ang = v17full * (1 - power(1 - v17lerp, 6));
                    if (v17lerp >= 1)
                        v17hold++;
                    // a star every 4 frames: sizes and angles spread out so they cover the cone, the big slow ones
                    // and the small fast ones mixed; a small fast one never comes straight at the soul
                    v17bt++;
                    if ((v17made == 0 && v17bt >= 14) || (v17made > 0 && v17bt >= scr_sr_wait(5)))
                    {
                        if (v17made == 0)
                        {
                            v17size = random_range(0.5, 1);
                            v17spec = random_range(-0.5, 0.5);
                        }
                        else
                        {
                            v17spec = ((v17spec + 1 + (sin(random(1)) * 0.3)) mod 1) - 0.5;
                            v17size = (v17size + 0.5 + (sin(v17made) * 0.5)) mod 1;
                        }
                        var sy = over.cn_y + (v17spec * over.cn_ang);
                        // there's always a way through: a lane that drifts slowly up and down the band stays clear
                        var lane17 = over.cn_y + (sin(t / 40) * over.cn_ang * 0.3);
                        if (abs(sy - lane17) < 22)
                            sy = lane17 + ((sy < lane17) ? -22 : 22) - (sy - lane17) * 0.3;
                        if (v17size <= 0.1 && i_ex(obj_heart) && abs(sy - (obj_heart.y + 10)) < 16)
                            sy = clamp(sy + ((sy < (obj_heart.y + 10)) ? -20 : 20), over.cn_y - (over.cn_ang / 2), over.cn_y + (over.cn_ang / 2));
                        var st = scr_sr_bnew("fstar", over.cn_x, sy);
                        st.dir = 180 + random_range(-3, 3);
                        st.spd = scr_sr_spd(lerp(10, 5, v17size));
                        st.burst = v17burst;
                        st.order = v17made;
                        var ss = snd_play_pitch(snd_stardrop, 0.5);
                        snd_volume(ss, 0.5, 0);
                        v17made++;
                        v17bt = 0;
                    }
                    if (v17hold >= 40)
                    {
                        // the band shuts: every star still out there brakes; they go off two at a time, the farthest from
                        // Ralsei first, working back toward him
                        v17state = 2;
                        var ox17 = over.cn_x, oy17 = over.cn_y;
                        with (obj_sr_b)
                        {
                            if (kind == "fstar" && phase == 0)
                            {
                                phase = 1;
                                ctimer = 1;
                            }
                        }
                        with (obj_sr_b)
                        {
                            if (kind == "fstar" && phase == 1 && ctimer == 1)
                            {
                                var me17 = point_distance(x, y, ox17, oy17), rank17 = 0;
                                with (obj_sr_b)
                                {
                                    if (kind == "fstar" && phase == 1 && ctimer == 1 && point_distance(x, y, ox17, oy17) > me17)
                                        rank17++;
                                }
                                rnk = rank17;
                            }
                        }
                        with (obj_sr_b)
                        {
                            if (kind == "fstar" && phase == 1 && ctimer == 1)
                            {
                                ctimer = -(rnk div 2) * 8;
                                loud = ((rnk mod 2) == 0);
                            }
                        }
                        snd_play_pitch(snd_explosion_firework, 0.6);
                        scr_sr_pose(obj_sr_ralsei_enemy, 6, 12);
                    }
                }
                else if (v17state == 2)
                {
                    v17lerp = max(0, v17lerp - 0.1);
                    over.cn_ang = v17full * power(v17lerp, 6);
                    if (v17lerp <= 0)
                    {
                        over.cn_on = 0;
                        v17state = 3;
                        v17t = -1;
                    }
                }
            }
            break;
        case 18:
            // after the barrage: a full circle of rude busters; block every one, then turn for the ones coming back
            if (t == 330)
            {
                for (var i18 = 0; i18 < 8; i18++)
                    scr_sr_gorbit(i18 * 45, 0, 20 + (12 * i18), 100, 2, 8);
                scr_sr_pose(obj_sr_susie_enemy, 2, 30);
                snd_play(snd_rudebuster_swing);
            }
            if (t == 4 || t == 100 || t == 200)
                scr_sr_pose(obj_sr_susie_enemy, 2, 40);
            break;
    }
}
