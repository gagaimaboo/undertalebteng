if (!scr_es_on())
    exit;
if (room != lastroom)
{
    lastroom = room;
    roomtimer = 0;
}
roomtimer++;
if (roomtimer == 2)
    scr_es_roomstart();
scr_es_cyber_music_tick();
scr_es_city_music_tick();
scr_es_noelle_art_tick();
scr_es_mice_tick();
scr_es_icecars_tick();
scr_es_titan_overworld_tick();
// Berdly always dies on the rollercoaster: a save from before that was tracked gets it (and LV 3) here
if (global.plot >= 70 && global.flag[2456] == 0)
    scr_es_berdly_lv(1);
if (global.flag[2455] == 1)
{
    with (obj_caterpillarchara)
    {
        if (name == "noelle" && dsprite != spr_noelle_walk_down_sad_dw)
            scr_es_noelle_sad_sprites();
    }
}
// enemies come in with their guard up: +20% HP (Queen gets +10% in her own fight)
if (instance_exists(obj_battlecontroller) && global.fighting == 1)
{
    if (buffed == 0)
    {
        buffed = 1;
        var mul = (global.flag[2451] == 1) ? 1.1 : 1.2;
        for (var i = 0; i < 3; i++)
        {
            // (not the knight: its 9500 is exact; nor Susie and Ralsei, theirs are tuned by hand)
            if (!scr_es_knightfight() && !scr_es_srfight() && global.monster[i] == 1 && global.monsterhp[i] > 0 && global.monsterhp[i] >= global.monstermaxhp[i])
            {
                global.monstermaxhp[i] = ceil(global.monstermaxhp[i] * mul);
                global.monsterhp[i] = global.monstermaxhp[i];
            }
        }
        scr_es_setspells();
    }
    if (global.mnfight != 2)
        scr_es_addkrisacts();
    // Queen warned everyone about you: every enemy is on guard, like Ralsei's Warn in Chapter 1
    for (var w = 0; w < 3; w++)
    {
        if (global.monster[w] == 1 && global.monstercomment[w] != "(Warned)")
            global.monstercomment[w] = "(Warned)";
    }
    // count the trio's turns (Kris snaps after three)
    if (instance_exists(obj_sweet_enemy) && variable_global_exists("es_sweet_turns"))
    {
        if (!variable_instance_exists(id, "lastmn"))
            lastmn = global.mnfight;
        if (lastmn == 2 && global.mnfight != 2)
            global.es_sweet_turns++;
        lastmn = global.mnfight;
    }
    // ...and attack 5% faster (3% for Queen)
    var want = (global.mnfight == 2) ? ((global.flag[2451] == 1) ? 30.9 : 31.5) : 30;
    if (room_speed != want && (want != 30 || fast == 1))
    {
        room_speed = want;
        fast = (want != 30);
    }
}
else
{
    buffed = 0;
    if (variable_global_exists("es_flv"))
        global.es_flv = "";
    if (fast == 1)
    {
        room_speed = 30;
        fast = 0;
    }
}
