r += 4;
a -= 0.06;
if (a <= 0)
{
    instance_destroy();
    exit;
}
draw_set_alpha(a);
draw_set_color(col);
draw_circle(x, y, r, true);
draw_circle(x, y, r + 1, true);
draw_circle(x, y, r * 0.6, true);
draw_set_alpha(1);
draw_set_color(c_white);
