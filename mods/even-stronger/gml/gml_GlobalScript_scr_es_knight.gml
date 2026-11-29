// The rollercoaster's second half: Berdly's car fight, the Roaring Knight, BlackKnife.

// encounter 240 (called from scr_encountersetup, where xx/yy are the view corner)
function scr_es_knight_encounter()
{
    global.monsterinstancetype[0] = obj_knight_enemy;
    global.monstertype[0] = 240;
    global.monstermakex[0] = xx + 425;
    global.monstermakey[0] = yy + 78;
    global.monstertype[1] = 0;
    global.monstertype[2] = 0;
    global.battlemsg[0] = "* The Roaring Knight.";
}

// weapon 23 (called from scr_weaponinfo)
function scr_es_blackknife_info()
{
    weaponnametemp = "BlackKnife";
    weapondesctemp = "The Roaring Knight's sword.#InTheDark: take 5% less in boss fights, 2% elsewhere.";
    wmessage2temp = "...Kris. Where'd you get that.";
    wmessage3temp = "That's... not yours, Kris...";
    wmessage4temp = "(It hums when I hold it...)";
    weaponattemp = 20;
    weapondftemp = 3;
    weaponmagtemp = 0;
    weaponboltstemp = 1;
    weaponstyletemp = "?";
    weapongrazeamttemp = 0;
    weapongrazesizetemp = 0;
    weaponchar1temp = 1;
    weaponchar2temp = 0;
    weaponchar3temp = 0;
    weaponchar4temp = 0;
    weaponicontemp = 1;
    weaponabilityicontemp = 7;
    weaponabilitytemp = "InTheDark";
    value = 0;
}

// Kris takes the sword and equips it (the old weapon goes to the bag)
function scr_es_get_blackknife()
{
    var old = global.charweapon[1];
    if (old == 23)
        exit;
    global.charweapon[1] = 23;
    global.flag[2471] = 1;
    if (old != 0)
        scr_weaponget(old);
    scr_weaponinfo_mine();
}

// the knight's stats (its own Chapter 3 setup knows a different party): 9500 HP, caught off guard at 50%
function scr_es_knight_stats()
{
    global.monstername[myself] = "Knight";
    global.monstermaxhp[myself] = 9500;
    global.monsterhp[myself] = 9500;
    global.monsterat[myself] = 22;
    global.monsterdf[myself] = 0;
    global.monsterexp[myself] = 0;
    global.monstergold[myself] = 0;
    global.sparepoint[myself] = 0;
    global.mercymod[myself] = 0;
    global.mercymax[myself] = 100;
    global.canact[myself][0] = 1;
    global.actname[myself][0] = "Check";
    global.actdesc[myself][0] = "Useless#analysis";
}

// ---- tearing a battle down by hand ----
function scr_es_battle_teardown()
{
    instance_activate_object(obj_battlecontroller);
    with (obj_darkener)
        instance_destroy();
    // the knight's own Chapter 3 ending fades to white: hold it, then fade back into the scene
    if (instance_exists(obj_fadeout))
    {
        with (obj_fadeout)
            instance_destroy();
        instance_create(0, 0, obj_es_whitein);
    }
    with (obj_es_kdbc)
        instance_destroy();
    with (obj_es_boomfx)
        instance_destroy();
    scr_es_queen_teardown();
}

function scr_es_coaster_teardown()
{
    with (o_coaster_controller)
        instance_destroy();
    with (o_coaster_hero_back)
        instance_destroy();
    with (o_coaster_hero)
        instance_destroy();
    with (o_coaster_berdly)
        instance_destroy();
    with (o_berdly_hide_intro_markers)
        instance_destroy();
    with (obj_dbulletcontroller)
        instance_destroy();
    scr_es_battle_teardown();
}

// a screen shake that never errors (obj_shake can remove itself if another one is running)
function scr_es_shake(_sx, _sy, _sp)
{
    with (instance_create(0, 0, obj_shake))
    {
        shakex = _sx;
        shakey = _sy;
        shakespeed = _sp;
    }
}

// Chapter 1's Red Buster / Dual Heal start: snd_boost, Kris's SOUL shines in his chest, Kris flashes.
// In the knight fight Kris sits in his kart, so it shines there.
function scr_es_soulshine()
{
    var who = noone;
    if (instance_exists(obj_herokris))
        who = instance_find(obj_herokris, 0);
    with (obj_ch2_scene11a)
    {
        if (variable_instance_exists(id, "coaster_kris") && i_ex(coaster_kris) && coaster_kris.actor != -1 && i_ex(coaster_kris.actor))
            who = coaster_kris.actor;
    }
    if (who == noone)
        exit;
    snd_play(snd_boost);
    var a = instance_create(who.x + 30, who.y + 50, obj_animation);
    with (a)
    {
        depth = -20;
        image_index = 0;
        image_xscale = 2;
        image_yscale = 2;
        image_speed = 1;
        sprite_index = spr_soulshining;
    }
    with (who)
        scr_oflash();
}

// Runs in the knight after it picks its attack (its Other_10). Chapter 3's knight never reaches
// attacks 0, 3, 4, 6, 7, 10, 12, 16, 17 and 20 (phase 1 ends at turn 5, and the rest are never
// picked at all). Every other turn one of them replaces the regular pick, in this order, then
// they come around again a bit harder. The roar (9) and its charge-up (-1) are never replaced.
function scr_es_knight_pick()
{
    if (!variable_instance_exists(id, "es_kt"))
    {
        es_kt = 0;
        es_ki = 0;
    }
    // test hook: force one (99 = attack 0)
    if (variable_global_exists("es_kforce") && global.es_kforce != 0)
    {
        myattackchoice = (global.es_kforce == 99) ? 0 : global.es_kforce;
        difficulty = 0;
        exit;
    }
    if (phase == 4 || myattackchoice == -1 || myattackchoice == 9)
        exit;
    es_kt++;
    if ((es_kt % 2) == 0)
    {
        var extra = [12, 0, 16, 3, 10, 4, 17, 6, 7, 20];
        myattackchoice = extra[es_ki % array_length(extra)];
        difficulty = (es_ki >= array_length(extra)) ? 1 : 0;
        es_ki++;
    }
}
