if (!sprite_exists(sprite_index))
    exit;
var sw = sprite_get_width(sprite_index);
var sh = sprite_get_height(sprite_index);
var w = sw * image_xscale;
var h = sh * image_yscale;
var bx = x - (sprite_get_xoffset(sprite_index) * image_xscale);
var by = y - (sprite_get_yoffset(sprite_index) * image_yscale);
var melt = clamp(t / 50, 0, 1);
var green = clamp(t / 20, 0, 1);
var fade = clamp((140 - t) / 40, 0, 1);
// the puddle spreads under it, then dries up
var pw = (w / 38) * (0.4 + (0.9 * clamp(t / 60, 0, 1)));
draw_sprite_ext(spud, 0, bx + (w / 2), by + h, pw, max(1, image_yscale), 0, c_white, 0.9 * fade);
// the body sags into the puddle: squashed from the top, wider at the bottom, greener as it goes
if (melt < 1)
{
    var ys = image_yscale * (1 - melt);
    var xs = image_xscale * (1 + (melt * 0.5));
    var dx = bx - (((xs - image_xscale) * sw) / 2);
    var dy = (by + h) - (sh * ys);
    draw_sprite_part_ext(sprite_index, image_index, 0, 0, sw, sh, dx, dy, xs, ys, merge_color(c_white, acid, green), 1);
    d3d_set_fog(true, acid, 0, 0);
    draw_sprite_part_ext(sprite_index, image_index, 0, 0, sw, sh, dx, dy, xs, ys, c_white, green * 0.55);
    d3d_set_fog(false, c_black, 0, 0);
}
for (var i = 0; i < array_length(drips); i++)
{
    var d = drips[i];
    draw_sprite_ext(sdrip, d[2], d[0], d[1], 2, 2, 0, c_white, fade);
}
for (var i = 0; i < array_length(bubbles); i++)
{
    var b = bubbles[i];
    draw_sprite_ext(sbub, floor(b[2]), b[0], b[1], 2, 2, 0, c_white, fade);
}
