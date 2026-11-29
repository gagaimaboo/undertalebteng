// the blackout while Noelle freezes the puzzle
if (con == 3)
{
    var a = 0;
    if (timer < 15)
        a = timer / 15;
    else if (timer < 35)
        a = 1;
    else
        a = max(0, (55 - timer) / 20);
    if (a > 0)
    {
        draw_set_alpha(a);
        draw_set_color(c_black);
        draw_rectangle(camerax() - 10, cameray() - 10, camerax() + 660, cameray() + 500, false);
        draw_set_alpha(1);
    }
}
