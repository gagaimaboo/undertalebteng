if (!variable_global_exists("es_black") || global.es_black <= 0)
    exit;
draw_set_alpha(global.es_black);
draw_set_color(c_black);
draw_rectangle(camerax() - 20, cameray() - 20, camerax() + 680, cameray() + 520, false);
draw_set_alpha(1);
