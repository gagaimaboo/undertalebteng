if (!i_ex(obj_growtangle))
    exit;
var l = scr_sr_box_l(), r = scr_sr_box_r(), t = scr_sr_box_t(), b = scr_sr_box_b();
draw_set_color(purple);
if (grid == 0)
{
    for (var i = 0; i < lanes; i++)
    {
        var yy = t + (((b - t) * (i + 1)) / (lanes + 1));
        draw_line_width(l + 4, yy, r - 4, yy, 2);
    }
}
else
{
    for (var i = 0; i < 4; i++)
    {
        var xx2 = l + (((r - l) * (i + 0.5)) / 4), yy2 = t + (((b - t) * (i + 0.5)) / 4);
        draw_line_width(xx2, t + 4, xx2, b - 4, 2);
        draw_line_width(l + 4, yy2, r - 4, yy2, 2);
    }
}
draw_set_color(c_white);
