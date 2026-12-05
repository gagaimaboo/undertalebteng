// obj_frozennpc's look, in its order: the part, then pale-ice copies offset by 2 over it, then a pale additive glaze
for (var i = 0; i < array_length(parts); i++)
{
    if (!i_ex(parts[i]))
        continue;
    var p = parts[i];
    if (p.object_index == obj_forcefield || !p.visible || p.sprite_index < 0 || (p.x == 0 && p.y == 0))
        continue;
    var spr = p.sprite_index;
    var ii = p.image_index;
    var sx = p.image_xscale;
    var sy = p.image_yscale;
    var ang = p.image_angle;
    var al = p.image_alpha;
    draw_sprite_ext(spr, ii, p.x, p.y, sx, sy, ang, p.image_blend, al);
    d3d_set_fog(true, icecolor, 0, 0);
    draw_sprite_ext(spr, ii, p.x - 2, p.y - 2, sx, sy, ang, c_blue, al * 0.8);
    draw_sprite_ext(spr, ii, p.x + 2, p.y - 2, sx, sy, ang, c_blue, al * 0.4);
    draw_sprite_ext(spr, ii, p.x - 2, p.y + 2, sx, sy, ang, c_blue, al * 0.4);
    draw_sprite_ext(spr, ii, p.x + 2, p.y + 2, sx, sy, ang, c_blue, al * 0.8);
    d3d_set_fog(false, c_white, 0, 0);
    draw_set_blend_mode(bm_add);
    draw_sprite_ext(spr, ii, p.x, p.y, sx, sy, ang, icecolor, al * 0.4);
    draw_set_blend_mode(bm_normal);
}
