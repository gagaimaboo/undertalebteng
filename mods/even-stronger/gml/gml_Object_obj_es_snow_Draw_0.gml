// Chapter 3's obj_dw_ch3_tvsnow layers, heavier: more opaque, plus two extra layers
if (view_current == 0)
{
    var xpos = camerax() * 0.75;
    timer++;
    draw_sprite_tiled_ext(bg_snowfall, 0, xpos + ceil((timer / 12) + (sin(timer / 48) * 18)), timer / 6, 1, 1, c_white, 0.2);
    draw_sprite_tiled_ext(bg_snowfall, 0, xpos + ceil((timer / 13) + (sin(timer / 57) * 18)), timer / 7, 1, 1, c_white, 0.2);
    draw_sprite_tiled_ext(bg_snowfall, 0, xpos + ceil((timer / 14) + (sin(timer / 64) * 18)), timer / 8, 0.5, 0.5, c_white, 0.2);
    draw_sprite_tiled_ext(bg_snowfall, 0, (xpos * 1.2) + 37 + ceil((timer / 10) + (sin(timer / 41) * 22)), (timer / 4.5) + 53, 1, 1, c_white, 0.15);
    draw_sprite_tiled_ext(bg_snowfall, 0, (xpos * 0.9) + 91 + ceil((timer / 16) + (sin(timer / 70) * 14)), (timer / 9) + 131, 0.75, 0.75, c_white, 0.15);
}
