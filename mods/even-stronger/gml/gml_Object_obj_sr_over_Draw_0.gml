t++;
if (black > 0)
{
    draw_set_alpha(black);
    draw_set_color(c_black);
    draw_rectangle(camerax() - 10, cameray() - 10, camerax() + 650, cameray() + 490, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}
if (ult > 0)
{
    // the ult: Snowgrave's wash of colour (white to blue there, deep red to orange here) and its snow, two layers of
    // bg_snowfall tiled and scrolling, as heat raining down
    draw_set_alpha(ult * 0.35);
    draw_rectangle_colour(camerax() - 10, cameray() - 10, camerax() + 700, cameray() + 500, make_color_rgb(110, 0, 12), make_color_rgb(110, 0, 12), make_color_rgb(255, 110, 20), make_color_rgb(255, 110, 20), false);
    draw_set_alpha(1);
    heatx += 1.5;
    draw_set_blend_mode(bm_add);
    draw_background_tiled_ext(bg_snowfall, heatx / 1.5, t * 6, 2, 2, make_color_rgb(255, 140, 40), ult * 0.5);
    draw_background_tiled_ext(bg_snowfall, heatx, t * 8, 2, 2, make_color_rgb(255, 70, 20), ult);
    draw_set_blend_mode(bm_normal);
}
if (walls > 0 && i_ex(obj_growtangle))
{
    // the walls are on fire (art/sr_fwall.png): flames lick in from every side of the box
    var wsp = scr_sr_art("sr_fwall", 6, 0, 0);
    var l = scr_sr_box_l() + 2, r = scr_sr_box_r() - 2, tt = scr_sr_box_t() + 2, b = scr_sr_box_b() - 2;
    var wy = 2 * walls, ti = 0;
    for (var xx = l; xx < r; xx += 32)
    {
        var ww = min(16, (r - xx) / 2);
        var fr = ((t div 4) + (ti * 2)) mod 6;
        draw_sprite_general(wsp, fr, 0, 0, ww, 12, xx, b - (12 * wy), 2, wy, 0, c_white, c_white, c_white, c_white, 1);
        draw_sprite_general(wsp, (fr + 3) mod 6, 0, 0, ww, 12, r - (xx - l), tt + (12 * wy), 2, wy, 180, c_white, c_white, c_white, c_white, 1);
        ti++;
    }
    for (var yy = tt; yy < b; yy += 32)
    {
        var wh = min(16, (b - yy) / 2);
        var fr2 = ((t div 4) + (ti * 2)) mod 6;
        draw_sprite_general(wsp, fr2, 0, 0, wh, 12, l + (12 * wy), yy, 2, wy, 270, c_white, c_white, c_white, c_white, 1);
        draw_sprite_general(wsp, (fr2 + 2) mod 6, 0, 0, wh, 12, r - (12 * wy), b - (yy - tt), 2, wy, 90, c_white, c_white, c_white, c_white, 1);
        ti++;
    }
}
if (cn_on)
{
    // attack 17: Ralsei's fire (art/sr_fbeam.png) straight across the screen at the box: a thin line of it flickers
    // across first, then it opens into a band as tall as the box with flames streaming through
    var bfr = (t div 2) mod 4;
    var sx = camerax() + 660, L = 700;
    if (cn_warn >= 0)
    {
        var wl2 = L * min(1, (cn_warn + 1) / 6);
        if (cn_warn < 22)
        {
            draw_set_blend_mode(bm_add);
            if ((cn_warn mod 2) == 0)
                scr_sr_fbeamline(sx, cn_y, 180, wl2, 0.5, merge_color(c_orange, c_red, 0.3), 0.9, bfr);
            else
                scr_sr_fbeamline(sx, cn_y, 180, wl2, 0.25, c_orange, 0.5, bfr);
            draw_set_blend_mode(bm_normal);
        }
        else
            scr_sr_fbeamline(sx, cn_y, 180, wl2, 0.5, c_white, 1, bfr);
    }
    if (cn_ang > 1)
    {
        var hh = cn_ang / 2, lx = camerax() - 20;
        var k = min(1, cn_ang / 40);
        var cmid = make_color_rgb(255, 130, 30), cedge = make_color_rgb(140, 12, 20);
        draw_set_blend_mode(bm_add);
        draw_primitive_begin(pr_trianglestrip);
        draw_vertex_colour(lx, cn_y - hh, cedge, 0.14 * k);
        draw_vertex_colour(sx, cn_y - hh, cedge, 0.14 * k);
        draw_vertex_colour(lx, cn_y, cmid, 0.34 * k);
        draw_vertex_colour(sx, cn_y, cmid, 0.34 * k);
        draw_vertex_colour(lx, cn_y + hh, cedge, 0.14 * k);
        draw_vertex_colour(sx, cn_y + hh, cedge, 0.14 * k);
        draw_primitive_end();
        // flames streaming through it
        for (var si = 0; si < 26; si++)
        {
            var fa = frac(abs(sin((si + 1) * 12.9898) * 43758.5453));
            var syy = cn_y + (((fa * 2) - 1) * hh * 0.92);
            var sd = ((t * (20 + ((si mod 4) * 5))) + (si * 131)) mod L;
            var sl = 40 + ((si mod 3) * 24);
            scr_sr_fbeamline(sx - sd, syy, 180, sl, 0.5, c_white, 0.75 * k, (bfr + si) mod 4);
        }
        // its burning edges, and the core
        scr_sr_fbeamline(sx, cn_y - hh, 180, L, 1, c_white, 0.9 * k, bfr);
        scr_sr_fbeamline(sx, cn_y + hh, 180, L, 1, c_white, 0.9 * k, (bfr + 2) mod 4);
        scr_sr_fbeamline(sx, cn_y, 180, L, 1.5, c_white, 0.25 * k, (bfr + 1) mod 4);
        draw_set_blend_mode(bm_normal);
    }
}
if (glow > 0 && i_ex(obj_heart))
{
    var lr = 52;
    with (obj_darkshape_light_aura)
        lr = radius;
    draw_set_blend_mode(bm_add);
    draw_set_alpha(glow * 0.18);
    draw_set_color(make_color_rgb(255, 250, 200));
    draw_circle(obj_heart.x + 10, obj_heart.y + 10, lr, false);
    draw_set_alpha(glow * 0.3);
    draw_circle(obj_heart.x + 10, obj_heart.y + 10, lr * 0.55, false);
    draw_set_alpha(1);
    draw_set_blend_mode(bm_normal);
    draw_set_color(c_white);
}
