// Susie runs the fight: the talk, which attack, the HP gates
siner += 1;
if (variable_global_exists("es_srnerf") && global.es_srnerf == 1)
{
    global.es_srnerf = 0;
    scr_es_sr_ringnerf();
}
// while she's down she can't be targeted
if (global.sr_phase == 1 && global.monster[myself] == 1)
    global.monster[myself] = 0;
if (posetimer > 0)
{
    posetimer--;
    if (posetimer == 0)
        pose = 0;
}
if (global.sr_susiedown && global.sr_phase >= 1 && global.sr_phase < 3 && pose != 2 && pose != 1)
    pose = 3;
if (scr_isphase("enemytalk") && talked == 0)
{
    scr_randomtarget();
    if (!instance_exists(obj_darkener))
        instance_create(0, 0, obj_darkener);
    // she gets back up for the barrage
    if (global.sr_attack == 18 && global.sr_phase == 1)
    {
        global.sr_phase = 2;
        global.sr_susiedown = 0;
        global.monster[0] = 1;
        global.monsterhp[0] = max(1, floor(global.monstermaxhp[0] * 0.3));
        pose = 0;
    }
    // Susie's finale happened: the cutscene runs in the next talk phase instead of a balloon
    if (global.sr_ending)
    {
        global.sr_phase = 3;
        instance_create(0, 0, obj_sr_ending);
    }
    else if (global.sr_attack >= 13 && global.sr_phase == 0)
    {
        global.sr_phase = 1;
        instance_create(0, 0, obj_sr_scene);
    }
    else
    {
        var ln = scr_sr_line(global.sr_attack);
        var who = (ln[0] == 1) ? obj_sr_ralsei_enemy : obj_sr_susie_enemy;
        global.typer = (ln[0] == 1) ? 74 : 75;
        msgset(0, ln[1]);
        with (who)
            scr_enemyblcon(x - 10, y + 40, 10);
    }
    talked = 1;
    talktimer = 0;
}
if (talked == 1 && scr_isphase("enemytalk"))
{
    rtimer = 0;
    if (!i_ex(obj_sr_scene) && !i_ex(obj_sr_ending))
        scr_blconskip(15);
    if (scr_isphase("bullets"))
    {
        if (!instance_exists(obj_moveheart))
            scr_moveheart();
        if (!instance_exists(obj_growtangle))
            instance_create(camerax() + 320, cameray() + 170, obj_growtangle);
    }
}
if (scr_isphase("bullets") && attacked == 0 && global.sr_phase < 3)
{
    rtimer += 1;
    // after a cutscene the talk phase ended without the usual setup: make sure the soul and box are there
    if (rtimer == 1)
    {
        if (!instance_exists(obj_moveheart) && !instance_exists(obj_heart))
            scr_moveheart();
        if (!instance_exists(obj_growtangle))
            instance_create(camerax() + 320, cameray() + 170, obj_growtangle);
    }
    if (rtimer == 12)
    {
        var a = instance_create(0, 0, obj_sr_atk);
        a.atk = global.sr_attack;
        a.mytarget = mytarget;
        global.monsterattackname[myself] = "SR" + string(global.sr_attack);
        global.battlemsg[0] = scr_sr_flavor();
        attacked = 1;
    }
    else
    {
        scr_turntimer(120);
    }
}
if (global.myfight == 3)
{
    xx = camerax();
    yy = cameray();
    if (acting == 1 && actcon == 0)
    {
        actcon = 1;
        msgset(0, global.sr_hard ? "* SUSIE - AT " + string(global.monsterat[myself]) + " DF 2&* She's not afraid of you.&* ...She's afraid FOR them./%" : "* SUSIE - AT " + string(global.monsterat[myself]) + " DF 2&* Your best friend.&* Standing in your way./%");
        scr_battletext_default();
    }
    if (actcon == 1 && !instance_exists(obj_writer))
        scr_nextact();
}
