var vx = camerax();
var vy = cameray();
if (red > 0)
{
    draw_set_alpha(red);
    draw_set_color(make_color_rgb(200, 0, 0));
    draw_rectangle(vx - 20, vy - 20, vx + 660, vy + 500, false);
    var sil = c_black;
    // the party, as black silhouettes; Kris swings where he stands
    if (killed == 0)
    with (obj_heroparent)
    {
        if (sprite_index < 0)
            continue;
        if (object_index == obj_herokris)
        {
            var since = other.t - other.lastswing;
            var spd = max(1, other.interval);
            var fr = (other.lastswing < 0) ? 0 : min(6, floor(since * 7 / max(4, spd)));
            draw_sprite_ext(spr_krisb_attack, fr, x, y, image_xscale, image_yscale, 0, sil, other.red);
        }
        else
            draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, sil, other.red);
    }
    for (var s = 0; s < 3; s++)
    {
        var m = global.monsterinstance[s];
        if (i_ex(m) && m.sprite_index >= 0 && global.monster[s] == 1)
        {
            var sh = (shk[s] > 0) ? random_range(-shk[s], shk[s]) : 0;
            draw_sprite_ext(m.sprite_index, m.image_index, m.x + sh, m.y, m.image_xscale, m.image_yscale, m.image_angle, sil, red);
        }
    }
    // the trio coming apart, still in silhouette
    with (obj_deathanim)
    {
        if (sprite_index >= 0 && t >= 1)
        {
            for (var i = 0; i <= xs; i += 1)
                for (var j = 0; j <= ys; j += 1)
                    draw_sprite_part_ext(sprite_index, image_index, bl[i][j], bh[i][j], bsize, bsize, bx[i][j], y + (j * bsize * imgy), imgx, imgy, sil, other.red * (1 - (bspeed[i][j] / 12)));
        }
    }
    draw_set_alpha(1);
}
// Kris's real slashes, on top of everything
for (var i = 0; i < array_length(fx); i++)
{
    var f = fx[i];
    draw_sprite_ext(spr_attack_cut1, min(4, floor(f[2] / 2)), f[0], f[1], 2, 2, 0, c_white, 1);
}
