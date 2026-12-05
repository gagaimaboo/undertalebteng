t++;
var face = (x < obj_growtangle.x) ? 1 : -1;
var spr = spr_susieb_attackready;
var ox = sprite_get_xoffset(spr), w = sprite_get_width(spr);
var dx = (face == 1) ? (x - 40) : (x + 40);
d3d_set_fog(true, c_white, 0, 0);
draw_sprite_ext(spr, 0, dx, y - 40, 2 * face, 2, 0, c_white, max(0, 1 - (t / 5)));
d3d_set_fog(false, c_black, 0, 0);
