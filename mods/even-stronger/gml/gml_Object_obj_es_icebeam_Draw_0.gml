if (!sprite_exists(sprite_index))
    exit;
var w = sprite_get_width(sprite_index);
var h = sprite_get_height(sprite_index);
if (con == 0)
{
    // obj_frozennpc: petrify, then the ice rises from the bottom
    if (!sounded)
    {
        sounded = 1;
        snd_play(snd_petrify);
    }
    draw_self();
    if (timer < 1)
        timer += 0.05;
    var t = h - (timer * h);
    d3d_set_fog(true, icecolor, 0, 0);
    draw_sprite_part_ext(sprite_index, 0, 0, t, w, h - t, x - 2, (y - 2) + t, 1, 1, c_blue, 0.8);
    draw_sprite_part_ext(sprite_index, 0, 0, t, w, h - t, x + 2, (y - 2) + t, 1, 1, c_blue, 0.4);
    draw_sprite_part_ext(sprite_index, 0, 0, t, w, h - t, x - 2, y + 2 + t, 1, 1, c_blue, 0.4);
    draw_sprite_part_ext(sprite_index, 0, 0, t, w, h - t, x + 2, y + 2 + t, 1, 1, c_blue, 0.8);
    d3d_set_fog(false, c_white, 0, 0);
    draw_set_blend_mode(bm_add);
    draw_sprite_part_ext(sprite_index, 0, 0, t, w, h - t, x, y + t, 1, 1, icecolor, 0.4);
    draw_set_blend_mode(bm_normal);
}
if (con == 1)
{
    // it shatters: the frozen beam breaks into chunks that fly apart and fade
    if (array_length(pieces) == 0)
    {
        var n = 12;
        var pw = max(8, ceil((bx1 - bx0) / n));
        for (var i = 0; i < n; i++)
        {
            var px = bx0 + (i * pw);
            for (var j = 0; j < 2; j++)
            {
                var ph = ceil((by1 - by0) / 2);
                var py = by0 + (j * ph);
                array_push(pieces, [px, py, pw, ph, 0, 0, random_range(-4, 4), random_range(-7, -1) + (j * 4), random_range(-8, 8), 0]);
            }
        }
    }
    st++;
    var a = 1 - (st / 40);
    for (var k = 0; k < array_length(pieces); k++)
    {
        var p = pieces[k];
        p[4] += p[6];
        p[5] += p[7];
        p[7] += 0.4;
        p[9] += p[8];
        pieces[k] = p;
        d3d_set_fog(true, icecolor, 0, 0);
        draw_sprite_general(sprite_index, 0, p[0], p[1], p[2], p[3], x + p[0] + p[4], y + p[1] + p[5], 1, 1, p[9], c_white, c_white, c_white, c_white, a);
        d3d_set_fog(false, c_white, 0, 0);
    }
    if (st >= 40)
    {
        sprite_delete(sprite_index);
        instance_destroy();
    }
}
