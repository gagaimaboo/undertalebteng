// DT Chapter 2: Even Stronger - Chapter 4's Titan Spawns, copied from the player's own Chapter 4
// (transplant4.txt): its battle object, darkness, Brighten / BANISH and its dark-shape attacks.
// They replace some of the city's later encounters, and they're what you run over on the first car ride.

// the city encounters they take over (their overworld encounter flags)
function scr_es_titan_flag(_f)
{
    return _f == 534 || _f == 535 || _f == 553 || _f == 554 || _f == 570;
}

// scr_encountersetup, encounter 241 (one) / 242 (two), as Chapter 4 lays them out
function scr_es_titan_encounter(_two)
{
    global.monsterinstancetype[0] = obj_titan_spawn_enemy;
    global.monstertype[0] = 109;
    global.monstermakex[0] = xx + 460;
    global.monstermakey[0] = yy + (_two ? 38 : 110);
    if (_two)
    {
        global.monsterinstancetype[1] = obj_titan_spawn_enemy;
        global.monstertype[1] = 109;
        global.monstermakex[1] = xx + 460;
        global.monstermakey[1] = yy + 198;
    }
    else
        global.monstertype[1] = 0;
    global.monstertype[2] = 0;
    global.battlemsg[0] = "* Darkness constricts you...&* \\cYTP\\c0 Gain reduced outside of the \\cYlight\\c0.";
}

// scr_monstersetup for type 109: Chapter 4's numbers, with only the ACTs Kris and Noelle can do
function scr_es_titan_setup()
{
    global.monstername[myself] = "Titan Spawn";
    global.monstermaxhp[myself] = 3000;
    global.monsterhp[myself] = 3000;
    global.monsterat[myself] = 9;   // Chapter 4's 18 is for a Chapter 4 party
    global.monsterdf[myself] = 0;
    global.monsterexp[myself] = 60;
    global.monstergold[myself] = 0;
    global.sparepoint[myself] = 0;
    global.mercymod[myself] = 0;
    global.mercymax[myself] = 100;
    global.canact[myself][0] = 1;
    global.actname[myself][0] = "Check";
    global.actdesc[myself][0] = "Consider#strategy";
    global.canact[myself][1] = 1;
    global.actname[myself][1] = "Brighten";
    global.actdesc[myself][1] = "Powerup#light";
    global.actcost[myself][1] = 10;
    global.actactor[myself][1] = 0;
    global.canact[myself][2] = 0;
    global.canact[myself][3] = 1;
    global.actname[myself][3] = "Banish";
    global.actdesc[myself][3] = "Defeat#enemy";
    global.actcost[myself][3] = 160;
    global.actactor[myself][3] = 0;
}

// the overworld: the enemies whose encounters they took look like them
function scr_es_titan_overworld_tick()
{
    with (obj_chaseenemy)
    {
        if (variable_instance_exists(id, "encounterflag") && scr_es_titan_flag(encounterflag) && sprite_index != spr_titan_spawn_idle)
        {
            sprite_index = spr_titan_spawn_idle;
            if (variable_instance_exists(id, "touchsprite"))
                touchsprite = spr_titan_spawn_idle;
            image_speed = 1 / 6;
        }
    }
}

// the first car ride: they drift across the road, and the car runs them over
function scr_es_titan_road(_t)
{
    if (_t < 150 || _t > 980 || (_t % 34) != 0)
        exit;
    var sp = instance_create(camerax() + 700, 140 + random(140), obj_caradventure_car_enemy);
    sp.sprite_index = spr_titan_spawn_idle;
    sp.image_speed = 1 / 6;
    sp.small = 0;
    sp.hspeed = -6 - random(3);   // the road scrolls at 6: they drift toward the car
    sp.es_titan = 1;
    with (sp)
        scr_depth();
}

// obj_caradventure_car_enemy hit by the car: a Titan Spawn turns to dust instead of bouncing off
function scr_es_titan_runover()
{
    if (!variable_instance_exists(id, "es_titan"))
        return 0;
    if (other.block != 0)
        return 0;
    var d = instance_create(x, y, obj_deathanim);
    d.sprite_index = spr_titan_spawn_hurt;
    d.image_xscale = image_xscale;
    d.image_yscale = image_yscale;
    snd_play(snd_damage);
    with (other)
        scr_shakeobj();
    instance_destroy();
    return 1;
}
