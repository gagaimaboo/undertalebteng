t++;
if (black > 0)
{
    draw_set_alpha(black);
    draw_set_color(c_black);
    draw_rectangle(camerax() - 10, cameray() - 10, camerax() + 650, cameray() + 490, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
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
    // Ralsei's beam (art/sr_fbeam.png), the way the Roaring Knight points his sword: first a thin line of fire
    // flickers across, then it opens into a cone of fire with flames streaming out of it
    var bfr = (t div 2) mod 4;
    if (cn_warn >= 0)
    {
        var wl2 = 760 * min(1, (cn_warn + 1) / 6);
        if (cn_warn < 22)
        {
            draw_set_blend_mode(bm_add);
            if ((cn_warn mod 2) == 0)
                scr_sr_fbeamline(cn_x, cn_y, cn_dir, wl2, 0.5, merge_color(c_orange, c_red, 0.3), 0.9, bfr);
            else
                scr_sr_fbeamline(cn_x, cn_y, cn_dir, wl2, 0.25, c_orange, 0.5, bfr);
            draw_set_blend_mode(bm_normal);
        }
        else
            scr_sr_fbeamline(cn_x, cn_y, cn_dir, wl2, 0.5, c_white, 1, bfr);
    }
    if (cn_ang > 0.5)
    {
        var half = cn_ang / 2, L = 760;
        var k = min(1, cn_ang / 20);
        draw_set_blend_mode(bm_add);
        draw_primitive_begin(pr_trianglelist);
        draw_vertex_colour(cn_x, cn_y, make_color_rgb(255, 120, 20), 0.4 * k);
        draw_vertex_colour(cn_x + lengthdir_x(L, cn_dir + half), cn_y + lengthdir_y(L, cn_dir + half), make_color_rgb(120, 10, 20), 0.07 * k);
        draw_vertex_colour(cn_x + lengthdir_x(L, cn_dir - half), cn_y + lengthdir_y(L, cn_dir - half), make_color_rgb(120, 10, 20), 0.07 * k);
        draw_vertex_colour(cn_x, cn_y, make_color_rgb(255, 210, 60), 0.25 * k);
        draw_vertex_colour(cn_x + lengthdir_x(L, cn_dir + (half * 0.4)), cn_y + lengthdir_y(L, cn_dir + (half * 0.4)), make_color_rgb(200, 40, 10), 0.03 * k);
        draw_vertex_colour(cn_x + lengthdir_x(L, cn_dir - (half * 0.4)), cn_y + lengthdir_y(L, cn_dir - (half * 0.4)), make_color_rgb(200, 40, 10), 0.03 * k);
        draw_primitive_end();
        // flames streaming out through it
        for (var si = 0; si < 22; si++)
        {
            var fa = frac(abs(sin((si + 1) * 12.9898) * 43758.5453));
            var sa = cn_dir + (((fa * 2) - 1) * half * 0.94);
            var sd = ((t * (18 + (si mod 4) * 4)) + (si * 131)) mod L;
            var sl = 40 + ((si mod 3) * 24);
            scr_sr_fbeamline(cn_x + lengthdir_x(sd, sa), cn_y + lengthdir_y(sd, sa), sa, sl, 0.5, c_white, 0.75 * k * min(1, sd / 40), (bfr + si) mod 4);
        }
        // its burning edges, and the core
        scr_sr_fbeamline(cn_x, cn_y, cn_dir + half, L, 1, c_white, 0.9 * k, bfr);
        scr_sr_fbeamline(cn_x, cn_y, cn_dir - half, L, 1, c_white, 0.9 * k, (bfr + 2) mod 4);
        scr_sr_fbeamline(cn_x, cn_y, cn_dir, L, 1.5, c_white, 0.25 * k, (bfr + 1) mod 4);
        draw_set_blend_mode(bm_normal);
    }
    // the light in his hand
    var msp = scr_sr_art("sr_fstar", 4, 16, 16);
    draw_set_blend_mode(bm_add);
    draw_sprite_ext(msp, 1, cn_x, cn_y, 0.9 + (0.15 * sin(t / 2)), 0.9 + (0.15 * sin(t / 2)), t * 4, c_orange, 0.6);
    draw_set_blend_mode(bm_normal);
    draw_sprite_ext(msp, (t div 3) mod 2 * 3, cn_x, cn_y, 0.5, 0.5, -t * 6, c_white, 1);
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
