if (timer < 10 || started)
    exit;
var cx = 320;
draw_set_alpha(0.85);
draw_set_color(c_black);
draw_rectangle(90, 110, 550, 350, false);
draw_set_alpha(1);
draw_set_color(c_white);
draw_rectangle(90, 110, 550, 350, true);
draw_set_font(fnt_mainbig);
draw_set_halign(fa_center);
draw_text(cx, 126, "SUSIE & RALSEI");
draw_set_font(fnt_main);
draw_set_color(c_gray);
draw_text(cx, 166, (variable_global_exists("sr_won") && global.sr_won) ? "THE END.   (again?)" : "Even Stronger - fight test build");
var rows = ["Start at:  < " + string(global.sr_start) + ". " + names[global.sr_start - 1] + " >", "Route:  < " + (global.sr_hard ? "Who do you think you are." : "Normal") + " >", "START"];
for (var i = 0; i < 3; i++)
{
    draw_set_color((sel == i) ? c_yellow : c_white);
    draw_text(cx, 212 + (i * 40), rows[i]);
}
draw_set_color(c_gray);
draw_text(cx, 322, "Arrows: choose   Z: start");
draw_set_halign(fa_left);
draw_set_color(c_white);
