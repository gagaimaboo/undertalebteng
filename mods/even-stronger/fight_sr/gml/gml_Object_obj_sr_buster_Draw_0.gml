var img = (life / 2) mod 7;
var spr = (col == c_red) ? spr_rudebuster_beam_red : spr_rudebuster_beam;
// trail
for (var i = 3; i >= 1; i--)
    draw_sprite_ext(spr, img, x + (i * spd * 0.9), y, -scale, scale, 0, c_white, fade * (0.25 / i));
if (col == c_red || col == -1)
    draw_sprite_ext(spr, img, x, y, -scale, scale, 0, c_white, fade);
else
{
    d3d_set_fog(true, col, 0, 0);
    draw_sprite_ext(spr, img, x, y, -scale, scale, 0, c_white, fade);
    d3d_set_fog(false, c_black, 0, 0);
    draw_set_blend_mode(bm_add);
    draw_sprite_ext(spr, img, x, y, -scale * 0.7, scale * 0.7, 0, c_white, fade * 0.6);
    draw_set_blend_mode(bm_normal);
}
