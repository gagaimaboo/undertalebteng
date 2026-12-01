t++;
if (t == 1)
{
    scr_sr_atk_setup();
    global.turntimer = dur;
    scr_sr_log("atk " + string(atk) + " start dur=" + string(dur));
}
if (t > 3 && (global.turntimer <= 0 || !scr_isphase("bullets")))
{
    instance_destroy();
    exit;
}
scr_sr_atk_tick();
// Gerson's soul gets Gerson's small box
if (i_ex(obj_growtangle) && t > 2)
{
    var tgt = (global.sr_soul == 1) ? 1 : boxs;
    with (obj_growtangle)
    {
        if (timer >= maxtimer)
        {
            image_xscale = lerp(image_xscale, tgt, 0.25);
            image_yscale = lerp(image_yscale, tgt, 0.25);
        }
    }
}
if (gq != undefined && array_length(gq) > 0 && g0 > 0 && t >= g0)
    scr_sr_grun(g0);
if (warn > 0)
    warn--;
