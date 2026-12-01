// the soul's color: Chapter 2's heart sprite is red, so it's hidden and redrawn here in green or purple
if (!i_ex(obj_heart) || global.sr_soul == 0)
    exit;
var c = (global.sr_soul == 1) ? make_color_rgb(0, 192, 0) : make_color_rgb(213, 53, 217);
d3d_set_fog(true, c, 0, 0);
draw_sprite_ext(obj_heart.sprite_index, 0, obj_heart.x, obj_heart.y, 1, 1, 0, c_white, 1);
d3d_set_fog(false, c_black, 0, 0);
