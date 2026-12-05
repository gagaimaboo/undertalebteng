// Susie & Ralsei - the fight that replaces the carnival Queen fight in Even Stronger.
// This copy is the standalone test build: Chapter 2 boots straight into it.
//   global.sr_hard   1 = "Who do you think you are." (flag 2466 in the mod): the harder fight
//   global.sr_start  the attack the fight starts from (test menu)
//   global.sr_soul   0 red, 1 green (Gerson's shield), 2 purple (Chapter 5 lanes), 3 purple grid (the pink fight)

function scr_sr_on()
{
    return true;
}

// obj_initializer2, right before it picks the first room
function scr_sr_boot()
{
    if (variable_global_exists("sr_booted"))
        return false;
    global.sr_booted = 1;
    if (!variable_global_exists("sr_hard"))
        global.sr_hard = 0;
    if (!variable_global_exists("sr_start"))
        global.sr_start = 1;
    scr_sr_party();
    var m = instance_create(0, 0, obj_sr_menu);
    m.persistent = true;
    room_goto(room_dw_city_baseball);
    return true;
}

// Kris and Noelle, the way they'd walk into the carnival on the weird route
function scr_sr_party()
{
    global.darkzone = 1;
    global.plot = 99;
    global.char[0] = 1;
    global.char[1] = 4;
    global.char[2] = 0;
    global.lv = 3;
    global.llv = 3;
    global.maxhp[1] = 160;
    global.hp[1] = 160;
    global.at[1] = 14;
    global.df[1] = 2;
    global.mag[1] = 0;
    global.maxhp[4] = 130;
    global.hp[4] = 130;
    global.at[4] = 3;
    global.df[4] = 1;
    global.mag[4] = 22;
    global.charweapon[1] = 16;  // MechaSaber
    global.charweapon[4] = 13;  // ThornRing (the weird route's)
    global.tension = 0;
    global.maxtension = 250;
    global.flag[915] = 1;       // the weird route
    for (var i = 0; i < 12; i++)
        global.item[i] = 0;
    global.item[0] = 16;        // CD Bagel
    global.item[1] = 16;
    global.item[2] = 8;         // Darkburger
    global.item[3] = 8;
    global.item[4] = 25;        // SpagettiCode
    global.item[5] = 28;        // TensionGem
    global.item[6] = 2;         // ReviveMint
}

// test menu -> the battle
function scr_sr_start()
{
    global.interact = 1;
    global.hp[1] = global.maxhp[1];
    global.hp[4] = global.maxhp[4];
    global.tension = 0;
    // the fight's track: "Vs Susie - Remix Cover" by Vetrom (music/es_srfight.ogg); until it's there,
    // the weird route's Berdly theme
    global.flag[9] = 2;
    snd_free_all();
    var trk = "berdly_battle_heartbeat_true.ogg";
    if (file_exists(working_directory + "even_stronger/es_srfight.ogg"))
        trk = "es_srfight.ogg";
    global.currentsong[0] = snd_init(trk);
    global.currentsong[1] = mus_loop(global.currentsong[0]);
    scr_battle(250, 0, noone, noone, noone);
}

// game over -> straight back to the menu
function scr_sr_retry()
{
    audio_stop_all();
    snd_free_all();
    global.sr_booted = 1;
    global.interact = 0;
    var m = instance_create(0, 0, obj_sr_menu);
    m.persistent = true;
    room_goto(room_dw_city_baseball);
}

// scr_encountersetup case 250
function scr_sr_encounter()
{
    global.monsterinstancetype[0] = obj_sr_susie_enemy;
    global.monstertype[0] = 120;
    global.monstermakex[0] = xx + 450;
    global.monstermakey[0] = yy + 40;
    global.monsterinstancetype[1] = obj_sr_ralsei_enemy;
    global.monstertype[1] = 121;
    global.monstermakex[1] = xx + 470;
    global.monstermakey[1] = yy + 175;
    global.monstertype[2] = 0;
    global.battlemsg[0] = "* Susie and Ralsei block the way.";
    global.sr_phase = 0;
    global.sr_attack = global.sr_start;
    global.sr_lastattack = 0;
    global.sr_soul = 0;
    global.sr_burnt = 0;
    global.sr_susiedown = 0;
    global.sr_ralseidown = 0;
    global.sr_ralseikillable = 0;
    global.sr_ending = 0;
    if (global.sr_start >= 13)
    {
        global.sr_phase = 1;
        global.sr_susiedown = 1;
    }
    if (global.sr_start >= 18)
    {
        global.sr_phase = 2;
        global.sr_ralseidown = 1;
    }
}

// scr_monstersetup for types 120 (Susie) and 121 (Ralsei)
function scr_sr_monstersetup()
{
    var hard = global.sr_hard;
    if (global.monstertype[myself] == 120)
    {
        global.monstername[myself] = "Susie";
        // enough to see all twelve of her attacks: a turn of FIGHT + Ice Shock does ~450-600 here, Snowgrave ~1500
        global.monstermaxhp[myself] = hard ? 9000 : 7500;
        global.monsterat[myself] = hard ? 11 : 9;
        global.monsterdf[myself] = 2;
    }
    else
    {
        global.monstername[myself] = "Ralsei";
        // enough to see his five (and the ones after) before he goes down
        global.monstermaxhp[myself] = hard ? 5400 : 4500;
        global.monsterat[myself] = hard ? 11 : 9;
        global.monsterdf[myself] = 1;
    }
    global.monsterhp[myself] = global.monstermaxhp[myself];
    global.monsterexp[myself] = 0;
    global.monstergold[myself] = 0;
    global.sparepoint[myself] = 0;
    global.mercymod[myself] = 0;
    global.mercymax[myself] = 0;
    global.canact[myself][0] = 1;
    global.actname[myself][0] = "Check";
    global.actdesc[myself][0] = "";
    global.actactor[myself][0] = 0;
    for (var i = 1; i < 6; i++)
        global.canact[myself][i] = 0;
}

// scr_damage_enemy: neither of them goes down for good until the fight says so
function scr_sr_hplock(_who)
{
    if (global.monsterhp[_who] > 0 || !i_ex(global.monsterinstance[_who]))
        return;
    var inst = global.monsterinstance[_who];
    if (inst.object_index == obj_sr_susie_enemy)
    {
        global.monsterhp[_who] = 1;
        if (global.sr_ralseikillable)
            global.sr_ending = 1;
        else
            global.sr_susiedown = 1;
    }
    else if (inst.object_index == obj_sr_ralsei_enemy)
    {
        global.monsterhp[_who] = 1;
        if (global.sr_ralseikillable)
            global.sr_ending = 1;
        else
            global.sr_ralseidown = 1;
    }
}

// which attack comes next (called when a turn's bullets start)
//   Susie: 1, 2 once, then 3-12 looping; once she's down her finale (12) comes next, then the cutscene
//   Ralsei: 13-17 looping; once he's down, 18 then 19 (the ult); after that he can be killed
function scr_sr_nextattack()
{
    var a = global.sr_attack;
    global.sr_lastattack = a;
    if (a <= 11)
    {
        a++;
        if (global.sr_susiedown && a < 12)
            a = 12;
    }
    else if (a == 12)
    {
        a = global.sr_susiedown ? 13 : 3;
    }
    else if (a <= 17)
    {
        a++;
        if (a > 17)
            a = 13;
        if (global.sr_ralseidown && !global.sr_ralseikillable)
            a = 18;
    }
    else if (a == 18)
    {
        a = 19;
    }
    else
    {
        // after the ult they're spent: one hit on either of them ends it. Until then, his five again
        a = 13;
        global.sr_ralseikillable = 1;
    }
    global.sr_attack = a;
}

// difficulty: on the hard route everything is a bit faster, with a bit less time between hits
function scr_sr_spd(_v)
{
    return global.sr_hard ? (_v * 1.15) : _v;
}

function scr_sr_wait(_v)
{
    return global.sr_hard ? round(_v * 0.85) : _v;
}

// the battle box, in room coordinates
function scr_sr_box_l()
{
    if (!i_ex(obj_growtangle))
        return camerax() + 245;
    return obj_growtangle.x - (obj_growtangle.sprite_width / 2);
}

function scr_sr_box_r()
{
    if (!i_ex(obj_growtangle))
        return camerax() + 395;
    return obj_growtangle.x + (obj_growtangle.sprite_width / 2);
}

function scr_sr_box_t()
{
    if (!i_ex(obj_growtangle))
        return cameray() + 95;
    return obj_growtangle.y - (obj_growtangle.sprite_height / 2);
}

function scr_sr_box_b()
{
    if (!i_ex(obj_growtangle))
        return cameray() + 245;
    return obj_growtangle.y + (obj_growtangle.sprite_height / 2);
}

// soul modes
function scr_sr_soul(_mode)
{
    var prev = global.sr_soul;
    // staying green: keep the sword where it is (a buster that doesn't change the soul just flashes it)
    if (prev == _mode && _mode == 1 && i_ex(obj_spearblocker))
    {
        if (i_ex(obj_heart))
        {
            var f0 = instance_create(obj_heart.x + 10, obj_heart.y + 10, obj_sr_soulflash);
            f0.col = c_white;
        }
        exit;
    }
    global.sr_soul = _mode;
    with (obj_spearblocker)
        instance_destroy();
    with (obj_spearshot)
        instance_destroy();
    with (obj_purplecontrols)
        instance_destroy();
    if (!i_ex(obj_heart))
        exit;
    // leaving purple: Chapter 5's controller hides the heart and takes its movement; give both back
    obj_heart.canmove = 1;
    obj_heart.visible = 1;
    obj_heart.sprite_index = spr_heart;
    if (_mode == 0)
    {
        obj_heart.color = c_red;
        obj_heart.image_blend = c_white;
    }
    if (_mode == 1)
        instance_create(obj_heart.x, obj_heart.y, obj_spearblocker);
    // purple: Chapter 5's own purple soul. 2 = the strings (mode 1), 3 = the grid of Pink's fight (mode 2)
    if ((_mode == 2 || _mode == 3) && i_ex(obj_growtangle))
    {
        var pc = instance_create_depth(obj_growtangle.x, obj_growtangle.y, 4, obj_purplecontrols);
        if (_mode == 2)
        {
            pc.mode = 1;
            pc.lane_y = 1;
        }
        else
        {
            pc.mode = 2;
            pc.lane_x = 1;
            pc.lane_y = 2;
        }
    }
    if (prev != _mode)
    {
        snd_play(snd_bell);
        var f = instance_create(obj_heart.x + 10, obj_heart.y + 10, obj_sr_soulflash);
        f.col = (_mode == 1) ? c_lime : ((_mode == 0) ? c_red : make_color_rgb(213, 53, 217));
    }
}

// scr_damage_enemy, before the hit lands: Ralsei stays behind Susie until she's down
function scr_sr_damagefilter(_who, _dmg)
{
    if (!i_ex(global.monsterinstance[_who]))
        return _dmg;
    var inst = global.monsterinstance[_who];
    // after the ult, any hit at all is the last one
    if (global.sr_ralseikillable && _dmg > 0)
        return max(_dmg, global.monsterhp[_who]);
    if (inst.object_index == obj_sr_ralsei_enemy && global.sr_phase == 0 && _dmg > 0)
    {
        with (obj_sr_susie_enemy)
        {
            pose = 4;
            posetimer = 20;
        }
        return 0;
    }
    return _dmg;
}

// party battle sprites, flipped to face Kris and Noelle, with the usual hurt shake
function scr_sr_enemy_draw(_spr, _img)
{
    var w = sprite_get_width(_spr), ox = sprite_get_xoffset(_spr), oy = sprite_get_yoffset(_spr);
    var dx = x + (2 * (w - ox)), dy = y + (2 * oy);
    if (state == 3)
    {
        hurttimer -= 1;
        if (hurttimer < 0)
            state = 0;
        hurtshake += 1;
        if (hurtshake > 1)
        {
            if (shakex > 0)
                shakex -= 1;
            if (shakex < 0)
                shakex += 1;
            shakex = -shakex;
            hurtshake = 0;
        }
        var hw = sprite_get_width(hurtsprite), hox = sprite_get_xoffset(hurtsprite), hoy = sprite_get_yoffset(hurtsprite);
        draw_sprite_ext(hurtsprite, 0, x + (2 * (hw - hox)) + shakex, y + (2 * hoy), -2, 2, 0, image_blend, 1);
        return;
    }
    draw_sprite_ext(_spr, _img, dx + shakex, dy, -2, 2, 0, image_blend, image_alpha);
    if (flash > 0)
    {
        d3d_set_fog(true, c_white, 0, 0);
        draw_sprite_ext(_spr, _img, dx, dy, -2, 2, 0, c_white, flash);
        d3d_set_fog(false, c_black, 0, 0);
        flash -= 0.1;
    }
}

// one balloon per turn, from whoever has something to say before attack N
function scr_sr_line(_a)
{
    var h = global.sr_hard;
    var rep = global.sr_lastattack >= _a && _a >= 3;
    var r = [0, ""];
    switch (_a)
    {
        case 1: r = [0, h ? "...Kris.&Look at me.&LOOK at me." : "Kris.&Noelle.&That's far&enough."]; break;
        case 2: r = [1, h ? "Those eyes...&That's not&how Kris&looks at us." : "The city's&empty...&Everyone's&just GONE."]; break;
        case 3: r = [0, "Don't you DARE&walk past us&like we're&nothing!"]; break;
        case 4: r = [1, "Kris...&this isn't you.&I KNOW it&isn't."]; break;
        case 5: r = [0, "Ralsei taught&me this one.&Your turn&to learn it."]; break;
        case 6: r = [0, "Watch the&yellow ones.&They come&BACK."]; break;
        case 7: r = [1, "Susie, careful!&Noelle's&watching you."]; break;
        case 8: r = [0, "Every side,&Kris. Bet you&can't watch&'em all!"]; break;
        case 9: r = [0, "Red ones take&TWO hits.&Keep up!"]; break;
        case 10: r = [1, "Noelle...&you're shaking.&You don't have&to do this."]; break;
        case 11: r = [0, "HEY!&Eyes on ME!"]; break;
        case 12: r = [0, global.sr_susiedown ? "Huff... huff...&I'm not...&done yet...!" : "Still standing?&...Fine.&FINE!"]; break;
        case 13: r = [1, "Susie...&rest. I'll&take it from&here."]; break;
        case 14: r = [1, "Do you&remember&this song,&Kris?"]; break;
        case 15: r = [1, "Something in&me is...&waking up."]; break;
        case 16: r = [1, "I'm sorry.&I won't hold&back anymore."]; break;
        case 17: r = [1, "The fire&won't stop.&...Neither&will you."]; break;
        case 18: r = [0, "...Nobody...&touches...&HIM!!!"]; break;
        case 19: r = [1, h ? "Whoever you&are... you can't&have them." : "Together,&Susie...!"]; break;
    }
    if (rep)
    {
        var s0 = ["C'mon! Is&that all&you got?!", "I can do&this ALL day.", "Still here,&Kris.", "...Why won't&you say&anything?!"];
        var s1 = ["Please...&just stop.", "We're not&going anywhere.", "I'll keep&healing her.&As long as&it takes."];
        if (_a <= 12)
            r = [0, s0[irandom(3)]];
        else
            r = [1, s1[irandom(2)]];
    }
    return r;
}

function scr_sr_flavor()
{
    var a = global.sr_attack;
    if (a <= 2)
        return "* Susie grips her axe.&* Ralsei stands behind her.";
    if (a <= 12)
        return choose("* Susie's breathing hard.", "* Ralsei is whispering a healing spell.", "* Susie keeps herself between you and Ralsei.", "* Smells like burnt sugar and axe oil.");
    if (a <= 17)
        return choose("* Ralsei's hat is smoking.", "* Susie is still on the ground.", "* The carnival lights flicker.", "* Ralsei won't look away from you.");
    return "* They're both standing.&* Somehow.";
}

// Gerson's shield sprite, redrawn as Kris's sword (art/sr_kris_sword.png, exported next to the game)
function scr_sr_sword()
{
    if (variable_global_exists("sr_swordspr") && global.sr_swordspr >= 0)
        return global.sr_swordspr;
    global.sr_swordspr = -1;
    var f = working_directory + "even_stronger/sr_kris_sword.png";
    if (file_exists(f))
        global.sr_swordspr = sprite_add(f, 3, false, false, 32, 32);
    if (global.sr_swordspr < 0)
        return spr_heart;
    return global.sr_swordspr;
}

// the mod's own pixel art (art/*.png, exported next to the game), loaded once: _n frames, origin (_xo, _yo)
function scr_sr_art(_name, _n, _xo, _yo)
{
    var key = "sr_art_" + _name;
    if (variable_global_exists(key))
        return variable_global_get(key);
    var s = -1;
    var f = working_directory + "even_stronger/" + _name + ".png";
    if (file_exists(f))
        s = sprite_add(f, _n, false, false, _xo, _yo);
    if (s < 0)
        s = spr_pixel_white;
    else if (_name == "sr_fmask")
        sprite_collision_mask(s, false, 0, 0, 0, 0, 0, 2, 0);
    variable_global_set(key, s);
    return s;
}

// debug log (only does anything in test builds, where the harness exists)
function scr_sr_log(_msg)
{
    var f = asset_get_index("scr_es_test_log");
    if (f >= 0)
        script_execute(f, _msg);
}

// the fire Gerson's shell trail uses here (his trail was stars)
function scr_sr_firespr()
{
    return spr_incense_fire_bullet;
}

// how far the purple soul can go left/right on its strings: the box's half-width, less the soul
function scr_sr_purplexmax()
{
    if (!i_ex(obj_growtangle))
        return 63;
    return max(63, (obj_growtangle.sprite_width / 2) - 12);
}

// Ralsei's song (attack 14): THE WORLD REVOLVING, note for note (from the MIDI by ShinkoNet, at 190 BPM):
// the intro hook, then the lead. [frame, midi note, 1 = a lead note that also flies at you as a bullet]
function scr_sr_songnotes()
{
    return [[5, 87, 0], [9, 86, 0], [14, 87, 0], [19, 86, 0], [24, 87, 0], [33, 87, 0], [43, 87, 0], [47, 86, 0], [52, 87, 0], [57, 86, 0], [62, 87, 0], [76, 71, 1], [90, 64, 1], [104, 67, 1], [114, 78, 1], [123, 76, 1], [133, 71, 1], [142, 73, 1], [152, 75, 1], [227, 71, 1], [242, 64, 1], [256, 68, 1], [265, 75, 1], [279, 76, 1], [282, 75, 1], [284, 73, 1], [379, 71, 1], [393, 64, 1], [407, 67, 1], [417, 78, 1], [426, 76, 1], [436, 71, 1], [445, 73, 1], [455, 75, 1]];
}

// sings one note in Ralsei's own voice over a music box
function scr_sr_sing(_midi)
{
    while (_midi > 80)
        _midi -= 12;
    var p = power(2, (_midi - 71) / 12);
    snd_play_pitch(snd_sparkle_glock, 0.8 * p);
    snd_play_pitch(snd_txtral, 0.9 * p);
}
