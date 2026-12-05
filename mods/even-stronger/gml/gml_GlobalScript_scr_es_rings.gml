// DT Chapter 2: Even Stronger - Noelle's two secret rings, both past the ThornRing (weapon 13).
//   61 ToxicRing  - Spamton sells it after his city fight (his shop stays open even if he died)
//   62 BloodRing  - caught on the ladder of the weird route's manhole, once Berdly is dead
// Like the ThornRing they hurt Noelle during battle and make her ice spells cheaper, only more so.
//
// flags: 2457 ToxicRing bought, 2458 BloodRing found, 2459 Spamton's city fight is over

function scr_es_toxicring_info()
{
    weaponnametemp = "ToxicRing";
    weapondesctemp = "Slowly poisons the wearer#Ice spells cost much less TP";
    wmessage2temp = "Smells like acid.";
    wmessage3temp = "Are you sure about that...?";
    wmessage4temp = "(...It stings. Good.)";
    weaponattemp = 16;
    weapondftemp = 0;
    weaponmagtemp = 16;
    weaponboltstemp = 1;
    weaponstyletemp = "?";
    weapongrazeamttemp = 0;
    weapongrazesizetemp = 0;
    weaponchar1temp = 0;
    weaponchar2temp = 0;
    weaponchar3temp = 0;
    weaponchar4temp = 1;
    weaponicontemp = 14;
    weaponabilityicontemp = 14;
    weaponabilitytemp = "Venom";
    value = 500;
}

function scr_es_bloodring_info()
{
    weaponnametemp = "BloodRing";
    weapondesctemp = "Drinks from the wearer#Every kill feeds it back";
    wmessage2temp = "Is that... real?";
    wmessage3temp = "Please don't.";
    wmessage4temp = "(It's still warm.)";
    weaponattemp = 22;
    weapondftemp = 0;
    weaponmagtemp = 24;
    weaponboltstemp = 1;
    weaponstyletemp = "?";
    weapongrazeamttemp = 0;
    weapongrazesizetemp = 0;
    weaponchar1temp = 0;
    weaponchar2temp = 0;
    weaponchar3temp = 0;
    weaponchar4temp = 1;
    weaponicontemp = 14;
    weaponabilityicontemp = 14;
    weaponabilitytemp = "Bloodlust";
    value = 0;
}

// ice spells (IceShock 9, SnowGrave 10, FrostNova 42) get cheaper with the ring on
function scr_es_ringcost(_spell, _cost)
{
    if (_spell != 9 && _spell != 10 && _spell != 42)
        return _cost;
    // heavily nerfed against Susie and Ralsei: barely cheaper at all
    if (scr_es_srfight() && (global.charweapon[4] == 61 || global.charweapon[4] == 62))
        return _cost * ((global.charweapon[4] == 61) ? 0.85 : 0.8);
    if (global.charweapon[4] == 61)
        return _cost * 0.4;
    if (global.charweapon[4] == 62)
        return _cost * 0.25;
    return _cost;
}

// the ThornRing's pain (1 HP every 6 frames, down to a third), sharper for these two
function scr_es_ring_pain(_t)
{
    var w = global.charweapon[4];
    if (w != 61 && w != 62)
        exit;
    var every = (w == 61) ? 4 : 3;
    var floorhp = round(global.maxhp[4] / ((w == 61) ? 4 : 5));
    if ((_t % every) == 0 && global.hp[4] > floorhp)
        global.hp[4]--;
}

// BloodRing: every kill gives Noelle back a fifth of her HP
function scr_es_ring_onkill()
{
    if (global.charweapon[4] != 62 || !scr_havechar(4) || global.hp[4] <= 0)
        exit;
    global.hp[4] = min(global.maxhp[4], global.hp[4] + ceil(global.maxhp[4] / 5));
    snd_play(snd_power);
}

// the manhole (obj_weirdroute_sewerEntrance). In the mod it leads nowhere, it only holds the ring.
function scr_es_sewer_interact()
{
    myinteract = 3;
    global.interact = 1;
    global.msc = 0;
    global.typer = 5;
    global.fc = 0;
    scr_speaker("no_name");
    if (global.flag[2458] == 0)
    {
        scr_weaponget(62);
        if (noroom == 0)
        {
            global.flag[2458] = 1;
            msgsetloc(0, "* (It's a manhole. Something red is caught on the top rung of the ladder.)/", "es_blood_1");
            msgnextloc("* (It's a ring. It's still warm.)/", "es_blood_2");
            msgnextloc("\\S1* (You got the BloodRing.)/%", "es_blood_3");
        }
        else
        {
            msgsetloc(0, "* (Something red glints on the ladder^1, but you're carrying too much.)/%", "es_blood_full");
        }
    }
    else
    {
        msgsetloc(0, "* (It's a manhole. Halfway down^1, the ladder just stops.)/%", "es_sewer_shut");
    }
    mydialoguer = instance_create(0, 0, obj_dialoguer);
}

// the ToxicRing on Spamton's shelf (obj_shop_ch2_spamton, slot 4)
function scr_es_spamton_stock()
{
    itemtotal = 5;
    itemcount = 5;
    item[4] = 61;
    itemtype[4] = "weapon";
    soldout[4] = global.flag[2457];
    shopdesc[4] = "RING#OF [[Toxic]]#100%#ACID#FOR [[Special#Girls]]";
}

// what Noelle's magic looks like with the ring on: blood red, acid green, or plain ice
function scr_es_ringtint()
{
    if (global.charweapon[4] == 62)
        return make_color_rgb(255, 48, 64);
    if (global.charweapon[4] == 61)
        return make_color_rgb(130, 255, 70);
    return c_white;
}

// one of Noelle's ice spells is about to finish monster slot _s. Ringless, it freezes (the caller
// does that). BloodRing: SLAIN, dust like Kris's kills. ToxicRing: it melts in acid.
// Returns 1 when the ring took over.
function scr_es_noellekill(_s, _dmg)
{
    if (scr_es_srfight())
        return 0;
    var w = global.charweapon[4];
    if (w != 61 && w != 62)
        return 0;
    if (_dmg < global.monsterhp[_s] || !i_ex(global.monsterinstance[_s]))
        return 0;
    scr_es_markslashkill(_s, _dmg);
    if (w == 61)
    {
        with (global.monsterinstance[_s])
            es_melt = 1;
    }
    return 1;
}
