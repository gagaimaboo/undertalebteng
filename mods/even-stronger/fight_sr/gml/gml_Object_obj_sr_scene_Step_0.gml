t++;
if (t < 30)
    exit;
if (!waiting)
{
    if (i >= array_length(lines))
    {
        global.battlemsg[0] = "* Ralsei steps in front of Susie.";
        global.mnfight = 2;
        instance_destroy();
        exit;
    }
    var ln = lines[i];
    global.typer = (ln[0] == 1) ? 74 : 75;
    msgset(0, ln[1]);
    var who = (ln[0] == 1) ? obj_sr_ralsei_enemy : obj_sr_susie_enemy;
    with (who)
        scr_enemyblcon(x - 10, y + 40, 10);
    if (i == 3)
    {
        with (obj_sr_ralsei_enemy)
            x -= 16;
    }
    waiting = 1;
    t = 30;
}
else if ((button1_p() && t > 45) || t > 220)
{
    with (obj_writer)
        instance_destroy();
    waiting = 0;
    i++;
    t = 22;
}
