// Susie & Ralsei: the bullet vocabulary
//   green soul (Gerson's shield, Chapter 4): obj_spearshot carries the axes and busters
//     kind 0 = axe, 1 = yellow axe (swings around and hits from the other side),
//     2 = rude buster (bounces off the shield and swings back, 2 blocks), 3 = red buster (3 blocks, rude after the first)
//   red/purple soul: obj_sr_axe (Susie's Chapter 1 axe: thrown, spinning, gravity brings it back)

// queue a green-soul shot: the same arguments as Gerson's patterns (direction, speed, frames to arrive, wait after)
function scr_sr_g(_dir, _spd, _frames, _wait, _kind)
{
    if (is_string(_dir))
    {
        switch (_dir)
        {
            case "u": _dir = 270; break;
            case "d": _dir = 90; break;
            case "l": _dir = 0; break;
            case "r": _dir = 180; break;
            case "ul": _dir = 315; break;
            case "ur": _dir = 225; break;
            case "dl": _dir = 45; break;
            case "dr": _dir = 135; break;
        }
    }
    array_push(gq, [gqt, _dir, scr_sr_spd(_spd), _frames, _kind]);
    // when this one is over: it lands, a yellow one swings round first, a buster comes back once more
    gend = max(gend, gqt + _frames + ((_kind == 1) ? 16 : 0) + ((_kind == 2 || _kind == 3) ? 45 : 0));
    gqt += scr_sr_wait(_wait);
}

// a pause in the queue
function scr_sr_gwait(_wait)
{
    gqt += scr_sr_wait(_wait);
}

// run the queue (obj_sr_atk's Step); _t0 = when the queue starts
function scr_sr_grun(_t0)
{
    while (gqi < array_length(gq) && (t - _t0) >= gq[gqi][0])
    {
        var e = gq[gqi];
        scr_sr_gshot(e[1], e[2], e[3], e[4]);
        gqi++;
    }
}

function scr_sr_gshot(_dir, _spd, _frames, _kind)
{
    if (!i_ex(obj_spearblocker))
        return noone;
    var s = instance_create(-9999, -9999, obj_spearshot);
    s.special = 0;
    s.direction = _dir;
    s.fakespeed = _spd;
    s.len = _spd * _frames;
    s.image_angle = _dir;
    s.target = mytarget;
    s.damage = global.monsterat[0] * 5;
    s.sr_kind = _kind;
    s.sr_flip = 0;
    s.sr_fliptime = 0;
    s.sr_spin = irandom(7) * 45;
    s.sr_flash = 0;
    if (_kind == 1)
    {
        s.sr_fliplen = 120 + (_spd * 4);
        s.sr_flipsign = choose(-1, 1);
    }
    if (_kind == 2 || _kind == 3 || _kind == 4)
    {
        s.fakespeed = _spd * 1.35;
        s.len = s.fakespeed * _frames;
    }
    if (_kind == 2 || _kind == 3)
    {
        s.bouncespear = 2;
        s.hp = 2;
        s.maxhp = s.hp;
        s.testcon = -14;  // Gerson's shells take 34 frames to swing back; Susie's busters 20
        s.bouncespeardir = choose(0, 180);
    }
    // a whoosh as it's thrown (the axe a little higher from the sides, the busters with Susie's swing)
    if (_kind == 2 || _kind == 3 || _kind == 4)
        snd_play_pitch(snd_rudebuster_swing, 1.35 + random(0.1));
    else
        snd_play_pitch(snd_smallswing, ((round(_dir) mod 180) == 0) ? 1.15 : 0.95);
    return s;
}

// obj_spearshot's Step (prepended): the yellow axe swings around the shield and comes in from behind
function scr_sr_spear_step()
{
    if (!variable_instance_exists(id, "sr_kind"))
        return;
    sr_spin += 1;
    if (!i_ex(obj_spearblocker))
        return;
    // the original Rude Buster's trail: an afterimage every frame that thins out over ~17 frames
    if (sr_kind >= 2 && x > -1000 && variable_instance_exists(id, "sr_drawang"))
    {
        var af = scr_sr_bnew("aft", x, y);
        af.sprite_index = sr_drawspr;
        af.image_index = 4;
        af.image_xscale = 0.95;
        af.image_yscale = 1.3 * 0.9;
        af.ys0 = af.image_yscale;
        af.image_angle = sr_drawang;
        af.image_alpha = 0.8;
        af.active = 0;
    }
    // busters set round the shield: they wait where they are (or turn, if sr_ow says so), then dive in
    if (variable_instance_exists(id, "sr_orbit") && sr_orbit > 0)
    {
        sr_orbit--;
        sr_oa += sr_ow;
        // they fade in where they'll launch from; the next one to go flashes just before it does
        image_alpha = min(1, image_alpha + 0.12);
        if (sr_orbit == 6)
            sr_flash = 1;
        x = obj_spearblocker.x + lengthdir_x(sr_or, sr_oa);
        y = obj_spearblocker.y + lengthdir_y(sr_or, sr_oa);
        image_angle = sr_oa + 180;
        frozentimer = 1;
        if (sr_orbit == 0)
        {
            direction = (round((sr_oa + 180) / 45) * 45) mod 360;
            if (direction < 0)
                direction += 360;
            image_angle = direction;
            len = sr_or;
            fakespeed = sr_odive;
            sr_flash = 1;
            snd_play_pitch(snd_rudebuster_swing, 1.3);
        }
        return;
    }
    if (sr_kind != 1)
        return;
    if (sr_flip == 0 && len <= sr_fliplen)
    {
        sr_flip = 1;
        sr_fliptime = 0;
        sr_flipfrom = direction + 180;
        snd_play_pitch(snd_spearrise, 1.3);
    }
    if (sr_flip == 1)
    {
        sr_fliptime++;
        var k = sr_fliptime / 16;
        var e = (k < 0.5) ? (2 * k * k) : (1 - (power(-2 * k + 2, 2) / 2));
        var ang = sr_flipfrom + (180 * e * sr_flipsign);
        x = obj_spearblocker.x + lengthdir_x(len, ang);
        y = obj_spearblocker.y + lengthdir_y(len, ang);
        image_angle = ang + 180;
        frozentimer = 1;
        if (sr_fliptime >= 16)
        {
            sr_flip = 2;
            direction = (direction + 180) mod 360;
            image_angle = direction;
            sr_flash = 1;
        }
    }
}

// obj_spearshot's Draw (replaced for Susie's shots)
function scr_sr_spear_draw()
{
    // Gerson's Draw counts the block shake down; a buster can't be blocked again until it's over
    var shx = 0, shy = 0;
    if (shakeduration > 0)
    {
        shakeduration--;
        var shl = (shakeduration == 4) ? 4 : ((shakeduration == 2) ? -4 : 0);
        shx = lengthdir_x(shl, direction + 90);
        shy = lengthdir_y(shl, direction + 90);
    }
    if (x < -1000)
        return;
    x += shx;
    y += shy;
    var col = c_white;
    if (sr_kind <= 1)
    {
        if (sr_kind == 1)
            col = (sr_flip == 1) ? merge_color(c_yellow, c_white, 0.5) : c_yellow;
        // the Chapter 1 spin: 45 degrees every 3 frames
        var spin = floor(sr_spin / 3) * 45;
        draw_sprite_ext(spr_axebullet_b, 0, x, y, 1.5, 1.5, spin, col, image_alpha);
    }
    else
    {
        var spr = spr_rudebuster_beam;
        if (sr_kind == 3 && hp >= maxhp)
            spr = spr_rudebuster_beam_red;
        if (sr_kind == 4)
            spr = spr_rudebuster_beam_red;
        var ang = (bouncespearcon == 2) ? (point_direction(x, y, obj_heart.x + 10, obj_heart.y + 10)) : image_angle;
        // the beam sprite points right: point it where it's flying (at the soul)
        draw_sprite_ext(spr, (sr_spin / 2) mod 7, x, y, 0.95, 1.3, ang, c_white, image_alpha);
        sr_drawang = ang;
        sr_drawspr = spr;
    }
    if (sr_flash > 0)
    {
        draw_set_blend_mode(bm_add);
        draw_sprite_ext(spr_axebullet_b, 0, x, y, 1.5, 1.5, floor(sr_spin / 3) * 45, c_white, sr_flash);
        draw_set_blend_mode(bm_normal);
        sr_flash -= 0.15;
    }
    x -= shx;
    y -= shy;
}

// a red/purple-soul axe, thrown from the right edge of the box the way Susie threw them in Chapter 1
function scr_sr_axe(_y, _hs, _vs)
{
    var a = instance_create(scr_sr_box_r() + 30, _y, obj_sr_axe);
    a.hspeed = scr_sr_spd(_hs);
    a.vspeed = _vs;
    a.target = mytarget;
    a.damage = global.monsterat[0] * 5;
    // Chapter 1's own throw sound (Susie's axe attack plays snd_laz_c as she swings)
    snd_play(snd_laz_c);
    return a;
}

// a buster circling the shield at radius _r from angle _a0, turning _w deg/frame for _frames, then diving at _dive
function scr_sr_gorbit(_a0, _w, _frames, _r, _kind, _dive)
{
    var s = scr_sr_gshot(0, _dive, 10, _kind);
    if (s == noone)
        return noone;
    s.sr_orbit = _frames;
    s.sr_oa = _a0;
    s.sr_ow = _w;
    s.sr_or = _r;
    s.sr_odive = scr_sr_spd(_dive);
    s.len = _r;
    s.image_alpha = 0;
    s.x = obj_spearblocker.x + lengthdir_x(_r, _a0);
    s.y = obj_spearblocker.y + lengthdir_y(_r, _a0);
    return s;
}

// a shot from directly behind the shield (the way it isn't facing)
function scr_sr_gbehind(_spd, _frames, _kind)
{
    var d = 270;
    with (obj_spearblocker)
        d = idealdir;
    return scr_sr_gshot(d, scr_sr_spd(_spd), _frames, _kind);
}
