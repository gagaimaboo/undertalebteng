// Even Stronger: the Sweet Cap'n Cakes shop after the snap. Nobody's behind the counter, so it works
// like Undertale's empty shops: Take (it's all free) / Steal / Read / Exit, and the music crawls.
// New items: CDDonut (item 60), DJMeal (61), RhythmTension (62, half-used: 63),
// RampageGuitar (weapon 60), FrozenDrop (armor 60).

// obj_shop_ch2_music Create (appended): new stock, everything free, keepers gone
function scr_es_shop_create()
{
    murder = 1;
    snd_pitch(global.currentsong[1], 0.2);
    itemtotal = 6;
    item[0] = 60;
    itemtype[0] = "item";
    item[1] = 61;
    itemtype[1] = "item";
    item[2] = 62;
    itemtype[2] = "item";
    item[3] = 60;
    itemtype[3] = "weapon";
    item[4] = 60;
    itemtype[4] = "armor";
    item[5] = 10;
    itemtype[5] = "armor";
    shopdesc[0] = "Crunchy#music food#Heals 110HP";
    shopdesc[1] = "A whole#combo meal#Heals team#50HP";
    shopdesc[2] = "Bottled#energy#65% TP, then#35% TP";
    shopdesc[3] = "WEAPON#Loud.#Very loud.";
    shopdesc[4] = "ARMOR#A cold#charm";
    shopdesc[5] = "ARMOR#Made#of green wires";
    for (i = 0; i < itemtotal; i += 1)
    {
        itematk[i] = 0;
        itemdef[i] = 0;
        itemmagic[i] = 0;
        for (var c = 0; c < 5; c++)
            canequip[i][c] = 0;
        if (itemtype[i] == "item")
        {
            scr_iteminfo(item[i]);
            shopitemname[i] = itemnameb;
        }
        if (itemtype[i] == "armor")
        {
            scr_armorinfo(item[i]);
            shopitemname[i] = armornametemp;
            itemdef[i] = armordftemp;
            canequip[i][1] = armorchar1temp;
            canequip[i][2] = armorchar2temp;
            canequip[i][3] = armorchar3temp;
            canequip[i][4] = armorchar4temp;
        }
        if (itemtype[i] == "weapon")
        {
            scr_weaponinfo(item[i]);
            itematk[i] = weaponattemp;
            itemmagic[i] = weaponmagtemp;
            shopitemname[i] = weaponnametemp;
            canequip[i][1] = weaponchar1temp;
            canequip[i][2] = weaponchar2temp;
            canequip[i][3] = weaponchar3temp;
            canequip[i][4] = weaponchar4temp;
        }
        buyvalue[i] = 0;
    }
}

// the vanilla shop's canequip only has slots for Kris/Susie/Ralsei; Noelle (4) read past the end
// and crashed the item preview. Called from scr_shopmenu for every shop.
function scr_es_canequip(_i, _who)
{
    if (_who < 0 || _i >= array_length(canequip))
        return 0;
    if (_who >= array_length(canequip[_i]))
        return 0;
    return canequip[_i][_who];
}

// obj_shop_ch2_music Draw (replaces it when the shop is empty)
function scr_es_shop_draw()
{
    draw_sprite_ext(spr_shop_m_bg, 0, 0, 0, 2, 2, 0, c_white, 1);
    draw_set_color(c_black);
    draw_rectangle(-10, 240, 700, 600, false);
    scr_es_shop_preview();
    if (menu <= 3)
    {
        scr_darkbox_black(0, 240, 415, 480);
        scr_darkbox_black(400, 240, 640, 480);
    }
    if (menu == 4)
        scr_darkbox_black(0, 240, 640, 480);
    draw_set_color(c_white);
    scr_84_set_draw_font("mainbig");
    if (menu == 0)
    {
        sell = 0;
        selling = 0;
        sidemessage = 0;
        menuc[1] = 0;
        menuc[2] = 0;
        if (!instance_exists(obj_writer))
        {
            global.msg[0] = "* But nobody came./";
            global.typer = 6;
            instance_create(30, 270, obj_writer);
        }
        menumax = 3;
        draw_text(480, 260, "Take");
        draw_text(480, 300, "Steal");
        draw_text(480, 340, "Read");
        draw_text(480, 380, "Exit");
        menuc[0] = min(menuc[0], menumax);
        draw_sprite(spr_heart, 0, 450, 270 + (menuc[0] * 40));
        if (button1_p() && onebuffer < 0)
        {
            onebuffer = 2;
            with (obj_writer)
                instance_destroy();
            if (menuc[0] == 0)
                menu = 1;
            if (menuc[0] == 1)
            {
                sell = 1;
                menu = 4;
            }
            if (menuc[0] == 2)
            {
                sell = 7;
                menu = 4;
            }
            if (menuc[0] == 3)
            {
                sell = 2;
                menu = 4;
            }
        }
    }
    if (menu == 1 || menu == 2)
    {
        for (i = 0; i < itemtotal; i += 1)
        {
            draw_text(60, 256 + (i * 30), shopitemname[i]);
            draw_text(320, 256 + (i * 30), "$0");
        }
        draw_text(60, 256 + (itemtotal * 30), "Exit");
        if (menu == 1)
        {
            menumax = itemtotal;
            if (sidemessage == 1 && !instance_exists(obj_writer))
            {
                global.msg[0] = "* (Taken.)/";
                global.typer = 6;
                instance_create(430, 260, obj_writer);
            }
            if (sidemessage == 4 && !instance_exists(obj_writer))
            {
                global.msg[0] = "* (No room.)/";
                global.typer = 6;
                instance_create(430, 260, obj_writer);
            }
            menuc[1] = min(menuc[1], menumax);
            draw_sprite(spr_heart, 0, 30, 266 + (menuc[1] * 30));
            if (button1_p() && onebuffer < 0)
            {
                onebuffer = 2;
                with (obj_writer)
                    instance_destroy();
                if (menuc[1] == menumax)
                    menu = 0;
                else
                {
                    menu = 2;
                    menuc[2] = 0;
                }
            }
            else if (button2_p() && twobuffer < 0 && onebuffer < 2)
            {
                twobuffer = 2;
                menu = 0;
                with (obj_writer)
                    instance_destroy();
            }
        }
        else
        {
            menumax = 1;
            draw_text(460, 260, "Take it.");
            draw_text(480, 340, "Yes");
            draw_text(480, 370, "No");
            menuc[2] = min(menuc[2], menumax);
            draw_sprite(spr_heart, 0, 450, 350 + (menuc[2] * 30));
            if (button2_p() && twobuffer < 0)
            {
                menu = 1;
                sidemessage = 0;
                twobuffer = 2;
                onebuffer = 2;
            }
            else if (button1_p() && onebuffer < 0 && twobuffer < 0)
            {
                onebuffer = 2;
                sidemessage = 0;
                if (menuc[2] == 0)
                {
                    noroom = 0;
                    _pocketed = 0;
                    var k = menuc[1];
                    if (itemtype[k] == "item")
                        scr_itemget(item[k]);
                    if (itemtype[k] == "weapon")
                        scr_weaponget(item[k]);
                    if (itemtype[k] == "armor")
                        scr_armorget(item[k]);
                    if (noroom == 0)
                    {
                        snd_play(snd_locker);
                        sidemessage = 1;
                    }
                    else
                        sidemessage = 4;
                }
                menu = 1;
            }
        }
    }
    if (menu == 4)
    {
        if (sell == 0)
            menu = 0;
        if (!instance_exists(obj_writer) && selling == 0)
        {
            selling = 1;
            if (sell == 1)
            {
                if (global.flag[2470] == 0)
                {
                    global.flag[2470] = 1;
                    global.gold += 650;
                    global.msg[0] = "* You took 650 D$ from behind&  the DJ table./%";
                }
                else
                    global.msg[0] = "* Nothing left./%";
            }
            if (sell == 7)
            {
                global.msg[0] = "* (There's a setlist taped to the&  table.)/";
                global.msg[1] = "* \"1. ROCK OUT  2. ROCK OUT&  3. don't stop the music\"/%";
            }
            if (sell == 2)
                global.msg[0] = "* .../%";
            global.typer = 6;
            instance_create(30, 270, obj_writer);
        }
        if (selling == 1 && !instance_exists(obj_writer))
        {
            if (sell == 2)
            {
                selling = 2;
                event_user(1);
            }
            else
            {
                menu = 0;
                sell = 0;
                selling = 0;
            }
        }
    }
    if (menu != 4 && menu != 99)
    {
        if (down_p())
        {
            menuc[menu] += 1;
            if (menuc[menu] > menumax)
                menuc[menu] = 0;
        }
        if (up_p())
        {
            menuc[menu] -= 1;
            if (menuc[menu] < 0)
                menuc[menu] = menumax;
        }
    }
    if (menu < 4)
    {
        draw_set_color(c_white);
        scr_84_set_draw_font("mainbig");
        draw_text(440, 420, "$" + string(global.gold));
        if ((menu == 1 || menu == 2) && menuc[1] < itemtotal)
        {
            if (itemtype[menuc[1]] == "item")
                scr_itemcheck_inventory_and_pocket(0);
            if (itemtype[menuc[1]] == "armor")
                scr_armorcheck_inventory(0);
            if (itemtype[menuc[1]] == "weapon")
                scr_weaponcheck_inventory(0);
            scr_84_set_draw_font("dotumche");
            if (itemcount > 0)
                draw_text(520, 430, "Space:" + ((itemcount < 10) ? "0" : "") + string(itemcount));
            else
                draw_text(520, 430, "NO SPACE");
        }
    }
    onebuffer -= 1;
    twobuffer -= 1;
}

// the little description / stat box that slides in over the shelf while picking an item
function scr_es_shop_preview()
{
    if (menu != 1 && menu != 2)
    {
        minimenuy = 220;
        exit;
    }
    if (menuc[1] < itemtotal)
        minimenuy = max(20, minimenuy - 20);
    else
        minimenuy = min(200, minimenuy + 40);
    if (minimenuy >= 200)
        exit;
    var k = menuc[1];
    if (k >= itemtotal)
        exit;
    scr_darkbox_black(400, minimenuy, 640, 255);
    draw_set_color(c_white);
    scr_84_set_draw_font("mainbig");
    draw_text(440, minimenuy + 28, string_hash_to_newline(shopdesc[k]));
    if (itemtype[k] != "weapon" && itemtype[k] != "armor")
        exit;
    scr_84_set_draw_font("dotumche");
    for (var p = 0; p < 3; p++)
    {
        var who = global.char[p];
        if (who == 0)
            continue;
        var face = spr_headkris;
        if (who == 2)
            face = spr_headsusie;
        if (who == 3)
            face = spr_headralsei;
        if (who == 4)
            face = spr_headnoelle;
        var lx = (p == 1) ? 100 : 0;
        var ly = (p == 2) ? 45 : 0;
        var can = scr_es_canequip(k, who);
        draw_sprite(face, can ? 0 : 8, 426 + lx, minimenuy + 140 + ly);
        if (!can)
            continue;
        var s0, s1, i0, i1;
        if (itemtype[k] == "weapon")
        {
            s0 = itematk[k] - global.itemat[who][0];
            s1 = itemmagic[k] - global.itemmag[who][0];
            i0 = 0;
            i1 = 1;
        }
        else
        {
            s0 = itemdef[k] - global.itemdf[who][1];
            s1 = itemdef[k] - global.itemdf[who][2];
            i0 = 2;
            i1 = 3;
        }
        var ss = [s0, s1];
        var ii = [i0, i1];
        for (var j = 0; j < 2; j++)
        {
            draw_set_color((ss[j] > 0) ? c_yellow : ((ss[j] < 0) ? c_aqua : c_white));
            draw_sprite_ext(spr_shopicon, ii[j], 470 + lx, minimenuy + ly + 135 + (20 * j), 1, 1, 0, c_white, 1);
            draw_text(490 + lx, minimenuy + ly + 135 + (20 * j), ((ss[j] > 0) ? "+" : "") + string(ss[j]));
        }
    }
    draw_set_color(c_white);
}

// ---- the new items ----

// scr_iteminfo (prepended): 60-63
function scr_es_iteminfo(_id)
{
    switch (_id)
    {
        case 60:
            itemnameb = "CDDonut";
            itemdescb = "Heals#110 HP";
            itemtarget = 1;
            value = 120;
            usable = 1;
            replaceable = 0;
            return 1;
        case 61:
            itemnameb = "DJMeal";
            itemdescb = "Heals#team#50HP";
            itemtarget = 2;
            value = 100;
            usable = 1;
            replaceable = 0;
            return 1;
        case 62:
            itemnameb = "RhythmTension";
            itemdescb = "65% TP#then 35%";
            itemtarget = 2;
            value = 150;
            usable = 1;
            replaceable = 63;
            return 1;
        case 63:
            itemnameb = "RhythmTension";
            itemdescb = "35% TP#left";
            itemtarget = 2;
            value = 75;
            usable = 1;
            replaceable = 0;
            return 1;
    }
    return 0;
}

// scr_itemuse (prepended): 60-63. Returns 1 when it handled the item.
function scr_es_itemuse(_id)
{
    var gc = (global.charselect < 3) ? global.char[global.charselect] : 0;
    switch (_id)
    {
        case 60:
            scr_healitem(global.charselect, 110);
            usable = 1;
            if (gc == 1)
                snd_play(snd_cd_bagel_kris);
            if (gc == 4)
                scr_itemcomment(global.charselect, "...it's still spinning.");
            return 1;
        case 61:
            scr_healitem_all(50);
            usable = 1;
            if (scr_havechar(4))
                scr_itemcomment(noepos, "Fries... they always had fries.");
            return 1;
        case 62:
        case 63:
            if (!global.fighting)
            {
                usable = 0;
                replaceable = 0;
                global.msg[0] = "* (It hums. It only works in battle.)/%";
                scr_itemdialoguer();
                return 1;
            }
            usable = 1;
            replaceable = (_id == 62) ? 63 : 0;
            scr_tensionheal(round(global.maxtension * ((_id == 62) ? 0.65 : 0.35)));
            snd_play(snd_cardrive);
            return 1;
    }
    return 0;
}

// scr_weaponinfo case 60: RampageGuitar
function scr_es_guitar_info()
{
    weaponnametemp = "RampageGuitar";
    weapondesctemp = "A beat-up electric guitar.#Somebody wrote DESS on the back.";
    wmessage2temp = "Hell yeah.";
    wmessage3temp = "I don't know how to play this...";
    wmessage4temp = "(...Dess had one just like this.)";
    weaponattemp = 5;
    weapondftemp = 2;
    weaponmagtemp = 0;
    weaponboltstemp = 0;
    weaponstyletemp = "?";
    weapongrazeamttemp = 0;
    weapongrazesizetemp = 0;
    weaponchar1temp = 1;
    weaponchar2temp = 0;
    weaponchar3temp = 0;
    weaponchar4temp = 1;
    weaponicontemp = 1;
    weaponabilityicontemp = 0;
    weaponabilitytemp = " ";
    value = 300;
}

// scr_armorinfo case 60: FrozenDrop
function scr_es_frozendrop_info()
{
    armornametemp = "FrozenDrop";
    armordesctemp = "A frozen teardrop on a chain.#It never melts.";
    amessage2temp = "Cold.";
    amessage3temp = "It's cold...";
    amessage4temp = "(It feels like it belongs to me.)";
    armorattemp = 2;
    armordftemp = 0;
    armormagtemp = 3;
    armorboltstemp = 0;
    armorgrazeamttemp = 0;
    armorgrazesizetemp = 0;
    armorchar1temp = 0;
    armorchar2temp = 0;
    armorchar3temp = 0;
    armorchar4temp = 1;
    armorabilitytemp = " ";
    armorabilityicontemp = 0;
    armoricontemp = 4;
    value = 250;
}

// the new items used in battle (scr_spell 260-263, runs in the hero; star = target)
function scr_es_itemspell(_id)
{
    switch (_id)
    {
        case 60:
            scr_healitemspell(110);
            break;
        case 61:
            scr_healallitemspell(50);
            break;
        case 62:
        case 63:
            scr_tensionheal(round(global.maxtension * ((_id == 62) ? 0.65 : 0.35)));
            snd_play(snd_cardrive);
            global.spelldelay = 15;
            break;
    }
    return 1;
}

// scr_itemnamelist (overworld ITEM menu): runs with itemid and i set by the caller
function scr_es_itemnamelist(_id)
{
    switch (_id)
    {
        case 60:
            global.itemname[i] = "CDDonut";
            return 1;
        case 61:
            global.itemname[i] = "DJMeal";
            return 1;
        case 62:
        case 63:
            global.itemname[i] = "RhythmTension";
            return 1;
    }
    return 0;
}

// scr_itemdesc_single: the long description in the ITEM menu ("" = not one of ours)
function scr_es_itemdesc(_id)
{
    switch (_id)
    {
        case 60:
            return "Heals 110 HP. A donut-shaped CD.#Still spinning.";
        case 61:
            return "Heals the team 50 HP.#A burger, fries and a drink.";
        case 62:
            return "Battle only. 65% TP now,#35% TP on the second use.";
        case 63:
            return "Battle only. 35% TP.#The last of the bottle.";
    }
    return "";
}
