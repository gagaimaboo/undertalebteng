timer++;
if (timer == 3)
{
    if (!i_ex(obj_mainchara))
        instance_create(1180, 230, obj_mainchara);
    global.interact = 1;
    global.facing = 1;
    snd_free_all();
}
if (timer < 10 || started)
{
    if (started)
    {
        started++;
        if (started == 12)
        {
            scr_sr_start();
            instance_destroy();
        }
    }
    exit;
}
if (up_p())
{
    sel = (sel + 2) % 3;
    snd_play(snd_menumove);
}
if (down_p())
{
    sel = (sel + 1) % 3;
    snd_play(snd_menumove);
}
if (sel == 0 && left_p())
{
    global.sr_start = (global.sr_start == 1) ? 19 : (global.sr_start - 1);
    snd_play(snd_menumove);
}
if (sel == 0 && right_p())
{
    global.sr_start = (global.sr_start == 19) ? 1 : (global.sr_start + 1);
    snd_play(snd_menumove);
}
if (sel == 1 && (left_p() || right_p()))
{
    global.sr_hard = !global.sr_hard;
    snd_play(snd_menumove);
}
if (button1_p() && sel == 2)
{
    snd_play(snd_select);
    started = 1;
}
