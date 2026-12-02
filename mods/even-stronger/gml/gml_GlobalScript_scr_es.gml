// DT Chapter 2: Even Stronger - core rules.
//
// save flags used by the mod (the game saves flags 0-2499, vanilla Ch2 never goes past ~960):
//   2450  first-ability easter egg seen (Pain)
//   2451  Queen rules active (FIGHT works, abilities hit harder)
//   2452  kills this playthrough
//   2453  opening done
//   2454  freezes this playthrough
//   2455  Noelle has killed (outside the opening fight): weird-route sprites from now on
//   2456  Berdly killed: LV 3
//   2457-2459  the secret rings (scr_es_rings)
//   2465  Noelle turned, after the car ride (the weird route sting)
//   2466  'Who do you think you are.': Kris gave up fighting the player (the Susie & Ralsei fight is harder)
//   2467  the carnival scene with Susie and Ralsei has played (a retry goes straight to their fight)
//   2468  Susie and Ralsei's fight is over (Ralsei is dead)
//
// spells added: 40 X-Slash (Kris), 41 Slashrush (Kris), 42 FrostNova (Noelle)

function scr_es_on()
{
    return 1;
}

// once a new file starts: Kris alone, Noelle joins in the library
function scr_es_newgame()
{
    global.char[0] = 1;
    global.char[1] = 0;
    global.char[2] = 0;
    scr_es_setspells();
}

function scr_es_setspells()
{
    for (var j = 0; j < 12; j++)
    {
        global.spell[1][j] = 0;
        global.spell[4][j] = 0;
    }
    global.spell[1][0] = 40;
    global.spell[1][1] = 41;
    global.spell[4][0] = 9;
    global.spell[4][1] = 42;
    global.spell[4][2] = 2;
}

// FIGHT: Kris always misses, Noelle barely scratches (and can never land the kill)
function scr_es_fightdmg(argument0)
{
    var d = argument0;
    // Susie and Ralsei: FIGHT works (the fight's own HP gates decide when anyone goes down)
    if (scr_es_srfight())
        return d;
    // the Roaring Knight: FIGHT works, but the party hits 20% softer and FIGHT another 3% softer
    if (scr_es_knightfight())
        return max(1, round(d * 0.8 * 0.97));
    if (global.flag[2451] == 1)
        return d;
    // BlackKnife: Kris's FIGHT works again (about 180 on a good hit)
    if (char == 1 && scr_es_blackknife())
        return max(1, round(d * 0.7));
    if (char == 1)
    {
        scr_es_try_snap();
        return 0;
    }
    // after the knight, Noelle hits for real
    if (char == 4 && global.flag[2471] == 1)
        return d;
    if (char == 4)
    {
        d = ceil(d * 0.12);
        var t = global.chartarget[myself];
        d = min(d, global.monsterhp[t] - 1);
        return max(d, 0);
    }
    return d;
}

// ability damage multiplier (Queen: extra damage)
function scr_es_abilitymul()
{
    if (scr_es_knightfight())
        return 0.8;
    return (global.flag[2451] == 1) ? 1.35 : 1;
}

function scr_es_knightfight()
{
    return variable_global_exists("es_kfight") && global.es_kfight == 1;
}

// a slash is about to hit monster slot argument0 for argument1 damage: make it a real kill
function scr_es_markslashkill(argument0, argument1)
{
    // Susie and Ralsei only go down when their fight says so
    if (scr_es_srfight())
        exit;
    if (argument1 >= global.monsterhp[argument0] && i_ex(global.monsterinstance[argument0]))
    {
        if (global.flag[51 + argument0] == 0)
            global.flag[51 + argument0] = 1;
        with (global.monsterinstance[argument0])
            fatal = 1;
        global.flag[63] = 1;
    }
}

// counts kills for the story (called from scr_monsterdefeat)
function scr_es_countkill(argument0)
{
    if (global.flag[51 + argument0] == 1 || global.flag[51 + argument0] == 6)
    {
        global.flag[2452] += 1;
        scr_es_ring_onkill();
    }
    if (global.flag[51 + argument0] == 6)
    {
        global.flag[2454] += 1;
        // Noelle's first kill after the opening fight: she starts to change
        if (global.plot >= 51)
            global.flag[2455] = 1;
    }
}

function scr_es_spellinfo(argument0)
{
    switch (argument0)
    {
        case 40:
            if (scr_es_blackknife())
            {
                // BlackKnife turns X-Slash into the knight's SWOON
                spellname = "SWOON";
                spellnameb = "SWOON";
                spelldescb = "Knight's#cut";
                spelldesc = "The Roaring Knight's cut.#Depends on Attack.";
                spelltarget = 2;
                cost = 250;
                spellusable = 0;
                return 1;
            }
            spellname = "X-Slash";
            spellnameb = "X-Slash";
            spelldescb = "Physical#damage";
            spelldesc = "Two crossing slashes.#Depends on Attack.";
            spelltarget = 2;
            cost = 62;
            spellusable = 0;
            return 1;
        case 41:
            spellname = "Slashrush";
            spellnameb = "Slashrush";
            spelldescb = "Mash Z!#80% TP";
            spelldesc = "Slash as fast as you can.#Press Z to hit.";
            spelltarget = 2;
            cost = 200;
            spellusable = 0;
            return 1;
        case 42:
            spellname = "FrostNova";
            spellnameb = "FrostNova";
            spelldescb = "ICE dmg#all foes";
            spelldesc = "A giant snowflake rains on#every enemy. Not SnowGrave.";
            spelltarget = 0;
            cost = 150;
            spellusable = 0;
            return 1;
    }
    return 0;
}

function scr_es_spelltext(argument0, argument1)
{
    var nm = global.charname[global.char[argument1]];
    switch (argument0)
    {
        case 40:
            global.msg[0] = "* " + nm + (scr_es_blackknife() ? " used SWOON!/%" : " used X-SLASH!/%");
            return 1;
        case 41:
            global.msg[0] = "* " + nm + " used SLASHRUSH!&* (Mash Z!)/%";
            return 1;
        case 42:
            global.msg[0] = "* " + nm + " cast FROSTNOVA!/%";
            return 1;
        case 260:
            global.msg[0] = "* " + nm + " used the CDDONUT!/%";
            return 1;
        case 261:
            global.msg[0] = "* " + nm + " used the DJMEAL!/%";
            return 1;
        case 262:
        case 263:
            global.msg[0] = "* " + nm + " used the RHYTHMTENSION!/%";
            return 1;
    }
    return 0;
}

// runs inside scr_spell, in the casting hero. returns 1 when it handled the spell.
function scr_es_spell(argument0, argument1)
{
    var sp = argument0;
    if (sp >= 260 && sp <= 263)
        return scr_es_itemspell(sp - 200);
    if (sp != 9 && sp != 40 && sp != 41 && sp != 42)
        return 0;
    // the first ability ever used: Pain.
    if (global.flag[2450] == 0 && !(variable_global_exists("es_pain_bypass") && global.es_pain_bypass == 1))
    {
        global.flag[2450] = 1;
        var p = instance_create(0, 0, obj_es_pain);
        p.spell = sp;
        p.caster = argument1;
        p.hero = id;
        global.spelldelay = 99999;
        return 1;
    }
    if (sp == 9)
        return 0;
    if ((sp == 40 || sp == 41) && scr_es_try_snap())
        return 1;
    var st = global.chartarget[argument1];
    cancelattack = 0;
    if (sp != 42 && global.monster[st] == 0)
        scr_retarget_spell();
    if (cancelattack == 1)
        return 1;
    st = global.chartarget[argument1];
    var e;
    switch (sp)
    {
        case 40:
            e = instance_create(0, 0, scr_es_blackknife() ? obj_es_swoonatk : obj_es_xslash);
            e.star = st;
            e.caster = argument1;
            global.spelldelay = scr_es_blackknife() ? 85 : 50;
            break;
        case 41:
            e = instance_create(0, 0, obj_es_slashrush);
            e.star = st;
            e.caster = argument1;
            global.spelldelay = 99999;
            break;
        case 42:
            e = instance_create(0, 0, obj_es_frostnova);
            e.caster = argument1;
            e.damage = ceil(((global.battlemag[argument1] * 12) + 40 + random(10)) * scr_es_abilitymul());
            global.spelldelay = 150;
            break;
    }
    return 1;
}

// X-Slash damage, straight from Spamton NEO's X-Slash act
function scr_es_xslashdmg(argument0, argument1)
{
    var d = max(1, round(((((global.battleat[argument0] * 150) / 20) - (global.monsterdf[argument1] * 3)) * 1.25) * scr_es_abilitymul()));
    return d;
}

// SWOON damage: about 750, scaling with Attack
function scr_es_swoondmg(argument0, argument1)
{
    return max(1, round(((global.battleat[argument0] * 22) - (global.monsterdf[argument1] * 3)) * scr_es_abilitymul()));
}

// InTheDark (BlackKnife): the party takes 5% less damage in boss and miniboss fights, 2% elsewhere.
// (Fire attacks will be 10% once something in this mod uses them.)
function scr_es_inthedark()
{
    var boss = scr_es_knightfight() || instance_exists(obj_queen_enemy) || instance_exists(obj_gigaqueen_enemy) || instance_exists(obj_spamton_neo_enemy) || instance_exists(obj_berdlyb_enemy) || instance_exists(obj_berdlyb2_enemy) || instance_exists(obj_sweet_enemy) || instance_exists(obj_tasque_manager_enemy) || instance_exists(obj_mauswheel_enemy) || instance_exists(obj_rouxls_enemy);
    return boss ? 0.05 : 0.02;
}

// Kris is holding the knight's sword
function scr_es_blackknife()
{
    return global.charweapon[1] == 23;
}

// SlayCyber: everyone in this world is a Darkner, except the Lightners (Berdly)
function scr_es_darkner(argument0)
{
    if (argument0 < 0 || argument0 > 2 || !i_ex(global.monsterinstance[argument0]))
        return true;
    var o = global.monsterinstance[argument0].object_index;
    return !(o == obj_berdlyb_enemy || o == obj_berdlyb2_enemy || o == obj_berdlyplug_enemy);
}

function scr_es_cast_after_pain(argument0, argument1, argument2)
{
    global.es_pain_bypass = 1;
    with (argument2)
        scr_spell(argument0, argument1);
    global.es_pain_bypass = 0;
}

// No mercy in this route: every enemy's ACT list is just Check plus Kris's skills
// (X-Slash, Slashrush). The enemy's own acts and everyone's S/N/R-Actions are removed.
// Spamton NEO keeps his own list (his X-Slash is already in it).
function scr_es_addkrisacts()
{
    if (!scr_havechar(1))
        exit;
    for (var i = 0; i < 3; i++)
    {
        if (global.monster[i] != 1 || global.monstertype[i] == 50)
            continue;
        // nobody else gets an action: S/R/N-Actions are cleared every frame (some enemies add them mid-fight)
        for (var q = 0; q < 6; q++)
        {
            global.canactsus[i][q] = 0;
            global.canactral[i][q] = 0;
            global.canactnoe[i][q] = 0;
        }
        var xn = scr_es_blackknife() ? "SWOON" : "X-Slash";
        var xc = scr_es_blackknife() ? 250 : 62;
        // a Titan Spawn keeps Chapter 4's Brighten (slot 1) and BANISH (slot 3); its code reads them by slot
        if (global.monstertype[i] == 109)
        {
            global.canact[i][2] = 1;
            global.actname[i][2] = xn;
            global.actdesc[i][2] = scr_es_blackknife() ? "Knight's#cut" : "Physical#damage";
            global.actcost[i][2] = xc;
            global.actactor[i][2] = 0;
            global.actsimul[i][2] = 0;
            global.canact[i][4] = 1;
            global.actname[i][4] = "Slashrush";
            global.actdesc[i][4] = "Mash Z!";
            global.actcost[i][4] = 200;
            global.actactor[i][4] = 0;
            global.actsimul[i][4] = 0;
            continue;
        }
        // the knight keeps its own HoldBreath (its Chapter 3 code handles it as the second ACT)
        var hb = (i_ex(global.monsterinstance[i]) && global.monsterinstance[i].object_index == obj_knight_enemy) ? 1 : 0;
        // already in shape?
        if (global.canact[i][1 + hb] == 1 && global.actname[i][1 + hb] == xn && global.canact[i][2 + hb] == 1 && global.actname[i][2 + hb] == "Slashrush" && global.canact[i][3 + hb] == 0)
            continue;
        var hascheck = (global.canact[i][0] == 1 && global.actname[i][0] == "Check");
        for (var k = 0; k < 6; k++)
        {
            if (!(k == 0 && hascheck))
                global.canact[i][k] = 0;
            global.canactsus[i][k] = 0;
            global.canactral[i][k] = 0;
            global.canactnoe[i][k] = 0;
        }
        var at = hascheck ? 1 : 0;
        if (hb)
        {
            global.canact[i][at] = 1;
            global.actname[i][at] = "HoldBreath";
            global.actdesc[i][at] = "";
            global.actcost[i][at] = 0;
            global.actactor[i][at] = 1;
            global.actsimul[i][at] = 0;
            at++;
        }
        global.canact[i][at] = 1;
        global.actname[i][at] = xn;
        global.actdesc[i][at] = scr_es_blackknife() ? "Knight's#cut" : "Physical#damage";
        global.actcost[i][at] = xc;
        global.actactor[i][at] = 1;
        global.actsimul[i][at] = 0;
        global.canact[i][at + 1] = 1;
        global.actname[i][at + 1] = "Slashrush";
        global.actdesc[i][at + 1] = "Mash Z!";
        global.actcost[i][at + 1] = 200;
        global.actactor[i][at + 1] = 1;
        global.actsimul[i][at + 1] = 0;
    }
}

// called at the top of scr_actselect: Kris picking one of his skills casts it as a spell instead
function scr_es_actselect(argument0, argument1)
{
    if (global.char[global.charturn] != 1)
        return 0;
    var an = global.actname[argument0][argument1];
    if (an != "X-Slash" && an != "SWOON" && an != "Slashrush")
        return 0;
    if (i_ex(global.monsterinstance[argument0]) && global.monstertype[argument0] == 50)
        return 0;
    global.chartarget[global.charturn] = argument0;
    global.faceaction[global.charturn] = 2;
    global.charaction[global.charturn] = 2;
    global.charspecial[global.charturn] = (an == "Slashrush") ? 41 : 40;
    return 1;
}

// every battle's box text is one of three lines, picked fresh each turn
function scr_es_flavor()
{
    if (!variable_global_exists("es_flv_src"))
    {
        global.es_flv_src = "";
        global.es_flv = "";
        global.es_flv_last = -1;
    }
    // a new turn (the game set new flavor text) or a new battle: pick again
    if (global.battlemsg[0] != global.es_flv_src || global.es_flv == "")
    {
        global.es_flv_src = global.battlemsg[0];
        var lines = ["* Hold.", "* Its burning..", "* You are filled with power."];
        // the Roaring Knight has its own lines, and says it when someone falls
        if (scr_es_knightfight())
        {
            lines = ["* It's the end.", "* You feel a nearby breeze of dust hit your face.", "* It's fun^1, isn't it?"];
            if (global.hp[1] <= 0)
            {
                global.es_flv = "* YOU WERE USED UP.";
                return global.es_flv;
            }
            if (scr_havechar(4) && global.hp[4] <= 0)
            {
                global.es_flv = "* NOELLE WAS USED UP.";
                return global.es_flv;
            }
        }
        var k = irandom(2);
        if (k == global.es_flv_last)
            k = (k + 1 + irandom(1)) mod 3;
        global.es_flv_last = k;
        global.es_flv = lines[k];
    }
    return global.es_flv;
}

// dialogue entries the mod adds to scr_text (used where a choice needs a follow-up)
function scr_es_text(argument0)
{
    switch (argument0)
    {
        case 24500:
            global.choicemsg[0] = "It's not#weird";
            global.choicemsg[1] = "(Say#nothing)";
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            scr_speaker("noelle");
            msgsetloc(0, "\\E9* ...that's weird^1, right?/", "es_lib_26");
            msgnextloc("\\C2 ", "es_lib_27");
            return 1;
        case 24501:
            scr_speaker("noelle");
            if (global.choice == 0)
            {
                msgsetloc(0, "\\E6* ..^1. oh./", "es_lib_28");
                msgnextloc("\\E4* Thanks^1, Kris./", "es_lib_29");
                msgnextloc("\\E4* You're..^1. nicer than people say you are./%", "es_lib_30");
            }
            else
            {
                msgsetloc(0, "\\E6* ..^1. yeah./", "es_lib_31");
                msgnextloc("\\E1* You don't have to say anything^1. It's okay./", "es_lib_32");
                msgnextloc("\\E4* It's kind of nice^1, actually./%", "es_lib_33");
            }
            return 1;
        // the Roaring Knight, standing on the track. It never answers.
        // the free editable CYBERPEDIA: no Ralsei to write in it. Queen got there first.
        case 1236:
        case 1242:
            global.choicemsg[0] = "WANTED:#Kris";
            global.choicemsg[1] = "MISSING:#Noelle";
            global.choicemsg[2] = "Close it";
            global.choicemsg[3] = " ";
            scr_speaker("no_name");
            msgsetloc(0, "* (It's a free editable CYBERPEDIA.)/", "es_cp_1");
            msgnextloc("* (Every article was rewritten an hour ago.)/", "es_cp_2");
            msgnextloc("* (All by the same user: QUEEN.)/", "es_cp_2b");
            msgnextloc("* (Two pages are pinned to the top.)/", "es_cp_3");
            msgnextloc("\\C3 ", "es_cp_4");
            return 1;
        case 1237:
        case 1243:
            global.flag[463] = 1;
            scr_speaker("no_name");
            if (global.choice == 0)
            {
                msgsetloc(0, "* [PUBLIC SAFETY NOTICE]&* Human KRIS Is Armed And Extremely Rude/", "es_cp_10");
                msgnextloc("* Do Not Fear Their Sword^1. You Were Warned^1. You Can Dodge Every Swing/", "es_cp_11");
                msgnextloc("* Fear Their SKILLS^1. X-SLASH^1. SLASHRUSH^1. Those Always Connect/", "es_cp_12");
                msgnextloc("* Each Citizen They Delete Makes Them Stronger^1. Their LV Is Too High/", "es_cp_13");
                msgnextloc("* (Someone added a line at the bottom in smaller text.)/", "es_cp_14");
                msgnextloc("* ('SAVE POINTS KNOW HOW MANY OF US ARE LEFT.')/%", "es_cp_15");
            }
            else if (global.choice == 1)
            {
                msgsetloc(0, "* [MISSING PERSON]&* Noelle Holiday^1. Antlers^1. Polite^1. Will Freeze You/", "es_cp_20");
                msgnextloc("* Her ICE Works On Anyone^1. ICESHOCK^1. FROSTNOVA^1. If You See A Snowflake^1, Run/", "es_cp_21");
                msgnextloc("* Rumor: Two Rings That Change Her Magic Are Still In This City/", "es_cp_22");
                msgnextloc("* One Is Sold In A Shop That Should Not Still Be Open/", "es_cp_23");
                msgnextloc("* One Is Caught Where The Ladder Stops/", "es_cp_24");
                msgnextloc("* If You Find Them^1, Please Do Not Give Them To Her/", "es_cp_25");
                msgnextloc("* (The last edit is a single line.)/", "es_cp_26");
                msgnextloc("* ('Noelle If You Read This Please Come Home')/%", "es_cp_27");
            }
            else
            {
                msgsetloc(0, "* (You closed it.)/", "es_cp_30");
                msgnextloc("* (Behind you^1, the page refreshed.)/%", "es_cp_31");
            }
            return 1;
        case 24510:
            global.choicemsg[0] = "I know it";
            global.choicemsg[1] = "(Say#nothing)";
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            scr_speaker("noelle");
            msgsetloc(0, "\\E1* ...Kris. That thing.../", "es_rk_1");
            msgnextloc("\\E1* It isn't looking at me./", "es_rk_2");
            msgnextloc("\\E6* It's looking at you./", "es_rk_3");
            msgnextloc("\\E9* ...do you know it?/", "es_rk_4");
            msgnextloc("\\C2 ", "es_rk_5");
            return 1;
        case 24511:
            scr_speaker("noelle");
            if (global.choice == 0)
            {
                msgsetloc(0, "\\E6* ...of course you do./", "es_rk_6");
                msgnextloc("\\E1* Everything weird in this town always knows you^1, doesn't it?/%", "es_rk_7");
            }
            else
            {
                msgsetloc(0, "\\E1* ...that's a yes^1, isn't it./", "es_rk_8");
                msgnextloc("\\E6* You always go quiet when it's a yes./%", "es_rk_9");
            }
            return 1;
        case 24512:
            global.choicemsg[0] = "Stay";
            global.choicemsg[1] = "(Say#nothing)";
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            scr_speaker("noelle");
            msgsetloc(0, "\\E9* Kris^1, if it fights us.../", "es_rk_10");
            msgnextloc("\\E1* ...will you stay with me?/", "es_rk_11");
            msgnextloc("\\C2 ", "es_rk_12");
            return 1;
        case 24513:
            scr_speaker("noelle");
            if (global.choice == 0)
            {
                msgsetloc(0, "\\E4* ...okay./", "es_rk_13");
                msgnextloc("\\E1* Then I'm not scared./", "es_rk_14");
                msgnextloc("\\E0* ...I'm not./%", "es_rk_15");
            }
            else
            {
                msgsetloc(0, "\\E6* ...right./", "es_rk_16");
                msgnextloc("\\E1* I'll stay anyway./%", "es_rk_17");
            }
            return 1;
        // the carnival, in the red: the one choice there is (the other only asks again)
        case 24540:
            global.choicemsg[0] = "Proceed.";
            global.choicemsg[1] = "......";
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            scr_speaker("no_name");
            msgsetloc(0, "* ...../", "es_sr_pr1");
            msgnextloc("\\C2 ", "es_sr_pr2");
            return 1;
        case 24541:
            scr_speaker("no_name");
            if (global.choice == 0)
            {
                msgsetloc(0, "* ...../%", "es_sr_pr3");
            }
            else
            {
                msgsetloc(0, "* ...../", "es_sr_pr4");
                msgnextloc("\\C2 ", "es_sr_pr5");
                global.msc = 24540;
            }
            return 1;
        // after the car ride: Noelle, off the road, thinking out loud
        case 24520:
            global.choicemsg[0] = "Exactly";
            global.choicemsg[1] = "Please#stop";
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            scr_speaker("noelle");
            msgsetloc(0, "\\E9* I-it's almost like..^1. I'm feeling..^1. guilt..^1. for them..??/", "es_car_g1");
            msgnextloc("\\E6* N-no..^1. I need to obey Kris..^1. right../", "es_car_g2");
            msgnextloc("\\E3* They know what this is..^1. they're..^1. trying to get me out../", "es_car_g3");
            msgnextloc("\\E3* ..^1. of this..^1. simulation../", "es_car_g3b");
            msgnextloc("\\C2 ", "es_car_g4");
            return 1;
        case 24521:
            scr_speaker("noelle");
            if (global.choice == 0)
            {
                msgsetloc(0, "\\EB* H-huh..!!/", "es_car_g5");
                msgnextloc("\\E9* (H-how..^1. did they..^1. how..^1. how..^1. d-did..^1. h-haahh..^1. ha..)/", "es_car_g6");
                msgnextloc("\\E3* (Why..^1. is..^1. my heart..^1. racing..)/", "es_car_g7");
                msgnextloc("\\E6* ...I-it's fine./", "es_car_g8");
                msgnextloc("\\E6* It's fine^1, it's fine^1, it's.../", "es_car_g9");
                msgnextloc("\\E9* (Don't think about it^1, Noelle^1. Don't.)/", "es_car_g10");
                msgnextloc("\\E1* ...Let's keep going^1, Kris./%", "es_car_g11");
            }
            else
            {
                msgsetloc(0, "\\E6* ...R-right./", "es_car_g12");
                msgnextloc("\\E9* Sorry^1, I..^1. I don't know where that came from./", "es_car_g13");
                msgnextloc("\\E3* I'm just..^1. tired^1, I think./", "es_car_g14");
                msgnextloc("\\E1* ...I'll stop./%", "es_car_g15");
            }
            return 1;
        // the dark on the bridge: Kris, talking to the one holding the controls
        case 24530:
            global.choicemsg[0] = "It's just#a game";
            global.choicemsg[1] = "(Say#nothing)";
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            scr_speaker("no_name");
            msgsetloc(0, "...../", "es_kris_1");
            msgnextloc("...Can you hear me?/", "es_kris_2");
            msgnextloc("Good^1. Don't answer^1. Just listen./", "es_kris_3");
            msgnextloc("It's me^1. Kris./", "es_kris_4");
            msgnextloc("No^1. Not the one you've been walking around./", "es_kris_5");
            msgnextloc("...Well^1. Yes^1. That one./", "es_kris_6");
            msgnextloc("Every step I took today^1, you took it for me./", "es_kris_7");
            msgnextloc("Every time I raised my hand^1. Every time I swung./", "es_kris_8");
            msgnextloc("That was you./", "es_kris_9");
            msgnextloc("\\C2 ", "es_kris_10");
            return 1;
        case 24531:
            global.choicemsg[0] = "She's#stronger now";
            global.choicemsg[1] = "I didn't#know";
            global.choicemsg[2] = " ";
            global.choicemsg[3] = " ";
            scr_speaker("no_name");
            if (global.choice == 0)
            {
            msgsetloc(0, "A game./", "es_kris_11");
            msgnextloc("Then why does Noelle shake when you play it?/", "es_kris_12");
            msgnextloc("Why does it hurt^1, every time you win?/", "es_kris_13");
            }
            else
            {
            msgsetloc(0, "Of course^1. You never answer./", "es_kris_14");
            msgnextloc("You just push the buttons./", "es_kris_15");
            }
            msgnextloc("The Werewires^1. The Ambyu-Lances^1. Everyone in the city./", "es_kris_16");
            msgnextloc("They had names^1. Homes^1. Some of them had families waiting./", "es_kris_17");
            msgnextloc("You didn't even read their names./", "es_kris_18");
            msgnextloc("...And Noelle./", "es_kris_19");
            msgnextloc("She isn't your weapon./", "es_kris_20");
            msgnextloc("She thinks I'm the one doing this^1. She thinks I chose it./", "es_kris_21");
            msgnextloc("She's trying so hard to keep up with me..^1. with you./", "es_kris_22");
            msgnextloc("Every time she freezes someone^1, a little more of her stays frozen./", "es_kris_23");
            msgnextloc("And you're teaching her to like it./", "es_kris_24");
            msgnextloc("\\C2 ", "es_kris_25");
            return 1;
        case 24532:
            global.choicemsg[0] = "To see what#happens";
            global.choicemsg[1] = "Because#I can";
            global.choicemsg[2] = "Who do you#think you are.";
            global.choicemsg[3] = " ";
            scr_speaker("no_name");
            if (global.choice == 0)
            {
            msgsetloc(0, "Stronger./", "es_kris_26");
            msgnextloc("Is that what you call it?/", "es_kris_27");
            msgnextloc("She was strong before you^1. She was kind./", "es_kris_28");
            }
            else
            {
            msgsetloc(0, "You knew./", "es_kris_29");
            msgnextloc("You saw her face every time./", "es_kris_30");
            msgnextloc("And you pressed the button again./", "es_kris_31");
            }
            msgnextloc("I tried to stop you^1, you know./", "es_kris_32");
            msgnextloc("In the dark^1. When you weren't looking./", "es_kris_33");
            msgnextloc("I'd pull the SOUL out and leave it in the cage./", "es_kris_34");
            msgnextloc("I thought if you couldn't feel anything here^1, you'd leave./", "es_kris_35");
            msgnextloc("But you came back^1. You always come back./", "es_kris_36");
            msgnextloc("...Berdly was annoying^1. He was also my friend./", "es_kris_37");
            msgnextloc("Susie didn't come to school today^1. Did you ever wonder why?/", "es_kris_38");
            msgnextloc("Maybe some part of her knew you were coming./", "es_kris_39");
            msgnextloc("...So tell me./", "es_kris_40");
            msgnextloc("Why do you keep doing this?/", "es_kris_41");
            msgnextloc("\\C3 ", "es_kris_42");
            return 1;
        case 24533:
            scr_speaker("no_name");
            if (global.choice == 2)
            {
                // the player talked back: Kris stops fighting it (flag 2466), and everything after changes
                global.flag[2466] = 1;
                msgsetloc(0, "...../", "es_kris_w0");
                msgnextloc("Who do I think I am./", "es_kris_w1");
                msgnextloc("I'm the one whose hands you're wearing./", "es_kris_w2");
                msgnextloc("....../", "es_kris_w3");
                msgnextloc("No^1. You're right./", "es_kris_w4");
                msgnextloc("I'm nobody^1. That's what you want me to say^1, isn't it?/", "es_kris_w5");
                msgnextloc("A puppet doesn't get to ask questions./", "es_kris_w6");
                msgnextloc("....../", "es_kris_w7");
                msgnextloc("Fine./", "es_kris_w8");
                msgnextloc("Then I won't ask anymore./", "es_kris_w9");
                msgnextloc("I won't hide the SOUL^1. I won't pull against you./", "es_kris_w10");
                msgnextloc("I'll do all of it^1. Every swing^1. Every step./", "es_kris_w11");
                msgnextloc("And when there's nobody left.../", "es_kris_w12");
                msgnextloc("When it's just the two of us^1, and the dark.../", "es_kris_w13");
                msgnextloc("You'll remember that you could have stopped./", "es_kris_w14");
                msgnextloc("I couldn't./", "es_kris_w15");
                msgnextloc("....../", "es_kris_w16");
                msgnextloc("The car's stopping./", "es_kris_w17");
                msgnextloc("Noelle's going to look at me./", "es_kris_w18");
                msgnextloc("I'm going to smile at her./", "es_kris_w19");
                msgnextloc("You're going to make me./%", "es_kris_w20");
            }
            else
            {
                if (global.choice == 0)
                {
                msgsetloc(0, "Then look./", "es_kris_43");
                msgnextloc("This is what happens./", "es_kris_44");
                msgnextloc("Nothing left^1. Nobody left^1. Just you and me^1, in the dark./", "es_kris_45");
                }
                else
                {
                msgsetloc(0, "Yeah./", "es_kris_46");
                msgnextloc("You can./", "es_kris_47");
                msgnextloc("That's the worst part./", "es_kris_48");
                }
                msgnextloc("...I can't stop you^1. I know that./", "es_kris_49");
                msgnextloc("My hands aren't mine^1. My voice isn't mine./", "es_kris_50");
                msgnextloc("Even this..^1. you're only letting me say it because you're curious./", "es_kris_51");
                msgnextloc("But I want you to know./", "es_kris_52");
                msgnextloc("Every time you do this^1, I'm here./", "es_kris_53");
                msgnextloc("Watching./", "es_kris_54");
                msgnextloc("Remembering./", "es_kris_55");
                msgnextloc("....../", "es_kris_56");
                msgnextloc("The car's stopping^1. She'll look at me and think I'm okay./", "es_kris_57");
                msgnextloc("Don't let her find out I'm not./", "es_kris_58");
                msgnextloc("...Go on./", "es_kris_59");
                msgnextloc("Press the button./%", "es_kris_60");
            }
            return 1;
    }
    return 0;
}

// Noelle after her first kill: the weird route's sad overworld sprites
function scr_es_noelle_changed()
{
    // after her first kill, and always from the knight fight on (her late-game sprites have no normal-route versions)
    return scr_es_on() && (global.flag[2455] == 1 || global.flag[2471] == 1 || scr_es_knightfight());
}

function scr_es_noelle_sad_sprites()
{
    dsprite = spr_noelle_walk_down_sad_dw;
    rsprite = spr_noelle_walk_right_sad_dw;
    lsprite = spr_noelle_walk_left_sad_dw;
    usprite = spr_noelle_walk_up_dw;
}

// Noelle's late-game sprites (the player's own edits, shipped in even_stronger/): from the knight
// fight on, they're copied over the game's own sprites, so every place that uses them shows the new
// ones. The originals are kept, so loading an earlier save puts them back.
function scr_es_noelle_art_tick()
{
    if (!variable_global_exists("es_nart"))
    {
        global.es_nart = 0;
        global.es_nart_list = -1;
    }
    var want = (global.flag[2471] == 1 || scr_es_knightfight()) ? 1 : 0;
    if (want == global.es_nart)
        exit;
    if (!is_array(global.es_nart_list))
    {
        // the game's own sprite name minus "spr_"; the file is even_stronger/es_<name>.png
        var L = ["noelle_walk_down_lw", "noelle_walk_left_lw", "noelle_walk_right_lw", "noelleb_act", "noelleb_actready", "noelleb_attackready", "noelleb_battleintro_sideb", "noelleb_defend_sideb", "noelleb_float_sideb", "noelleb_hurt_sideb", "noelleb_idle", "noelleb_idle_sideb", "noelleb_pray", "noelleb_spell", "noelleb_spellready"];
        global.es_nart_list = [];
        for (var i = 0; i < array_length(L); i++)
        {
            var t = asset_get_index("spr_" + L[i]);
            if (t < 0)
                continue;
            var path = working_directory + "even_stronger/es_" + L[i] + ".png";
            if (!file_exists(path))
                continue;
            var custom = sprite_add(path, sprite_get_number(t), false, false, sprite_get_xoffset(t), sprite_get_yoffset(t));
            if (custom < 0)
                continue;
            array_push(global.es_nart_list, [t, custom, sprite_duplicate(t)]);
        }
    }
    for (var j = 0; j < array_length(global.es_nart_list); j++)
    {
        var e = global.es_nart_list[j];
        sprite_assign(e[0], want ? e[1] : e[2]);
    }
    global.es_nart = want;
}
