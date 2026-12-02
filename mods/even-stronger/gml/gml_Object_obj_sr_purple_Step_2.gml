if (!i_ex(obj_heart) || !i_ex(obj_growtangle))
    exit;
var l = scr_sr_box_l(), r = scr_sr_box_r(), t = scr_sr_box_t(), b = scr_sr_box_b();
obj_heart.image_alpha = 0;
if (grid == 0)
{
    if (!init)
    {
        init = 1;
        ly = obj_heart.y + 10;
    }
    if (up_p() && lane > 0)
        lane--;
    if (down_p() && lane < (lanes - 1))
        lane++;
    var dest = t + (((b - t) * (lane + 1)) / (lanes + 1));
    ly = lerp(ly, dest, 0.45);
    if (abs(ly - dest) < 0.5)
        ly = dest;
    obj_heart.y = ly - 10;
}
else
{
    if (!init)
    {
        init = 1;
        lx = obj_heart.x + 10;
        ly = obj_heart.y + 10;
    }
    var mv = 0;
    if (left_p() && gx > 0) { gx--; mv = 1; }
    if (right_p() && gx < 3) { gx++; mv = 1; }
    if (up_p() && gy > 0) { gy--; mv = 1; }
    if (down_p() && gy < 3) { gy++; mv = 1; }
    // holding keeps stepping
    if (left_h() || right_h() || up_h() || down_h())
    {
        hold++;
        if (hold > 14 && (hold mod 6) == 0)
        {
            if (left_h() && gx > 0) gx--;
            if (right_h() && gx < 3) gx++;
            if (up_h() && gy > 0) gy--;
            if (down_h() && gy < 3) gy++;
        }
    }
    else
        hold = 0;
    var dx = l + (((r - l) * (gx + 0.5)) / 4), dy = t + (((b - t) * (gy + 0.5)) / 4);
    lx = lerp(lx, dx, 0.5);
    ly = lerp(ly, dy, 0.5);
    obj_heart.x = lx - 10;
    obj_heart.y = ly - 10;
}
