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
            dur = 520;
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
            dur = 500;
            scr_sr_soul(3);
            scr_sr_pose(obj_sr_ralsei_enemy, 1, 40);
            break;
        case 14:
            // Ralsei sings: notes ride the strings, warn before they jump, the yellow ones leave TP behind
            dur = 540;
            scr_sr_soul(2);
            scr_sr_pose(obj_sr_ralsei_enemy, 5, 500);
            break;
        case 15:
            // Titan Spawns. The soul shines; keep them in its light (hold Z to shine brighter) until they burn away
            dur = 900;
            boxsx = 2.6;
            boxsy = 2.4;
            scr_sr_soul(0);
            over.glow = 1;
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
                    if (sr_spawned < 5 && timer >= 20 && ((timer - 20) mod 36) == 0)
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
            dur = 500;
            boxsx = 2.5;
            boxsy = 2.3;
            scr_sr_soul(0);
            scr_sr_pose(obj_sr_ralsei_enemy, 1, 40);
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
            // ULT: the box takes the whole screen and everything else goes dark
            dur = 760;
            boxsx = 8.6;
            boxsy = 6.5;
            scr_sr_soul(0);
            scr_sr_pose(obj_sr_ralsei_enemy, 1, 60);
            scr_sr_pose(obj_sr_susie_enemy, 2, 45);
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
            // three circles of red busters, turning the other way each time; each peels off from the next side
            var rounds = [20, 150, 280];
            for (var q = 0; q < 3; q++)
            {
                if (t == rounds[q])
                {
                    var wsgn = (q == 1) ? 1 : -1;
                    var stg = (q == 2) ? 18 : 24;
                    var ws = (180 / stg) * wsgn;
                    for (var i9 = 0; i9 < 4; i9++)
                        scr_sr_gorbit(90 - (90 * i9 * wsgn), ws, stg * (i9 + 1), 100, 3, 8);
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
            // a carousel of rude busters round the box (three rows): solid when they swing across the front,
            // grey and harmless when they go round the back. Each wave turns the other way; then the rows turn
            // against each other. Between waves Susie throws busters onto the box that burst into an X.
            var waves10 = [[12, 1, 0], [180, -1, 1], [345, 1, 2]];
            for (var q10 = 0; q10 < 3; q10++)
            {
                if (t == waves10[q10][0])
                {
                    var dir10 = waves10[q10][1], kindw = waves10[q10][2];
                    var rows10 = [-46, 0, 46];
                    for (var ri = 0; ri < 3; ri++)
                    {
                        var rdir = dir10;
                        if (kindw == 2 && ri == 1)
                            rdir = -dir10;
                        var sp10 = scr_sr_spd((kindw == 2) ? 1.25 : 1.0);
                        for (var j10 = 0; j10 < 4; j10++)
                        {
                            var cb = scr_sr_bnew("carousel", obj_growtangle.x, obj_growtangle.y + rows10[ri]);
                            cb.cx = obj_growtangle.x;
                            cb.cy = obj_growtangle.y + rows10[ri];
                            cb.r = (scr_sr_box_r() - scr_sr_box_l()) * 0.62;
                            cb.w = sp10 * rdir;
                            // four to a row, evenly round the loop; on the second wave each row is a quarter-step
                            // behind the one above it, so the gaps run diagonally
                            cb.siner = (j10 * 31.4) + ((kindw == 1) ? (ri * 8) : 0) + 15.7;
                            cb.seed = 0;
                            cb.maxlife = 150;
                        }
                    }
                    snd_play(snd_rudebuster_swing);
                    snd_play_pitch(snd_bell, 0.6);
                    scr_sr_pose(obj_sr_susie_enemy, 2, 30);
                }
            }
            if (t == 95 || t == 140 || t == 262 || t == 305 || t == 420)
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
            // waves of fires on grid points: never two in one row or column, so there's always a safe point
            var waves13 = [[30, 1], [95, 2], [160, 2], [220, 3], [280, 2], [335, 3], [390, 3]];
            for (var q13 = 0; q13 < array_length(waves13); q13++)
            {
                if (t == waves13[q13][0])
                {
                    var n13 = waves13[q13][1];
                    var cols = [0, 1, 2, 3], rows = [0, 1, 2, 3];
                    for (var sh = 3; sh > 0; sh--)
                    {
                        var j1 = irandom(sh), tmp = cols[sh];
                        cols[sh] = cols[j1];
                        cols[j1] = tmp;
                        j1 = irandom(sh);
                        tmp = rows[sh];
                        rows[sh] = rows[j1];
                        rows[j1] = tmp;
                    }
                    var l13 = scr_sr_box_l(), r13 = scr_sr_box_r(), t13 = scr_sr_box_t(), b13 = scr_sr_box_b();
                    for (var i13 = 0; i13 < n13; i13++)
                    {
                        var gf = scr_sr_bnew("gridfire", l13 + (((r13 - l13) * (cols[i13] + 0.5)) / 4), t13 + (((b13 - t13) * (rows[i13] + 0.5)) / 4));
                        gf.fuse = scr_sr_wait((q13 < 3) ? 44 : 34);
                        gf.big = (q13 == 4);
                    }
                    scr_sr_pose(obj_sr_ralsei_enemy, 1, 40);
                    snd_play(snd_spellcast);
                }
            }
            break;
        case 14:
            // notes: one at a time at first, then two; a jumping note never lands on another note's string
            if (t >= 20 && t <= 430 && ((t - 20) mod scr_sr_wait(30)) == 0)
            {
                var two = (t > 200) && (irandom(2) > 0);
                var la = irandom(2), lb = (la + 1 + irandom(1)) mod 3;
                var nb = scr_sr_bnew("note", scr_sr_box_r() + 16, scr_sr_laney(la));
                nb.lane = la;
                nb.ly = nb.y;
                nb.spd = scr_sr_spd(3.1);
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
            break;
        case 15:
            // Ralsei's dark fire
            var gap15 = max(scr_sr_wait(34), scr_sr_wait(56) - floor(t / 60) * 3);
            if (t > 40 && (t mod gap15) == 0)
            {
                var df = scr_sr_bnew("dark", scr_sr_box_r() + 10, scr_sr_box_t() + 10 + random(scr_sr_box_b() - scr_sr_box_t() - 20));
                df.dir = point_direction(df.x, df.y, obj_heart.x + 10, obj_heart.y + 10);
                df.spd = scr_sr_spd(2.6);
                df.maxlife = 200;
                scr_sr_pose(obj_sr_ralsei_enemy, 1, 30);
            }
            // done once all five are burned away
            var dmn = noone;
            with (obj_darkshape_manager)
                dmn = id;
            if (dmn != noone && dmn.sr_spawned >= 5 && !instance_exists(obj_darkshape) && global.turntimer > 24)
                global.turntimer = 24;
            break;
        case 16:
        case 19:
            // a dark fire in the middle; every so often a ring of fire spins out of it, the gap shrinking each time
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
                ringgap = (atk == 19) ? 96 : 112;
                ringat = irandom(359);
                ringdir = 1;
            }
            if (atk == 19)
            {
                over.black = min(1, over.black + 0.05);
                if (i_ex(obj_heart))
                    obj_heart.depth = -30;
            }
            if (t == ringnext && t < (dur - 60))
            {
                ringat += irandom_range(-70, 70);
                ringdir = -ringdir;
                scr_sr_ring(obj_growtangle.x, obj_growtangle.y, (atk == 19) ? 40 : 30, ringat, ringgap, 14, (atk == 19) ? 1.5 : 1.3, ((atk == 19) ? 1.1 : 0.8) * ringdir, 0, 0);
                snd_play_pitch(snd_spellcast, 0.7);
                ringgap = max((atk == 19) ? 42 : 50, ringgap - 8);
                ringint = max((atk == 19) ? 26 : 34, ringint - 3);
                ringnext = t + scr_sr_wait(ringint);
                scr_sr_pose(obj_sr_ralsei_enemy, 1, 30);
            }
            // the ULT: Susie's busters sweep along the bottom, faster and faster: stay up
            if (atk == 19 && t > 60 && t < (dur - 40))
            {
                var bi = max(16, 44 - floor(t / 25));
                if ((t mod bi) == 0)
                {
                    var fromleft = (irandom(1) == 0);
                    var ln19 = scr_sr_bnew("line", fromleft ? (camerax() - 30) : (camerax() + 670), cameray() + 300 + random(150));
                    ln19.dir = fromleft ? 0 : 180;
                    ln19.spd = scr_sr_spd(5);
                    ln19.acc = 0.12;
                    ln19.maxlife = 150;
                    ln19.image_xscale = 0.8;
                    ln19.image_yscale = 0.8;
                    snd_play_pitch(snd_rudebuster_swing, 1.2);
                }
            }
            break;
        case 17:
            // the walls are burning
            if (t == 2)
            {
                var l17 = scr_sr_box_l(), r17 = scr_sr_box_r(), t17 = scr_sr_box_t(), b17 = scr_sr_box_b();
                var wl = [[l17, t17, r17 - l17, 7], [l17, b17 - 7, r17 - l17, 7], [l17, t17, 7, b17 - t17], [r17 - 7, t17, 7, b17 - t17]];
                for (var i17 = 0; i17 < 4; i17++)
                {
                    var wb = scr_sr_bnew("wall", wl[i17][0], wl[i17][1]);
                    wb.image_xscale = wl[i17][2];
                    wb.image_yscale = wl[i17][3];
                    wb.maxlife = dur + 10;
                    wb.active = 0;
                }
                snd_play(snd_spellcast);
            }
            over.walls = min(1, t / 20);
            with (obj_sr_b)
            {
                if (kind == "wall" && other.t > 20)
                    active = 1;
            }
            // dark fire thrown from the right
            if (t > 30 && t < (dur - 90) && (t mod scr_sr_wait(26)) == 0)
            {
                var d17 = scr_sr_bnew("dark", scr_sr_box_r() + 20, scr_sr_box_t() + 12 + random(scr_sr_box_b() - scr_sr_box_t() - 24));
                d17.dir = 180 + irandom_range(-12, 12);
                d17.spd = scr_sr_spd(3);
                d17.maxlife = 160;
            }
            // and spinning rings with a gap, rolling in from the right
            if (t == 60 || t == 160 || t == 260 || t == 340)
            {
                scr_sr_ring(scr_sr_box_r() + 50, scr_sr_box_t() + 30 + random(scr_sr_box_b() - scr_sr_box_t() - 60), 12, irandom(359), 70, 34, 0, 3 * (((t / 100) mod 2) ? 1 : -1), -scr_sr_spd(1.8), 0);
                scr_sr_pose(obj_sr_ralsei_enemy, 1, 30);
            }
            // at the end every flame bursts into a fast ring
            if (t == dur - 80)
            {
                snd_play(snd_explosion);
                with (obj_sr_b)
                {
                    if (kind == "dark" || kind == "ring")
                    {
                        for (var i = 0; i < 8; i++)
                        {
                            var s = scr_sr_bnew("spark", x, y);
                            s.dir = i * 45;
                            s.spd = 4.5;
                            s.acc = 0;
                            s.maxlife = 40;
                        }
                        instance_destroy();
                    }
                }
            }
            break;
        case 18:
            // after the barrage: a full circle of rude busters; block every one, then turn for the ones coming back
            if (t == 330)
            {
                for (var i18 = 0; i18 < 8; i18++)
                    scr_sr_gorbit(i18 * 45, 7.5, 12 * (i18 + 1), 100, 2, 8);
                scr_sr_pose(obj_sr_susie_enemy, 2, 30);
                snd_play(snd_rudebuster_swing);
            }
            if (t == 4 || t == 100 || t == 200)
                scr_sr_pose(obj_sr_susie_enemy, 2, 40);
            break;
    }
}
