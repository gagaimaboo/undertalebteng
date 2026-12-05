// Susie & Ralsei: obj_sr_b, every red/purple-soul bullet that isn't a plain axe. kind picks the behaviour.
//   "orbit"   rude buster circling a point (cx, cy) at radius r, angle a, turning w deg/frame, r changing by dr
//   "throw"   a buster Susie throws onto the box: arcs to (tx, ty), then bursts (sub: "x", "corner3")
//   "spark"   a small flame flying out (dir, spd, acc); burn = gives Burnt
//   "line"    a big rude buster flying straight (dir, spd)
//   "bouncer" a buster bouncing off the box walls, stretching on each bounce, leaving fire behind
//   "fire"    a flame that stays where it is for a while
//   "dark"    Ralsei's dark fire (the Roaring Knight's), flying (dir, spd), turn = homing per frame
//   "ring"    one flame of a ring: centre (cx, cy) moving (cvx, cvy), radius r growing by dr, turning w
//   "note"    Ralsei's song: rides a purple lane, sometimes jumps to another (warned first), trail = drops TP
//   "pellet"  yellow TP pellet: touch it for 3% TP
//   "spawn"   a little Titan Spawn: drifts at the soul, burns away in its light
//   "gridfire" a fire set on a point of the purple grid: it ignites, then bursts along its row and column
//   "wall"    an invisible strip along a burning wall (attack 17)
//   "fstar"   Ralsei's fire star (attack 17), moving the way the Roaring Knight's stars do: flies out of his beam
//             growing, brakes when the beam shuts, drifts back while it heats up, then bursts into shards
//   "fember"  an ember out of a bursting fire star: thrown up like a firework spark, falls in an arc, fizzles
//             out on the floor of the box
//   "fpin"    one flame of a fire pinwheel: spins round where its star burst, then flies off along its spin
//   "faft"    a harmless afterimage / flash of any sprite

function scr_sr_bnew(_kind, _x, _y)
{
    var b = instance_create(_x, _y, obj_sr_b);
    b.kind = _kind;
    b.target = (variable_instance_exists(id, "mytarget")) ? mytarget : 0;
    b.damage = global.monsterat[(global.sr_phase == 1) ? 1 : 0] * 5;
    switch (_kind)
    {
        case "spade":
        case "carousel":
        case "orbit":
        case "line":
        case "bouncer":
            b.sprite_index = spr_rudebuster_beam;
            b.image_xscale = 0.6;
            b.image_yscale = 0.6;
            break;
        case "throw":
            b.sprite_index = spr_rudebuster_beam;
            b.active = 0;
            break;
        case "spark":
            b.sprite_index = spr_toriel_flame;
            break;
        case "fire":
        case "gridfire":
            b.sprite_index = spr_incense_fire_bullet;
            b.image_xscale = 0.8;
            b.image_yscale = 0.8;
            break;
        case "trail":
            b.sprite_index = spr_rudebuster_beam;
            b.image_xscale = 0.8;
            b.image_yscale = 0.8;
            break;
        case "wisp":
        case "dark":
        case "ring":
            b.sprite_index = spr_roaring_fire2;
            b.image_xscale = 0.32;
            b.image_yscale = 0.32;
            break;
        case "note":
            // a real music note: Chapter 2's beamed eighths, or Chapter 5's single eighth
            b.sprite_index = choose(spr_musical_notes, spr_blue_note);
            b.image_xscale = 1;
            b.image_yscale = 1;
            break;
        case "pellet":
            b.sprite_index = spr_toriel_flame;
            b.active = 0;
            break;
        case "spawn":
            b.sprite_index = spr_titan_spawn_idle;
            b.image_xscale = 0.5;
            b.image_yscale = 0.5;
            break;
        case "wall":
            // spr_pixel_white is 4x4: callers give the strip's size in pixels, so scale by a quarter
            b.sprite_index = spr_pixel_white;
            b.visible = 0;
            b.grazepoints = 0;
            break;
        case "fstar":
            b.sprite_index = spr_pixel_white;
            b.mask_index = scr_sr_art("sr_fmask", 1, 8, 8);
            b.sc = 0;
            b.grow = 0.02;
            b.ctimer = 0;
            b.vb = 0;
            b.loud = 1;
            b.burst = 0;
            b.flash3 = 0;
            b.eplan = -1;
            b.bx = _x;
            b.by = _y;
            b.rot = random(360);
            b.spin = choose(-1, 1) * (3 + random(3));
            b.rise = 0;
            b.image_xscale = 0.25;
            b.image_yscale = 0.25;
            break;
        case "fember":
        case "fpin":
            b.sprite_index = spr_pixel_white;
            b.mask_index = scr_sr_art("sr_fmask", 1, 8, 8);
            b.image_xscale = 7 / 16;
            b.image_yscale = 7 / 16;
            b.grav = 0.155;
            b.vis = 0;
            b.fling = 30;
            b.flung = 0;
            break;
        case "fflake":
            // a flame of the ult's fire walls: Chapter 2's Snowgrave snowflake, made of fire
            b.active = 0;
            b.siner = 0;
            b.fframe = 0;
            b.fsz = 2;
            b.melt = 0;
            break;
        case "faft":
            b.active = 0;
            b.spr = spr_pixel_white;
            b.fr = 0;
            b.xs = 1;
            b.ys = 1;
            b.ang = 0;
            b.col = c_white;
            b.fade = 0.1;
            b.grow2 = 0;
            b.addb = 0;
            break;
    }
    return b;
}

function scr_sr_b_step()
{
    life++;
    switch (kind)
    {
        case "blast":
            // one piece of a burst line: hurts for its first 6 frames, then flickers out
            active = life < 6;
            image_alpha = (life < 6) ? 1 : max(0, 1 - ((life - 6) / 5));
            if (life > 11)
                instance_destroy();
            break;
        case "spade":
            // a rude buster in Susie's ring: flies in and settles round the box (grey, pointing in), then on its
            // turn it flashes white, pulls back, and blasts straight through the middle, leaving the buster trail
            if (phase == 0)
            {
                active = false;
                var sp0 = 26 * power(0.87, life);
                x += lengthdir_x(sp0, dir);
                y += lengthdir_y(sp0, dir);
                image_alpha = min(1, life / 10);
                if (life >= 15)
                    phase = 1;
            }
            else if (phase == 1)
            {
                active = false;
                if (life >= firet)
                {
                    phase = 2;
                    spd = -3.4;
                    snd_play_pitch(snd_rudebuster_swing, 1.5 + random(0.15));
                }
            }
            else
            {
                active = true;
                spd += g;
                x += lengthdir_x(spd, dir);
                y += lengthdir_y(spd, dir);
                if (spd > 1)
                {
                    var af2 = scr_sr_bnew("aft", x, y);
                    af2.sprite_index = spr_rudebuster_beam;
                    af2.image_index = 4;
                    af2.image_xscale = image_xscale;
                    af2.image_yscale = image_yscale * 0.9;
                    af2.ys0 = af2.image_yscale;
                    af2.image_angle = dir;
                    af2.image_alpha = 0.8;
                }
                if (life > (firet + 90) || point_distance(x, y, cx, cy) > 420)
                    instance_destroy();
            }
            image_angle = dir;
            break;
        case "aft":
            // obj_rudebuster_bolt's afterimages: 0.1 thinner a frame (at its scale of 2), animating at half speed
            active = 0;
            image_index += 0.5;
            image_yscale -= ys0 / 17;
            image_alpha -= 0.035;
            if (image_yscale <= (ys0 * 0.06) || image_alpha <= 0)
                instance_destroy();
            break;
        case "trail":
            // an afterimage of Susie's buster: hurts while it's bright, fades out
            image_alpha = 1 - (life / maxlife);
            active = life < (maxlife - 6);
            image_angle = dir;
            if (life >= maxlife)
                instance_destroy();
            break;
        case "wisp":
            // Ralsei's fire out of the slam: it flies up with the burst, stops dead at the top and hangs there,
            // flickering, then one by one each turns on the soul and swoops at it, curving as it comes
            image_xscale = 0.36;
            image_yscale = 0.36;
            if (phase == 0)
            {
                active = false;
                if (vspeed >= 0 || life > 40)
                {
                    phase = 1;
                    speed = 0;
                    gravity = 0;
                    hold = 14 + (order * 7);
                    hx0 = x;
                    hy0 = y;
                }
            }
            else if (phase == 1)
            {
                active = false;
                hold--;
                x = hx0 + (sin((life + order) / 3) * 2);
                y = hy0 + (cos(life / 5) * 3);
                if (hold <= 0 && i_ex(obj_heart))
                {
                    phase = 2;
                    dir = point_direction(x, y, obj_heart.x + 10, obj_heart.y + 10) + (((order mod 2) == 0) ? 40 : -40);
                    spd = 1;
                    snd_play_pitch(snd_spellcast, 1.4);
                }
            }
            else
            {
                active = true;
                spd = min(spd + 0.45, scr_sr_spd(7.5));
                if (i_ex(obj_heart) && life < (maxlife - 20))
                {
                    var want2 = point_direction(x, y, obj_heart.x + 10, obj_heart.y + 10);
                    dir += clamp(angle_difference(want2, dir), -4, 4);
                }
                x += lengthdir_x(spd, dir);
                y += lengthdir_y(spd, dir);
                if (life > 200 || y > (cameray() + 500) || x < (camerax() - 60) || x > (camerax() + 700))
                    instance_destroy();
            }
            break;
        case "carousel":
            // a rude buster riding round a carousel around the box: it swings across the front (solid, over the
            // box), turns at the edge (squashing as it comes round), and passes back behind it (grey, harmless)
            siner += w;
            var th = siner / 20;
            x = cx - (sin(th) * r);
            y = cy + (sin((life + seed) / 12) * 6);
            front = (cos(th) * sign(w)) < 0;
            var turn2 = (sin(th) - sin((siner - w) / 20)) * 50;
            cxs = clamp(turn2, -1, 1);
            image_alpha = min(1, life / 20);
            if (life > maxlife)
                image_alpha = max(0, 1 - ((life - maxlife) / 15));
            active = front && image_alpha >= 1;
            depth = front ? -22 : 5;
            image_xscale = 0.55 * cxs;
            if (life > (maxlife + 15))
                instance_destroy();
            break;
        case "orbit":
            a += w;
            r += dr;
            x = cx + lengthdir_x(r, a);
            y = cy + lengthdir_y(r, a);
            image_angle = a + ((w > 0) ? 90 : -90);
            if (r < 4 || life > maxlife)
                instance_destroy();
            break;
        case "throw":
            var k = min(1, life / tt);
            x = lerp(x0, tx, k);
            y = lerp(y0, ty, k) - (sin(k * pi) * h);
            image_angle += 24;
            if (k >= 1)
            {
                scr_sr_burst(sub, tx, ty, sc);
                instance_destroy();
            }
            break;
        case "spark":
            spd += acc;
            x += lengthdir_x(spd, dir);
            y += lengthdir_y(spd, dir);
            image_angle = pointy ? dir : (dir - 90);
            if (pointy && (life mod 3) == 0 && instance_number(obj_sr_b) < 320)
            {
                // a trail of heat behind a flame, and now and then an ember drifting off it (fewer when the screen's full)
                var ht = scr_sr_bnew("faft", x - lengthdir_x(6, dir), y - lengthdir_y(6, dir));
                ht.spr = scr_sr_art("sr_fshard", 2, 8, 4);
                ht.fr = 1;
                ht.xs = 1.5;
                ht.ys = 1.1;
                ht.ang = dir;
                ht.col = merge_color(c_orange, c_red, 0.5);
                ht.addb = 1;
                ht.image_alpha = 0.45;
                ht.fade = 0.07;
                ht.grow2 = -0.04;
                if (irandom(2) == 0 && instance_number(obj_sr_b) < 200)
                {
                    var em = scr_sr_bnew("faft", x + random_range(-4, 4), y + random_range(-4, 4));
                    em.spr = scr_sr_art("sr_fshard", 2, 8, 4);
                    em.fr = 0;
                    em.xs = 0.35;
                    em.ys = 0.35;
                    em.ang = 90;
                    em.dir = 90 + random_range(-30, 30);
                    em.spd = 0.6 + random(0.8);
                    em.fade = 0.04;
                }
            }
            if (life > maxlife)
            {
                image_alpha -= 0.1;
                if (image_alpha <= 0)
                    instance_destroy();
            }
            break;
        case "line":
            spd += acc;
            x += lengthdir_x(spd, dir);
            y += lengthdir_y(spd, dir);
            image_angle = dir;
            if (life > maxlife)
                instance_destroy();
            break;
        case "bouncer":
            x += vx;
            y += vy;
            var l = scr_sr_box_l() + 8, rr = scr_sr_box_r() - 8, t = scr_sr_box_t() + 8, bb = scr_sr_box_b() - 8;
            if ((x < l && vx < 0) || (x > rr && vx > 0))
            {
                vx = -vx;
                stretch = 1;
                snd_play_pitch(snd_bump, 1.3);
            }
            if ((y < t && vy < 0) || (y > bb && vy > 0))
            {
                vy = -vy;
                stretch = 1;
                snd_play_pitch(snd_bump, 1.3);
            }
            stretch = max(0, stretch - 0.12);
            image_angle = point_direction(0, 0, vx, vy);
            if ((life mod trailgap) == 0)
            {
                var f = scr_sr_bnew("fire", x, y);
                f.maxlife = firelife;
                f.image_xscale = 0.6;
                f.image_yscale = 0.6;
            }
            if (life > maxlife)
            {
                image_alpha -= 0.1;
                active = 0;
                if (image_alpha <= 0)
                    instance_destroy();
            }
            break;
        case "fire":
            image_alpha = min(1, life / 8);
            active = (life > 6);
            if (life > maxlife)
            {
                active = 0;
                image_alpha = 1 - ((life - maxlife) / 12);
                if (image_alpha <= 0)
                    instance_destroy();
            }
            break;
        case "dark":
            if (turn != 0 && i_ex(obj_heart))
            {
                var want = point_direction(x, y, obj_heart.x + 10, obj_heart.y + 10);
                dir += clamp(angle_difference(want, dir), -turn, turn);
            }
            x += lengthdir_x(spd, dir);
            y += lengthdir_y(spd, dir);
            if (life > maxlife)
                instance_destroy();
            break;
        case "ring":
            cx += cvx;
            cy += cvy;
            r += dr;
            a += w;
            x = cx + lengthdir_x(r, a);
            y = cy + lengthdir_y(r, a);
            if (life > maxlife)
                instance_destroy();
            break;
        case "note":
            x -= spd;
            if (jumpat > 0 && x <= jumpat && jumped == 0)
            {
                jumped = 1;
                lane = tolane;
                snd_play_pitch(snd_bell, 1.4 + (lane * 0.2));
            }
            ly = lerp(ly, scr_sr_laney(lane), 0.35);
            y = ly;
            if (trail && (life mod 9) == 0)
            {
                var p = scr_sr_bnew("pellet", x + 8, y);
                p.maxlife = 120;
            }
            if (x < (scr_sr_box_l() - 30))
                instance_destroy();
            break;
        case "pellet":
            if (i_ex(obj_heart) && point_distance(x, y, obj_heart.x + 10, obj_heart.y + 10) < 12)
            {
                global.tension = min(global.maxtension, global.tension + 7.5);
                snd_play_pitch(snd_bell_bounce_short, 1.8);
                instance_destroy();
                exit;
            }
            if (life > maxlife)
                instance_destroy();
            break;
        case "spawn":
            if (i_ex(obj_heart))
            {
                var hx = obj_heart.x + 10, hy = obj_heart.y + 10;
                var d = point_direction(x, y, hx, hy);
                x += lengthdir_x(spd, d) + (sin((life + seed) / 12) * 0.6);
                y += lengthdir_y(spd, d) + (cos((life + seed) / 15) * 0.6);
                var lr = (button1_h()) ? 78 : 52;
                if (point_distance(x, y, hx, hy) < lr)
                {
                    light += (button1_h()) ? 0.03 : 0.018;
                    if ((life mod 6) == 0)
                        snd_play_pitch(snd_spell_cure_slight_smaller, 1.6 + light);
                }
                else
                    light = max(0, light - 0.004);
            }
            if (light >= 1)
            {
                snd_play(snd_great_shine);
                for (var i = 0; i < 6; i++)
                {
                    var s2 = scr_sr_bnew("spark", x, y);
                    s2.dir = i * 60;
                    s2.spd = 3;
                    s2.acc = 0;
                    s2.maxlife = 10;
                    s2.active = 0;
                    s2.image_blend = c_white;
                }
                with (obj_sr_atk)
                    killed++;
                instance_destroy();
            }
            break;
        case "fstar":
            // 0: out of the beam, flying straight and growing
            if (phase == 0)
            {
                // out of the beam spinning, weaving side to side like a flame (wider as it grows)
                sc = min(0.85, sc + grow);
                bx += lengthdir_x(spd, dir);
                by += lengthdir_y(spd, dir);
                var wv = sin((life * 0.22) + seed) * min(12, 4 + (30 * sc));
                x = bx + lengthdir_x(wv, dir + 90);
                y = by + lengthdir_y(wv, dir + 90);
                rot += spin;
                if (x < (camerax() - 60) || y < (cameray() - 60) || y > (cameray() + 540))
                {
                    instance_destroy();
                    exit;
                }
            }
            // 1: the beam shut (ctimer starts below 0: they go off three at a time, the farthest first)
            else if (phase == 1)
            {
                // where its embers will go (the arcs show while it heats up)
                if (!is_array(eplan))
                {
                    eplan = [];
                    var m = 0.8 + (sc * 0.3);
                    for (var ei = 0; ei < 3; ei++)
                    {
                        var eang = 90 + ((ei - 1) * 40) + random_range(-5, 5);
                        var esp2 = ((ei == 1) ? 3.9 : 2.8) * m;
                        array_push(eplan, [lengthdir_x(esp2, eang), lengthdir_y(esp2, eang)]);
                    }
                    pina = random(360);
                    pinw = ((order mod 2) == 0) ? 9 : -9;
                }
                // it brakes, then floats up like heat rising, swaying, spinning faster as it heats
                if (spd > 0)
                {
                    spd = max(0, spd - 0.6);
                    x += lengthdir_x(spd, dir);
                    y += lengthdir_y(spd, dir);
                }
                else
                {
                    rise = max(-1.1, rise - 0.05);
                    y += rise;
                    x += sin((life + seed) * 0.15) * 0.6;
                }
                rot += spin * (1 + (max(0, ctimer) / 15));
                ctimer++;
                if (ctimer >= 40)
                {
                    phase = 2;
                    ctimer = 0;
                    sc0 = sc;
                    if (loud)
                        snd_play_pitch(snd_explosion_firework, 0.9 + random(0.2));
                }
            }
            // 2: white hot, swells for a moment, bursts
            else
            {
                ctimer++;
                sc = sc0 + min(1, ctimer / 2) * 0.6;
                if (ctimer == 3)
                {
                    scr_sr_fburst(x, y, burst);
                    active = 0;
                }
                if (ctimer >= 4)
                {
                    var fl = scr_sr_bnew("faft", x, y);
                    fl.spr = scr_sr_art("sr_fstar", 4, 16, 16);
                    fl.fr = 2;
                    fl.xs = (64 * sc + 16) / 32;
                    fl.ys = fl.xs;
                    fl.fade = 0.3;
                    fl.grow2 = 0.08;
                    instance_destroy();
                    exit;
                }
            }
            // the hitbox: the middle of the star, not its points
            image_xscale = ((23 * sc) + 4) / 16;
            image_yscale = image_xscale;
            break;
        case "fember":
            // up like a firework spark, then down in an arc
            vy += grav;
            x += vx;
            y += vy;
            vis = min(1, vis + 0.34);
            active = vis >= 1;
            if ((life mod 3) == 0)
            {
                var et = scr_sr_bnew("faft", x, y);
                et.spr = scr_sr_art("sr_fshard", 2, 8, 4);
                et.fr = 1;
                et.xs = 0.9;
                et.ys = 0.7;
                et.ang = point_direction(0, 0, vx, vy);
                et.col = c_orange;
                et.addb = 1;
                et.image_alpha = 0.5;
                et.fade = 0.08;
            }
            // it lands on the floor of the box and fizzles
            if (vy > 0 && i_ex(obj_growtangle) && x > scr_sr_box_l() && x < scr_sr_box_r() && y >= (scr_sr_box_b() - 10) && y < (scr_sr_box_b() + 10))
            {
                var pf = scr_sr_bnew("faft", x, scr_sr_box_b() - 10);
                pf.spr = scr_sr_art("sr_fstar", 4, 16, 16);
                pf.fr = 2;
                pf.xs = 0.5;
                pf.ys = 0.35;
                pf.fade = 0.12;
                pf.grow2 = 0.05;
                instance_destroy();
                exit;
            }
            if (life > 160 || y > (cameray() + 500))
            {
                instance_destroy();
                exit;
            }
            break;
        case "fpin":
            // spinning round where the star burst, the wheel opening out
            if (!flung)
            {
                a += w;
                r += (26 - r) * 0.18;
                x = cx + lengthdir_x(r, a);
                y = cy + lengthdir_y(r, a);
                vis = min(1, vis + 0.2);
                active = vis >= 1;
                if (life >= fling)
                {
                    // and lets go: it leaves along its spin, picking up speed, curling back a little
                    flung = 1;
                    dir = a + (90 * sign(w));
                    spd = 1.5;
                    snd_play_pitch(snd_rudebuster_swing, 1.6 + random(0.2));
                }
            }
            else
            {
                spd = min(spd + 0.22, scr_sr_spd(5.8));
                if ((life - fling) < 25)
                    dir -= sign(w) * 0.8;
                x += lengthdir_x(spd, dir);
                y += lengthdir_y(spd, dir);
                if ((life mod 2) == 0)
                {
                    var pt = scr_sr_bnew("faft", x, y);
                    pt.spr = scr_sr_art("sr_fshard", 2, 8, 4);
                    pt.fr = 1;
                    pt.xs = 1.2;
                    pt.ys = 0.9;
                    pt.ang = dir;
                    pt.col = make_color_rgb(255, 90, 20);
                    pt.addb = 1;
                    pt.image_alpha = 0.45;
                    pt.fade = 0.09;
                }
                if (life > 200 || x < (camerax() - 60) || x > (camerax() + 700) || y < (cameray() - 60) || y > (cameray() + 540))
                {
                    instance_destroy();
                    exit;
                }
            }
            image_xscale = 8 / 16;
            image_yscale = image_xscale;
            break;
        case "fflake":
            // Snowgrave's snowflake: twisting as it goes (Step), gone after 30 frames; melting ones drip and fade
            active = 0;
            siner++;
            if (melt)
                image_alpha = max(0, image_alpha - 0.035);
            if (life >= 30)
            {
                instance_destroy();
                exit;
            }
            break;
        case "shock":
            // a ring of heat rushing out from a burst
            active = 0;
            r += max(1, (r1 - r) * 0.22);
            image_alpha -= 0.06;
            if (image_alpha <= 0)
                instance_destroy();
            break;
        case "faft":
            active = 0;
            image_alpha -= fade;
            xs += grow2;
            ys += grow2;
            if (spd != 0)
            {
                x += lengthdir_x(spd, dir);
                y += lengthdir_y(spd, dir);
            }
            if (image_alpha <= 0)
                instance_destroy();
            break;
        case "gridfire":
            // lobbed from Ralsei onto a point of the grid; lands, flickers for its fuse, then bursts along its
            // row and column
            active = 0;
            if (life <= tt)
            {
                var kk = life / tt;
                x = lerp(x0, tx, kk);
                y = lerp(y0, ty, kk) - (sin(kk * pi) * 90);
                image_angle += 12;
                if (life == tt)
                {
                    snd_play(snd_bump);
                    x = tx;
                    y = ty;
                }
            }
            else if (life == (tt + fuse))
            {
                snd_play(snd_explosion_mmx);
                // the burst: fire along the whole row and column at once, there and gone in a few frames
                var bl2 = scr_sr_box_l(), br2 = scr_sr_box_r(), bt2 = scr_sr_box_t(), bb2 = scr_sr_box_b();
                for (var bx2 = x; bx2 > (bl2 + 4); bx2 -= 20)
                    scr_sr_blast(bx2, y, 0);
                for (var bx2 = x + 20; bx2 < (br2 - 4); bx2 += 20)
                    scr_sr_blast(bx2, y, 0);
                for (var by2 = y - 20; by2 > (bt2 + 4); by2 -= 20)
                    scr_sr_blast(x, by2, 90);
                for (var by2 = y + 20; by2 < (bb2 - 4); by2 += 20)
                    scr_sr_blast(x, by2, 90);
                var e = scr_sr_bnew("fire", x, y);
                e.sprite_index = spr_incense_fire_explosion1;
                e.image_speed = 0.5;
                e.active = 0;
                e.maxlife = 10;
                e.image_xscale = 1.3;
                e.image_yscale = 1.3;
                instance_destroy();
            }
            break;
    }
    if (variable_instance_exists(id, "burn") && burn && active && i_ex(obj_heart) && global.inv <= 0 && place_meeting(x, y, obj_heart))
        global.sr_burnt += 14;
    // outside the box things fade away (clip = gone as soon as they leave it)
    if (i_ex(obj_growtangle) && (kind == "spark" || kind == "ring" || kind == "dark" || kind == "orbit" || kind == "line"))
    {
        var out = max(scr_sr_box_l() - x, x - scr_sr_box_r(), scr_sr_box_t() - y, y - scr_sr_box_b());
        if (clip && out > 4)
        {
            instance_destroy();
            exit;
        }
        outfade = clamp(1 - ((out - 10) / 40), 0, 1);
        if (out > 90 && life > 30)
            instance_destroy();
    }
}

function scr_sr_b_draw()
{
    var img = life / 3;
    var ia = image_alpha;
    image_alpha *= outfade;
    switch (kind)
    {
        case "blast":
            draw_sprite_ext(spr_incense_fire_explosion1, min(5, life / 2), x, y, 0.75, 0.75, dir, c_white, image_alpha);
            break;
        case "spade":
            draw_sprite_ext(spr_rudebuster_beam, (life / 2) mod 7, x, y, image_xscale, image_yscale, dir, (phase == 2) ? c_white : c_ltgray, image_alpha);
            if (phase == 1 && (firet - life) < 6)
            {
                draw_set_blend_mode(bm_add);
                draw_sprite_ext(spr_rudebuster_beam, 0, x, y, image_xscale, image_yscale, dir, c_white, 0.6);
                draw_set_blend_mode(bm_normal);
            }
            break;
        case "aft":
            draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
            break;
        case "trail":
            draw_set_blend_mode(bm_add);
            draw_sprite_ext(spr_rudebuster_beam, 0, x, y, image_xscale, image_yscale, dir, make_color_rgb(235, 60, 200), image_alpha * 0.8);
            draw_set_blend_mode(bm_normal);
            break;
        case "wisp":
            if (phase == 1 && (hold mod 4) < 2)
            {
                d3d_set_fog(true, c_white, 0, 0);
                draw_sprite_ext(spr_roaring_fire2, img, x, y, image_xscale * 1.15, image_yscale * 1.15, 0, c_white, 0.5);
                d3d_set_fog(false, c_black, 0, 0);
            }
            draw_sprite_ext(spr_roaring_fire2, img, x, y, image_xscale, image_yscale, 0, c_white, 1);
            break;
        case "carousel":
            draw_sprite_ext(spr_rudebuster_beam, (life / 2) mod 7, x, y, 0.55 * cxs, 0.55, 0, front ? c_white : c_gray, image_alpha * (front ? 1 : 0.55));
            break;
        case "orbit":
        case "line":
            draw_sprite_ext(spr_rudebuster_beam, (life / 2) mod 7, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
            break;
        case "throw":
            // shadow on the landing spot
            draw_set_alpha(0.25 + (0.25 * (life / tt)));
            draw_set_color(c_red);
            draw_ellipse(tx - 14, ty - 6, tx + 14, ty + 6, false);
            draw_set_alpha(1);
            draw_set_color(c_white);
            draw_sprite_ext(spr_rudebuster_beam_red, (life / 2) mod 7, x, y, sc * 0.5, sc * 0.5, image_angle, c_white, 1);
            break;
        case "bouncer":
            var sx = image_xscale * (1 + (stretch * 0.6)), sy = image_yscale * (1 - (stretch * 0.35));
            draw_sprite_ext(spr_rudebuster_beam, (life / 2) mod 7, x, y, sx, sy, image_angle, c_white, image_alpha);
            break;
        case "spark":
            if (pointy)
            {
                // a dart of fire (art/sr_fshard.png) pointing where it flies
                var psp2 = scr_sr_art("sr_fshard", 2, 8, 4);
                draw_set_blend_mode(bm_add);
                draw_sprite_ext(psp2, 1, x, y, 2, 1.8, dir, c_orange, image_alpha * 0.35);
                draw_set_blend_mode(bm_normal);
                draw_sprite_ext(psp2, 0, x, y, 1.6, 1.4, dir, c_white, image_alpha);
                break;
            }
            draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, image_angle, (variable_instance_exists(id, "burn") && burn) ? c_orange : image_blend, image_alpha);
            break;
        case "dark":
        case "ring":
            draw_sprite_ext(spr_roaring_fire2, img, x, y, image_xscale, image_yscale, 0, c_white, image_alpha);
            break;
        case "note":
            draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, sin(life / 6) * 12, trail ? c_yellow : c_white, 1);
            // the warning: a ghost of the note on the lane it's about to jump to
            if (jumpat > 0 && jumped == 0 && (x - jumpat) < (spd * 22))
            {
                var al = 0.25 + (0.25 * sin(life / 2));
                draw_sprite_ext(sprite_index, 0, x, scr_sr_laney(tolane), image_xscale, image_yscale, 0, c_white, al);
                draw_set_alpha(al);
                draw_line_width(x, y, x, scr_sr_laney(tolane), 2);
                draw_set_alpha(1);
            }
            break;
        case "pellet":
            draw_sprite_ext(spr_toriel_flame, 0, x, y, 0.6, 0.6, life * 6, c_yellow, min(1, (maxlife - life) / 20));
            break;
        case "spawn":
            // they're black on black: an outline, like Chapter 4 gives them
            d3d_set_fog(true, c_white, 0, 0);
            for (var oi = 0; oi < 4; oi++)
                draw_sprite_ext(spr_titan_spawn_idle, life / 6, x + lengthdir_x(2, oi * 90), y + lengthdir_y(2, oi * 90), image_xscale, image_yscale, 0, c_white, 0.9);
            d3d_set_fog(false, c_black, 0, 0);
            draw_sprite_ext(spr_titan_spawn_idle, life / 6, x, y, image_xscale, image_yscale, 0, c_white, 1);
            if (light > 0)
            {
                draw_set_blend_mode(bm_add);
                draw_sprite_ext(spr_titan_spawn_idle, life / 6, x, y, image_xscale, image_yscale, 0, c_white, light);
                draw_set_blend_mode(bm_normal);
            }
            break;
        case "gridfire":
            if (i_ex(obj_growtangle))
            {
                var fl = ((life mod 6) < 3);
                var wl = scr_sr_box_l(), wr = scr_sr_box_r(), wt = scr_sr_box_t(), wb = scr_sr_box_b();
                draw_set_alpha(0.18 + (0.22 * (life / (tt + fuse))));
                draw_set_color(fl ? make_color_rgb(255, 187, 0) : make_color_rgb(136, 0, 0));
                draw_rectangle(wl, ty - 6, wr, ty + 6, false);
                draw_rectangle(tx - 6, wt, tx + 6, wb, false);
                if (big)
                {
                    draw_line_width(tx - 120, ty - 120, tx + 120, ty + 120, 6);
                    draw_line_width(tx - 120, ty + 120, tx + 120, ty - 120, 6);
                }
                draw_set_alpha(1);
                var rr = 14 * min(1, life / tt);
                draw_circle(tx, ty, rr, true);
                draw_circle(tx, ty, rr - 1, true);
                draw_set_color(c_white);
            }
            var fs = (life > tt) ? (1 + (0.15 * sin(life))) : 1;
            draw_sprite_ext(spr_incense_fire_bullet, img, x, y, 1.2 * fs, 1.2 * fs, 0, c_white, 1);
            break;
        case "fstar":
            var fsp = scr_sr_art("sr_fstar", 4, 16, 16);
            var fsc = (64 * sc + 16) / 32;
            if (phase < 2)
            {
                // heating up: dull, then brighter and redder, glowing round the edge; what it'll throw out shows faintly
                var heat = (phase == 1) ? clamp(ctimer / 30, 0, 1) : 0;
                if (phase == 1 && ctimer > 0 && is_array(eplan) && i_ex(obj_growtangle) && x >= (scr_sr_box_l() - 40) && x <= (scr_sr_box_r() + 40) && y >= (scr_sr_box_t() - 60) && y <= (scr_sr_box_b() + 20))
                {
                    var ba = clamp((ctimer / 30) - ((sin(ctimer * 3) + 1) * 0.25), 0, 1);
                    scr_sr_fwarn(x, y, ba, burst, eplan, pina + (life * pinw), pinw);
                }
                fsc *= 1 + (0.08 * sin(life * 0.8) * heat);
                draw_set_blend_mode(bm_add);
                draw_sprite_ext(fsp, 1, x, y, fsc * 1.08, fsc * 1.08, rot, merge_color(c_orange, c_red, heat), ((sin(life * 0.5) + 1) * 0.2) + (heat * 0.3));
                draw_set_blend_mode(bm_normal);
                draw_sprite_ext(fsp, ((life div 3) mod 2) * 3, x, y, fsc, fsc, rot, merge_color(c_gray, c_white, (phase == 0) ? 1 : (0.55 + (0.45 * heat))), 1);
            }
            else
                draw_sprite_ext(fsp, 2, x, y, fsc, fsc, rot, c_white, 1);
            break;
        case "fember":
            var esp = scr_sr_art("sr_fshard", 2, 8, 4);
            var ea = point_direction(0, 0, vx, vy);
            draw_set_blend_mode(bm_add);
            draw_sprite_ext(esp, 1, x, y, 1.6, 1.4, ea, c_orange, vis * 0.35);
            draw_set_blend_mode(bm_normal);
            draw_sprite_ext(esp, 0, x, y, 1.3, 1.1, ea, ((life div 2) mod 2) ? c_white : make_color_rgb(255, 230, 180), vis);
            break;
        case "fpin":
            var psp = scr_sr_art("sr_fshard", 2, 8, 4);
            var pa = flung ? dir : (a + (90 * sign(w)));
            // just before it lets go it flashes, and the way it'll leave flickers in
            if (!flung && (fling - life) < 14)
            {
                draw_set_blend_mode(bm_add);
                scr_sr_fbeamline(x, y, pa, 70, 0.35, c_white, ((life mod 2) == 0) ? 0.7 : 0.3, (life div 2) mod 4);
                draw_sprite_ext(psp, 1, x, y, 2.4, 2, pa, c_white, 0.5);
                draw_set_blend_mode(bm_normal);
            }
            draw_set_blend_mode(bm_add);
            draw_sprite_ext(psp, 1, x, y, 2, 1.7, pa, c_red, vis * 0.35);
            draw_set_blend_mode(bm_normal);
            draw_sprite_ext(psp, 0, x, y, 1.6, 1.4, pa, c_white, vis);
            break;
        case "fflake":
            // as Snowgrave draws its snowflakes: itself (twisting), and two copies swinging out either side, wider here
            var flsp = scr_sr_art("sr_fstar", 4, 16, 16);
            var fcol = melt ? make_color_rgb(150, 40, 30) : c_white;
            var sw = sin(siner / 3);
            draw_sprite_ext(flsp, fframe, x, y, sin(siner) * fsz, fsz, 0, fcol, image_alpha);
            draw_sprite_ext(flsp, fframe, x + (sw * 45), y, sw * fsz, fsz, 0, fcol, image_alpha);
            draw_sprite_ext(flsp, fframe, x - (sw * 45), y, sw * fsz, fsz, 0, fcol, image_alpha);
            if (!melt)
            {
                draw_set_blend_mode(bm_add);
                draw_sprite_ext(flsp, 1, x, y, fsz * 1.2, fsz * 1.2, 0, c_orange, 0.12);
                draw_set_blend_mode(bm_normal);
            }
            break;
        case "shock":
            draw_set_blend_mode(bm_add);
            draw_set_alpha(image_alpha);
            draw_set_color(make_color_rgb(255, 150, 40));
            for (var ri = 0; ri < 4; ri++)
                draw_circle(x, y, r - ri, true);
            draw_set_alpha(image_alpha * 0.5);
            draw_set_color(make_color_rgb(255, 230, 160));
            draw_circle(x, y, r + 2, true);
            draw_set_alpha(1);
            draw_set_color(c_white);
            draw_set_blend_mode(bm_normal);
            break;
        case "faft":
            if (addb)
                draw_set_blend_mode(bm_add);
            draw_sprite_ext(spr, fr, x, y, xs, ys, ang, col, image_alpha);
            if (addb)
                draw_set_blend_mode(bm_normal);
            break;
        case "wall":
            break;
        default:
            draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
    image_alpha = ia;
}

// a thrown buster lands: "x" = four streams of flame in an X, "corner3" = three big busters side by side
function scr_sr_burst(_sub, _x, _y, _sc)
{
    snd_play(snd_rudebuster_hit);
    var e = scr_sr_bnew("fire", _x, _y);
    e.sprite_index = spr_incense_fire_explosion1;
    e.image_speed = 0.5;
    e.active = 0;
    e.maxlife = 10;
    e.image_xscale = _sc;
    e.image_yscale = _sc;
    if (_sub == "x")
    {
        for (var i = 0; i < 4; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                var s = scr_sr_bnew("spark", _x, _y);
                var fast = (_sc >= 2) ? 1.45 : 1;
                s.dir = 45 + (i * 90);
                s.spd = (1 + (j * 1.1)) * fast;
                s.acc = 0.08 * fast;
                s.maxlife = 50;
                s.image_xscale = 0.8 * _sc;
                s.image_yscale = 0.8 * _sc;
            }
        }
    }
    if (_sub == "corner3")
    {
        // three busters side by side heading across the box, a gap a soul fits through between each
        var d = point_direction(_x, _y, obj_growtangle.x, obj_growtangle.y);
        for (var i = -1; i <= 1; i++)
        {
            var b = scr_sr_bnew("line", _x + lengthdir_x(30 * i, d + 90), _y + lengthdir_y(30 * i, d + 90));
            b.dir = d;
            b.spd = 1;
            b.acc = 0.18;
            b.maxlife = 80;
            b.image_xscale = 0.5;
            b.image_yscale = 0.5;
        }
    }
}

// Susie throws a buster onto the box
function scr_sr_throw(_tx, _ty, _sub, _sc, _tt = 30)
{
    var b = scr_sr_bnew("throw", camerax() + 470, cameray() + 90);
    b.x0 = b.x;
    b.y0 = b.y;
    b.tx = _tx;
    b.ty = _ty;
    b.tt = scr_sr_wait(_tt);
    b.h = 60;
    b.sub = _sub;
    b.sc = _sc;
    scr_sr_pose(obj_sr_susie_enemy, 1, 18);
    snd_play(snd_rudebuster_swing);
    return b;
}

// a ring of flames around (cx, cy) with a gap of gapsize degrees at angle gapat (0 = no gap), turned by _a0
function scr_sr_ring(_cx, _cy, _n, _gapat, _gapsize, _r0, _dr, _w, _cvx, _cvy, _a0 = 0)
{
    for (var i = 0; i < _n; i++)
    {
        var a = ((360 / _n) * i) + _a0;
        if (abs(angle_difference(a, _gapat)) < (_gapsize / 2))
            continue;
        var f = scr_sr_bnew("ring", _cx, _cy);
        f.cx = _cx;
        f.cy = _cy;
        f.cvx = _cvx;
        f.cvy = _cvy;
        f.a = a;
        f.r = _r0;
        f.dr = scr_sr_spd(_dr);
        f.w = _w;
        f.maxlife = 220;
        f.x = _cx + lengthdir_x(_r0, a);
        f.y = _cy + lengthdir_y(_r0, a);
    }
}

// attack 12, in the shell's scope: every 4 frames a rude buster afterimage drops behind it (Gerson's timing for
// his stars). Returns false so the shell's own star block never runs.
function scr_sr_pintrail()
{
    if ((timer % 4) == 0 && !top_timer && speed > 0)
    {
        var tr = scr_sr_bnew("trail", x, y);
        tr.dir = direction;
        tr.maxlife = 22;
        tr.damage = global.monsterat[0] * 4;
        tr.target = target;
    }
    return false;
}

// attack 12's slam: where Gerson's stars burst out, some of Ralsei's dark fire does instead (every 4th star).
// The shell sets the launch (up and outward, gravity down) on whatever this returns.
function scr_sr_slamfire(_x, _y)
{
    if (!variable_global_exists("sr_slamn"))
        global.sr_slamn = 0;
    global.sr_slamn++;
    if ((global.sr_slamn mod 4) != 0)
        return noone;
    var w = scr_sr_bnew("wisp", _x, _y);
    w.order = floor(global.sr_slamn / 4);
    return w;
}

// Susie's ring of busters (attack 10): _n busters spaced round the box; one after another in order round the
// circle (every _gap frames, clockwise or not by _side) they blast through the middle, falling in at _g
function scr_sr_bring(_n, _g, _gap, _side, _size, _startang)
{
    var cx = obj_growtangle.x, cy = obj_growtangle.y;
    for (var i = 0; i < _n; i++)
    {
        var ang = ((360 / _n) * i) + _startang;
        if (_side == 1)
            ang = -ang;
        var b = scr_sr_bnew("spade", cx + lengthdir_x(300, ang + 180), cy + lengthdir_y(300, ang + 180));
        b.cx = cx;
        b.cy = cy;
        b.dir = ang;
        b.g = scr_sr_spd(_g);
        b.firet = 15 + scr_sr_wait(_gap) * (i + 1);
        b.image_xscale = 0.6 * _size;
        b.image_yscale = 0.6 * _size;
        b.image_alpha = 0;
    }
    snd_play(snd_rudebuster_swing);
}

function scr_sr_blast(_x, _y, _dir)
{
    var b = scr_sr_bnew("blast", _x, _y);
    b.sprite_index = spr_incense_fire_explosion1;
    b.image_xscale = 0.7;
    b.image_yscale = 0.7;
    b.dir = _dir;
    b.burn = 1;
    b.damage = global.monsterat[1] * 5;
    return b;
}

// a line of fire (art/sr_fbeam.png) from (_x, _y) toward _dir, _len long, _ys thick (1 = 8px), flowing outward
function scr_sr_fbeamline(_x, _y, _dir, _len, _ys, _col, _a, _fr)
{
    var bsp = scr_sr_art("sr_fbeam", 4, 0, 4);
    var ox = lengthdir_x(4 * _ys, _dir + 90), oy = lengthdir_y(4 * _ys, _dir + 90);
    // the frames scroll the flames left; played backwards they stream away from the start
    var f = 3 - (_fr mod 4);
    for (var d = 0; d < _len; d += 64)
    {
        var seg = min(32, (_len - d) / 2);
        if (seg < 1)
            break;
        draw_sprite_general(bsp, f, 0, 0, seg, 8, _x + lengthdir_x(d, _dir) + ox, _y + lengthdir_y(d, _dir) + oy, 2, _ys, _dir, _col, _col, _col, _col, _a);
    }
}

// what a heating fire star is about to do: the arcs its embers will fly (dotted), or its pinwheel turning
function scr_sr_fwarn(_x, _y, _a, _burst, _plan, _ang, _w)
{
    draw_set_color(make_color_rgb(255, 150, 40));
    if (_burst == 0)
    {
        for (var i = 0; i < array_length(_plan); i++)
        {
            var vx0 = _plan[i][0], vy0 = _plan[i][1];
            for (var k = 1; k <= 12; k++)
            {
                var f = k * 4;
                draw_set_alpha(_a * (1 - (k / 14)));
                var px = _x + (vx0 * f), py = _y + (vy0 * f) + (0.155 * f * (f + 1) / 2);
                draw_rectangle(px - 1, py - 1, px + 1, py + 1, false);
            }
        }
    }
    else
    {
        draw_set_alpha(_a * 0.6);
        draw_circle(_x, _y, 26, true);
        for (var i = 0; i < 3; i++)
        {
            var pa = _ang + (i * 120);
            draw_set_alpha(_a);
            draw_circle(_x + lengthdir_x(26, pa), _y + lengthdir_y(26, pa), 3, false);
        }
    }
    draw_set_alpha(1);
    draw_set_color(c_white);
}

// a fire star bursts: _burst 0 = three embers thrown up like firework sparks (the arcs it showed); 1 = a pinwheel
// of three flames that spins where it burst, then flings them off along the spin
function scr_sr_fburst(_x, _y, _burst)
{
    if (i_ex(obj_growtangle) && (_x < (scr_sr_box_l() - 40) || _x > (scr_sr_box_r() + 40) || _y < (scr_sr_box_t() - 60) || _y > (scr_sr_box_b() + 20)))
        return;
    if (_burst == 0)
    {
        for (var i = 0; i < array_length(eplan); i++)
        {
            var e = scr_sr_bnew("fember", _x, _y);
            e.vx = eplan[i][0];
            e.vy = eplan[i][1];
        }
    }
    else
    {
        var a0 = pina + (life * pinw);
        for (var i = 0; i < 3; i++)
        {
            var p = scr_sr_bnew("fpin", _x, _y);
            p.cx = _x;
            p.cy = _y;
            p.a = a0 + (i * 120);
            p.r = 4;
            p.w = pinw;
            p.fling = 36 + ((order mod 3) * 5);
        }
        snd_play_pitch(snd_spellcast, 1.3);
    }
}

// attack 15: a Titan Spawn, drawn the way Chapter 4 draws it (wobbling in a line at a time off a surface) but bigger,
// glowing orange while it gets ready to breathe fire and swelling red before it bursts into a ring of fire
function scr_sr_dsdraw()
{
    if (!variable_instance_exists(id, "sr_breath"))
        return false;
    // how big: 1.7x normally, more where an attack says so (sr_scale); the surface grows to fit
    var S = variable_instance_exists(id, "sr_scale") ? sr_scale : 1.7;
    var W = ceil(46 * S) + 14, H = W div 2;
    if (variable_instance_exists(id, "sr_surf") && surface_exists(sr_surf) && surface_get_width(sr_surf) != W)
        surface_free(sr_surf);
    if (!variable_instance_exists(id, "sr_surf") || !surface_exists(sr_surf))
        sr_surf = surface_create(W, W);
    surface_set_target(sr_surf);
    draw_clear_alpha(c_black, 0);
    if (image != 0)
        draw_sprite_ext(shrink_sprite, image, H, H, xscale * S, yscale * S, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, (timer + individuality) * 0.25, H, H, xscale * S, yscale * S, image_angle, image_blend, image_alpha);
    surface_reset_target();
    var boom = variable_instance_exists(id, "sr_boom") ? sr_boom : 0;
    var warm = variable_instance_exists(id, "sr_warm") ? sr_warm : 0;
    var xoff = 0, yoff = 0;
    if (shakeme || boom > 0)
    {
        var sh = (boom > 0) ? (1 + floor(boom / 14)) : 1;
        xoff = irandom_range(-sh, sh);
        yoff = irandom_range(-sh, sh);
    }
    for (var a2 = 0; a2 < W; a2++)
        draw_surface_part(sr_surf, 0, a2, W, 1, (x - H) + (sin(a2 + timer) * (4 - (image_alpha * 4))) + xoff, (y - H) + a2 + yoff);
    var spr = (image != 0) ? shrink_sprite : sprite_index;
    var img = (image != 0) ? image : ((timer + individuality) * 0.25);
    var heat = 0, hcol = c_orange;
    if (variable_instance_exists(id, "sr_burning") && sr_burning)
    {
        heat = 0.22 + (0.12 * sin((timer + individuality) * 0.6));
        hcol = merge_color(c_orange, c_red, 0.4 + (0.3 * sin(timer * 0.3)));
    }
    if (warm)
        heat = 0.45 + (0.25 * sin(timer * 0.8));
    if (boom > 0)
    {
        heat = (boom / 40) * (0.6 + (0.4 * sin(timer * 1.3)));
        hcol = merge_color(c_orange, c_red, boom / 40);
    }
    if (heat > 0)
    {
        d3d_set_fog(true, hcol, 0, 0);
        draw_sprite_ext(spr, img, x + xoff, y + yoff, xscale * S * (1 + (boom / 160)), yscale * S * (1 + (boom / 160)), image_angle, c_white, heat * 0.7);
        d3d_set_fog(false, c_white, 0, 0);
    }
    if (light > 0)
    {
        d3d_set_fog(true, c_white, 0, 0);
        draw_sprite_ext(spr, img, x + 1 + xoff, y + yoff, xscale * S, yscale * S, image_angle, image_blend, light);
        d3d_set_fog(false, c_white, 0, 0);
    }
    return true;
}

// a Titan Spawn breathes a flame at the soul (in its scope)
function scr_sr_dsbreath(_target)
{
    var hd = point_direction(x, y, obj_heart.x + 10, obj_heart.y + 10);
    var f = scr_sr_bnew("spark", x + lengthdir_x(30, hd), y + lengthdir_y(30, hd));
    f.dir = hd + random_range(-7, 7);
    f.pointy = 1;
    f.mask_index = scr_sr_art("sr_fmask", 1, 8, 8);
    f.spd = scr_sr_spd(3);
    f.acc = 0.06;
    f.maxlife = 80;
    f.image_xscale = 9 / 16;
    f.image_yscale = 9 / 16;
    f.burn = 1;
    f.target = _target;
    // the flare at its mouth
    var mf = scr_sr_bnew("faft", f.x, f.y);
    mf.spr = scr_sr_art("sr_fstar", 4, 16, 16);
    mf.fr = 1;
    mf.xs = 0.6;
    mf.ys = 0.6;
    mf.ang = random(360);
    mf.col = c_orange;
    mf.addb = 1;
    mf.image_alpha = 0.8;
    mf.fade = 0.16;
    mf.grow2 = 0.07;
    if ((sr_breath mod 8) == 0)
        snd_play_pitch(snd_rocket, 1.5 + random(0.2));
}

// it bursts: a ring of fire with a gap, flying out from where it was
function scr_sr_dsboom(_target)
{
    snd_play(snd_explosion_mmx);
    var gapat = point_direction(x, y, obj_heart.x + 10, obj_heart.y + 10) + choose(-90, 90, 180);
    for (var i = 0; i < 20; i++)
    {
        var a = i * 18;
        if (abs(angle_difference(a, gapat)) < 28)
            continue;
        var f = scr_sr_bnew("spark", x, y);
        f.dir = a;
    f.pointy = 1;
    f.mask_index = scr_sr_art("sr_fmask", 1, 8, 8);
        f.spd = 1.2;
        f.acc = scr_sr_spd(0.09);
        f.maxlife = 90;
        f.image_xscale = 9 / 16;
        f.image_yscale = 9 / 16;
        f.burn = 1;
        f.target = _target;
    }
    var e = scr_sr_bnew("fire", x, y);
    e.sprite_index = spr_incense_fire_explosion1;
    e.image_speed = 0.5;
    e.active = 0;
    e.maxlife = 10;
    e.image_xscale = 2;
    e.image_yscale = 2;
    // a white-hot flash, two rings of heat rushing out, and burning debris
    var fl = scr_sr_bnew("faft", x, y);
    fl.spr = scr_sr_art("sr_fstar", 4, 16, 16);
    fl.fr = 2;
    fl.xs = 1.6;
    fl.ys = 1.6;
    fl.addb = 1;
    fl.fade = 0.11;
    fl.grow2 = 0.3;
    for (var k = 0; k < 2; k++)
    {
        var sw = scr_sr_bnew("shock", x, y);
        sw.r = 8 + (k * 4);
        sw.r1 = 90 + (k * 40);
        sw.image_alpha = 1 - (k * 0.3);
    }
    for (var k = 0; k < ((instance_number(obj_sr_b) > 260) ? 5 : 12); k++)
    {
        var db = scr_sr_bnew("faft", x, y);
        db.spr = scr_sr_art("sr_fshard", 2, 8, 4);
        db.fr = 0;
        db.dir = random(360);
        db.ang = db.dir;
        db.spd = 2 + random(4);
        db.xs = 0.6 + random(0.5);
        db.ys = db.xs;
        db.fade = 0.035;
    }
}

// every Titan Spawn's turn (attacks 15 and 19): bigger, breathing fire at the soul (glowing first), and when one's
// been told to burst (sr_boom > 0) it swells for 40 frames and goes off as a ring of fire
function scr_sr_dsupdate(_tg)
{
    with (obj_darkshape)
    {
        if (!variable_instance_exists(id, "sr_breath"))
        {
            sr_breath = 34 + irandom(30);
            sr_warm = 0;
            sr_boom = 0;
            if (!variable_instance_exists(id, "sr_scale"))
                sr_scale = 1.7;
            image_xscale = sr_scale;
            image_yscale = sr_scale;
            pushback_radius = 42 * sr_scale;
        }
        if (sr_boom > 0)
        {
            sr_boom++;
            myspeed = 0;
            if (sr_boom >= 40)
            {
                scr_sr_dsboom(_tg);
                instance_destroy();
            }
        }
        else if (active && light < 0.8 && i_ex(obj_heart) && point_distance(x, y, obj_heart.x + 10, obj_heart.y + 10) < 220)
        {
            sr_breath--;
            if (sr_breath == 20)
            {
                sr_warm = 1;
                snd_play_pitch(snd_rocket, 1.3);
            }
            if (sr_breath <= 0 && (sr_breath mod 4) == 0)
                scr_sr_dsbreath(_tg);
            if (sr_breath <= -14)
            {
                sr_breath = 70 + irandom(50);
                sr_warm = 0;
            }
        }
        else
            sr_warm = 0;
    }
}

// embers coming off a burning Titan Spawn (the ult): _n of them, drifting up and fading
function scr_sr_dsember(_x, _y, _n)
{
    if (instance_number(obj_sr_b) > 260)
        _n = min(_n, 3);
    for (var i = 0; i < _n; i++)
    {
        var e = scr_sr_bnew("faft", _x + random_range(-22, 22), _y + random_range(-22, 22));
        e.spr = scr_sr_art("sr_fshard", 2, 8, 4);
        e.fr = (_n > 1) ? 0 : 1;
        e.ang = 90;
        e.dir = 90 + random_range(-35, 35);
        e.spd = (_n > 1) ? (1.5 + random(3)) : (0.8 + random(1.2));
        e.xs = 0.5 + random(0.5);
        e.ys = e.xs;
        e.col = choose(c_white, c_orange, make_color_rgb(255, 200, 120));
        e.addb = (_n == 1);
        e.fade = (_n > 1) ? 0.03 : 0.05;
    }
}

// the ult's walls of fire. Chapter 2's Snowgrave spawns a snowflake every frame per column that rises (gravity -2),
// twists, and draws itself plus two mirrored copies swinging out either side; here that's worked out straight from
// the frame number instead of ~180 live instances: a flake spawned at frame ts is n frames old, so it's at
// y0 + n*v0 - n(n+1) with v0 = sin(ts/2)/2 and siner = ts/2 + n (the same numbers the instances had)
function scr_sr_pillardraw()
{
    var flsp = scr_sr_art("sr_fstar", 4, 16, 16);
    var cols = [20, 62, 104, 536, 578, 620];
    var cy0 = [560, 600, 520, 520, 600, 560];
    var cx = camerax(), cyy = cameray();
    // rising
    for (var n = 1; n <= 24; n++)
    {
        var ts = pt - n;
        if (ts < 4 || ts >= endt || (meltt >= 0 && ts >= meltt))
            continue;
        var v0 = sin(ts / 2) * 0.5;
        var sn = (ts / 2) + n;
        var sw = sin(sn / 3);
        var tw = sin(sn) * 2;
        for (var c = 0; c < 6; c++)
        {
            var yy = cyy + cy0[c] + (n * v0) - (n * (n + 1));
            if (yy < (cyy - 50))
                continue;
            var fx = cx + cols[c];
            var fr = ((c + ts) mod 2) * 3;
            draw_sprite_ext(flsp, fr, fx, yy, tw, 2, 0, c_white, 1);
            draw_sprite_ext(flsp, fr, fx + (sw * 45), yy, sw * 2, 2, 0, c_white, 1);
            draw_sprite_ext(flsp, fr, fx - (sw * 45), yy, sw * 2, 2, 0, c_white, 1);
        }
    }
    // melting: every other frame a flake drips down from the top, darkening and fading
    if (meltt >= 0)
    {
        var mcol = make_color_rgb(150, 40, 30);
        for (var n = 1; n <= 29; n++)
        {
            var ts = pt - n;
            if (ts < meltt || ts >= endt || (ts mod 2) != 0)
                continue;
            var al = 1 - (0.035 * n);
            if (al <= 0)
                continue;
            var v0 = sin(ts / 2) * 0.5;
            var sn = (ts / 2) + n;
            var sw = sin(sn / 3);
            var tw = sin(sn) * 2;
            for (var c = 0; c < 6; c++)
            {
                var r = frac(abs(sin((ts * 12.9898) + (c * 78.233)) * 43758.5453));
                var yy = cyy - 20 - (r * 60) + (n * v0) + (0.25 * n * (n + 1));
                var fx = cx + cols[c];
                var fr = ((c + ts) mod 2) * 3;
                draw_sprite_ext(flsp, fr, fx, yy, tw, 2, 0, mcol, al);
                draw_sprite_ext(flsp, fr, fx + (sw * 45), yy, sw * 2, 2, 0, mcol, al);
                draw_sprite_ext(flsp, fr, fx - (sw * 45), yy, sw * 2, 2, 0, mcol, al);
            }
        }
    }
}
