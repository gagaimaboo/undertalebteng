// telegraph: the side of the box something big is about to come from flashes
if (warn > 0 && i_ex(obj_growtangle))
{
    var a = (warn mod 6) < 3 ? 0.5 : 0.2;
    draw_set_alpha(a);
    draw_set_color(warncol);
    var l = scr_sr_box_l(), r = scr_sr_box_r(), tt = scr_sr_box_t(), b = scr_sr_box_b();
    if (warnside == 0)
        draw_rectangle(r - 16, tt, r, b, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}
