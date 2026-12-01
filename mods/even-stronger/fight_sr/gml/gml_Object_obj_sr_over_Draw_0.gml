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
    // the Roaring Knight's ground fire, along every wall of the box
    var l = scr_sr_box_l(), r = scr_sr_box_r(), tt = scr_sr_box_t(), b = scr_sr_box_b();
    var n = sprite_get_number(spr_rk_split_flame), sw = 75 * 0.5;
    for (var xx = l; xx < r; xx += sw)
    {
        draw_sprite_ext(spr_rk_split_flame, (t / 4 + xx) mod n, xx, b, 0.5, 0.5 * walls, 0, c_white, walls);
        draw_sprite_ext(spr_rk_split_flame, (t / 4 + xx) mod n, xx + sw, tt, 0.5, -0.5 * walls, 180, c_white, walls);
    }
    for (var yy = tt; yy < b; yy += sw)
    {
        draw_sprite_ext(spr_rk_split_flame, (t / 4 + yy) mod n, l, yy, 0.5, 0.5 * walls, -90, c_white, walls);
        draw_sprite_ext(spr_rk_split_flame, (t / 4 + yy) mod n, r, yy + sw, 0.5, 0.5 * walls, 90, c_white, walls);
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
