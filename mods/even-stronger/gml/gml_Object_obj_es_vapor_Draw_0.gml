if (!sprite_exists(sprite_index))
{
    instance_destroy();
    exit;
}
var w = sprite_get_width(sprite_index);
var h = sprite_get_height(sprite_index);
var sc = image_xscale;
if (!is_array(rows))
{
    // which pixels are there, row by row, as runs [start, length] (scr_newvapordata's job)
    rows = [];
    var s = surface_create(w, h);
    surface_set_target(s);
    draw_clear_alpha(c_black, 0);
    draw_sprite_ext(sprite_index, image_index, sprite_get_xoffset(sprite_index), sprite_get_yoffset(sprite_index), 1, 1, 0, c_white, 1);
    surface_reset_target();
    var b = buffer_create(w * h * 4, buffer_fixed, 1);
    buffer_get_surface(b, s, 0);
    for (var r = 0; r < h; r++)
    {
        var runs = [];
        var st = -1;
        for (var c = 0; c <= w; c++)
        {
            var a = (c < w) ? buffer_peek(b, (((r * w) + c) * 4) + 3, buffer_u8) : 0;
            if (a > 40 && st < 0)
                st = c;
            if (a <= 40 && st >= 0)
            {
                array_push(runs, [st, c - st]);
                st = -1;
            }
        }
        array_push(rows, runs);
    }
    buffer_delete(b);
    surface_free(s);
}
// what is left of the sprite, below the line
if (line < h)
    draw_sprite_part_ext(sprite_index, image_index, 0, line, w, h - line, x, y + (line * sc), sc, image_yscale, c_white, image_alpha);
if (!finishedreading)
{
    repeat (4)
    {
        if (line >= h)
        {
            finishedreading = 1;
            break;
        }
        var runs = rows[line];
        for (var k = 0; k < array_length(runs); k++)
        {
            var ru = runs[k];
            for (var q = 0; q < ru[1]; q++)
                array_push(specks, [x + ((ru[0] + q) * sc), y + (line * sc), random(4) - 2, 0, random(0.5) + 0.2]);
        }
        line++;
    }
}
draw_set_color(c_white);
for (var i = 0; i < array_length(specks); i++)
{
    var p = specks[i];
    draw_rectangle(p[0], p[1], (p[0] + sc) - 1, (p[1] + sc) - 1, false);
}
