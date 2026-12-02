if (stage == 4 && endt > 0)
{
    draw_set_alpha(min(1, endt / 30));
    draw_set_color(c_black);
    draw_rectangle(0, 0, 640, 480, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}
