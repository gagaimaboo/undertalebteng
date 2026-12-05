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
    var tgx = (global.sr_soul == 1) ? 1 : boxsx, tgy = (global.sr_soul == 1) ? 1 : boxsy;
    with (obj_growtangle)
    {
        if (timer >= maxtimer)
        {
            image_xscale = lerp(image_xscale, tgx, 0.25);
            image_yscale = lerp(image_yscale, tgy, 0.25);
        }
    }
}
if (gq != undefined && array_length(gq) > 0 && g0 > 0 && t >= g0)
    scr_sr_grun(g0);
if (warn > 0)
    warn--;
// green: once the queue is out and every shot is blocked or landed, the turn ends (like Gerson's)
if (g0 > 0 && t > tend && t > g0 && gqi >= array_length(gq) && !instance_exists(obj_spearshot) && global.turntimer > 15)
    global.turntimer = 15;
// Burnt (Ralsei's fire): a little HP drains away after the hit, like KARMA
if (global.sr_burnt > 0 && (t mod 4) == 0)
{
    global.sr_burnt--;
    var who = mytarget;
    if (who < 0 || who > 2 || global.char[who] == 0 || global.hp[global.char[who]] <= 1)
        who = 0;
    var c = global.char[who];
    if (c > 0 && global.hp[c] > 1)
        global.hp[c] -= 1;
}
