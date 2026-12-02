if (red > 0)
{
    draw_set_alpha(red);
    draw_set_color(make_color_rgb(200, 0, 0));
    draw_rectangle(camerax() - 20, cameray() - 20, camerax() + 680, cameray() + 520, false);
    draw_set_alpha(1);
    // everyone, as black silhouettes
    with (obj_actor)
    {
        if (visible && sprite_index >= 0)
        {
            var ox = (id == other.ra && other.rshk > 0) ? random_range(-other.rshk, other.rshk) : 0;
            draw_sprite_ext(sprite_index, image_index, x + ox, y, image_xscale, image_yscale, image_angle, c_black, other.red);
        }
    }
}
// Kris's cuts, white, on top of everything
for (var i = 0; i < array_length(fx); i++)
{
    var f = fx[i];
    draw_sprite_ext(spr_attack_cut1, min(4, floor(f[2] / 2)), f[0], f[1], 2, 2, 0, c_white, 1);
}
