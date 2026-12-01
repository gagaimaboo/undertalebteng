siner += 1;
if (posetimer > 0)
{
    posetimer--;
    if (posetimer == 0)
        pose = 0;
}
if (global.sr_ralseidown && global.sr_phase < 3 && pose == 0)
    pose = 3;
if (global.myfight == 3)
{
    xx = camerax();
    yy = cameray();
    if (acting == 1 && actcon == 0)
    {
        actcon = 1;
        msgset(0, (global.sr_phase == 0) ? "* RALSEI - AT " + string(global.monsterat[myself]) + " DF 1&* Hiding behind Susie.&* Attacks can't reach him./%" : "* RALSEI - AT " + string(global.monsterat[myself]) + " DF 1&* He'll protect her&  with everything he has./%");
        scr_battletext_default();
    }
    if (actcon == 1 && !instance_exists(obj_writer))
        scr_nextact();
}
