// after the Cyber Field: the rollercoaster (scene11a), the trash landing (scene11b) and the
// city split (scene12), rewritten for Kris + Noelle. Queen has seen the field by now.

function scr_es_noelle_rsprite()
{
    return scr_es_noelle_changed() ? spr_noelle_walk_right_sad_dw : spr_noelle_walk_right_dw;
}

// ---------------------------------------------------------------- rollercoaster
// runs instead of obj_ch2_scene11a's Step (its Create still builds the coasters and the track).
// Queen calls in Berdly; his car fight can't be won; the Roaring Knight ends it, and then Kris ends the knight.
function scr_es_scene11a_step()
{
    if (!variable_instance_exists(id, "es_init"))
    {
        es_init = 1;
        es_shock = 0;
        es_boom = 0;
        es_boomt = 0;
        es_bdie = 0;
        es_blv = 0;
        es_kin = 0;
        es_kt = 0;
        es_roar = 0;
        es_rt = 0;
        es_sword = 0;
        es_si = 0;
        es_stimer = 0;
        kn = noone;
        es_kflick = 0;
        es_kft = 0;
        es_kfx = 0;
        es_kstrike = 0;
        es_kst = 0;
        es_bk = 0;
        es_kshard = noone;
        es_torn = 0;
        es_tt = 0;
        es_tornado = noone;
        es_bhp = 0;
        // back on the coaster after losing to the knight: it's already waiting (see scr_es_rc_retry)
        es_retry = scr_es_rc_retry();
        es_beam = 0;
        es_bm = noone;
        es_bmt = 0;
        es_ice = noone;
        // Kris and Noelle take the first two cars; Berdly's car waits offscreen
        coaster_ralsei.x = -2000;
        coaster_berdly.x = -2000;
        coaster_noelle.x = -2000;
        coaster_noelle.visible = 0;
        nise_berdly.visible = 0;
        with (obj_ch2_capsule)
            instance_destroy();
    }
    // the second car carries Noelle (after its own init picked Susie's sprite)
    if (i_ex(coaster_susie) && coaster_susie.init)
    {
        coaster_susie.character_sprite = es_shock ? spr_noelle_shocked_dw : scr_es_noelle_rsprite();
        coaster_susie.character_offset_y = -2;
        coaster_susie.character_offset_x = 4;
        coaster_susie.es_sleigh = 1;
    }
    if (con == -1 && obj_mainchara.x > 400 && obj_mainchara.y < 300)
    {
        con = 1;
        global.interact = 1;
        global.facing = 1;
        cutscene_master = scr_cutscene_make();
        cutscene_master.save_object[0] = id;
        scr_maincharacters_actors();
        qu = actor_count + 1;
        qu_actor = instance_create(camerax() + 700, 120, obj_actor);
        scr_actor_setup(qu, qu_actor, "queen");
        qu_actor.sprite_index = spr_queen_chair_2;
        c_sel(qu);
        c_autowalk(0);
        c_imagespeed(0.25);
        c_visible(0);
        qu_flame = actor_count + 2;
        qu_flame_actor = scr_dark_marker(camerax() + 700, 120, spr_queen_chair_flame_side);
        scr_actor_setup_nofacing(qu_flame, qu_flame_actor, "qu_flame");
        c_sel(qu_flame);
        c_imagespeed(0.25);
        c_stickto(qu_actor, 100);
        c_visible(0);

        // board
        c_sel(kr);
        c_walkdirect(478, kr_actor.y - 40, 15);
        c_delaycmd(16, "visible", 0);
        if (variable_instance_exists(id, "no"))
        {
            c_sel(no);
            c_walkdirect(478, kr_actor.y, 15);
            c_delaywalk(16, "u", 4, 20);
            c_delaycmd(37, "visible", 0);
        }
        c_wait(40);
        c_var_instance(coaster_entry, "depth", 5010);
        c_var_instance(coaster_entry_hood, "depth", 5000);
        c_var_instance(coaster_kris, "visible", 1);
        c_var_instance(coaster_susie, "visible", 1);
        c_wait(10);
        c_pannable(1);
        c_pan(650, 0, 120);
        c_wait(60);
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* ...a rollercoaster./", "es_rc_1");
        c_msgnextloc("\\E1* It goes toward that big fountain^1, Kris. The one leaking darkness./", "es_rc_2");
        c_msgnextloc("\\E0* ...nobody's in line./%", "es_rc_3");
        c_talk_wait();
        c_wait(30);

        // ride
        c_panspeed(15, 0, 30);
        c_var_lerp_instance(coaster_kris, "x", coaster_kris.x, 1220, 20);
        c_var_lerp_instance(coaster_susie, "x", coaster_susie.x, 1220, 20);
        c_wait(21);
        c_var_instance(coaster_kris, "siner_add0", 0.1);
        c_var_instance(coaster_susie, "siner_add0", 0.08);
        c_wait(5);
        c_var_instance(id, "looptrack", true);
        c_var_instance(id, "loopcity", true);
        c_wait(60);
        if (es_retry)
        {
            scr_es_rc_retry_scene();
            exit;
        }

        // Queen catches up. No capsules: she brought Berdly instead.
        c_sel(qu);
        c_setxy(1790, 90);
        c_sel(qu_flame);
        c_visible(1);
        c_sel(qu);
        c_visible(1);
        c_autowalk(0);
        c_walkdirect_wait(1585, 90, 20);
        c_wait(20);
        c_msgside("bottom");
        c_speaker("queen");
        c_msgsetloc(0, "\\E6* Stop^1. No^1. Keep Going^1. But Listen/", "es_rc_4");
        c_msgnextloc("\\E1* I Had A Whole Plan For This Ride/", "es_rc_5");
        c_msgnextloc("\\E7* Capturing Capsules^1. Dramatic Lighting^1. A Plot Twist/", "es_rc_6");
        c_msgnextloc("\\ED* I Cancelled All Of It/%", "es_rc_7");
        c_talk_wait();
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* ...why?/%", "es_rc_8");
        c_talk_wait();
        c_speaker("queen");
        c_msgsetloc(0, "\\E1* My Field Is Empty/", "es_rc_9");
        c_msgnextloc("\\E9* Sweet Is Not Answering His Phone/", "es_rc_10");
        c_msgnextloc("\\E6* My Capsules Would Only Become Two More Things You Broke/", "es_rc_11");
        c_msgnextloc("\\E1* So I Brought Something Better/", "es_rc_b1");
        c_msgnextloc("\\ED* Backup/%", "es_rc_b2");
        c_talk_wait();
        // Berdly rides in, weird-route serious, to the weird route's hidden track (his theme waits for the fight)
        c_mus("free_all");
        c_mus2("initloop", "d.ogg", 0);
        c_var_instance(coaster_berdly, "character_sprite", spr_berdlyb_idle_serious);
        c_var_instance(coaster_berdly, "character_offset_x", -52);
        c_var_lerp_instance(coaster_berdly, "x", 1890, 1490, 15);
        c_wait(10);
        c_soundplay(snd_impact);
        c_shake();
        c_var_instance(coaster_berdly, "siner_add0", 0.1);
        c_wait(20);
        c_speaker("berdly");
        c_msgsetloc(0, "\\E2* Fear not^1, my Queen!!/", "es_rc_b3");
        c_msgnextloc("\\E6* Lord Berdly has studied the footage!/", "es_rc_b4");
        c_msgnextloc("\\E0* ...Kris. Noelle./", "es_rc_b5");
        c_msgnextloc("\\E7* I won't let you two touch ANYONE else!!/%", "es_rc_b6");
        c_talk_wait();
        c_speaker("queen");
        c_msgsetloc(0, "\\E1* Wonderful Berdly I Will Be Watching/", "es_rc_b7");
        c_msgnextloc("\\E9* From Very Far Away/%", "es_rc_b8");
        c_talk_wait();
        c_sel(qu);
        c_walk("u", 10, 30);
        c_wait(30);
        c_speaker("noelle");
        c_msgsetloc(0, "\\E1* ...Berdly^1, please. Just go home./%", "es_rc_b9");
        c_talk_wait();
        c_speaker("berdly");
        c_msgsetloc(0, "\\E7* NEVER!!/%", "es_rc_b10");
        c_talk_wait();
        c_var_instance(id, "con", 10);
    }
    // Berdly's car fight. flag 9 = 2: the battle leaves the music alone, so his theme (started here)
    // keeps playing
    if (con == 10 && !instance_exists(obj_cutscene_master))
    {
        con = 11;
        global.flag[9] = 2;
        // now his weird-route theme
        snd_free_all();
        global.currentsong[0] = snd_init("berdly_battle_heartbeat_true.ogg");
        global.currentsong[1] = mus_loop(global.currentsong[0]);
        global.es_bturns = 0;
        es_bhp = 0;
        es_bm = 0;
        instance_create(0, 0, obj_berdly_encounter_setup);
        with (obj_battleback)
            instance_destroy();
    }
    if (con == 11 && instance_exists(obj_battlecontroller))
    {
        // 9999 HP so he can't be killed before the knight shows up; he still takes the damage
        if (global.monster[0] == 1)
        {
            if (es_bhp == 0)
            {
                es_bhp = 1;
                global.monstermaxhp[0] = 9999;
                global.monsterhp[0] = 9999;
            }
            if (global.monsterhp[0] < 999)
                global.monsterhp[0] = 999;
            global.mercymod[0] = 0;
        }
        if (global.mnfight == 2 && es_bm != 2)
            global.es_bturns++;
        es_bm = global.mnfight;
        // three turns in, back at the menu: the fight stops
        if (global.es_bturns >= 3 && global.mnfight == 0 && global.myfight == 0)
        {
            con = 12;
            es_t = 0;
            scr_es_coaster_teardown();
            with (obj_mainchara)
                visible = 0;
            with (obj_caterpillarchara)
                visible = 0;
            // the karts come back the same frame the battle's karts go away (no empty track)
            coaster_kris.visible = 1;
            coaster_susie.visible = 1;
            coaster_berdly.visible = 1;
            coaster_kris.animate = false;
            coaster_susie.animate = false;
            coaster_kris.character_sprite = spr_krisr_dark;
            coaster_berdly.character_sprite = spr_berdlyb_idle_serious;
            coaster_berdly.animate = false;
        }
    }
    // Berdly's last attack, the knight's slash, the knight
    if (con == 12)
    {
        es_t++;
        if (es_t == 20)
        {
            con = 13;
            coaster_kris.visible = 1;
            coaster_susie.visible = 1;
            coaster_berdly.visible = 1;
            coaster_berdly.character_sprite = spr_berdlyb_idle_serious;
            global.interact = 1;
            cutscene_master = scr_cutscene_make();
            c_msgside("bottom");
            c_wait(30);
            c_speaker("berdly");
            c_msgsetloc(0, "\\E8* ...heh. Heh heh./", "es_rc_c1");
            c_msgnextloc("\\EA* Queen showed me everything. The field. The ice. Sweet's stage./", "es_rc_c3");
            c_msgnextloc("\\E7* You'll never get to hurt anyone else!!/", "es_rc_c4");
            c_msgnextloc("\\E7* Take THIS!! My ultimate--/%", "es_rc_c5");
            c_talk_wait();
            // he throws a tornado at the karts (Berdly stays in his car)
            c_var_instance(id, "es_torn", 1);
            c_soundplay(snd_spearrise);
            c_wait(40);
            // BOOM: the music cuts out under Chapter 3's low cuts
            c_mus("free_all");
            c_var_instance(id, "es_boom", 1);
            c_wait(170);
            c_speaker("berdly");
            c_msgsetloc(0, "\\E8* ...wh..^1. what.../", "es_rc_c6");
            c_msgnextloc("\\E3* That wasn't..^1. them.../", "es_rc_c7");
            c_msgnextloc("\\E9* Queen..^1. I'm sorry^1. I really.../%", "es_rc_c8");
            c_talk_wait();
            c_wait(20);
            c_var_instance(id, "es_bdie", 1);
            c_wait(70);
            c_var_instance(id, "es_blv", 1);
            c_speaker("no_name");
            c_msgsetloc(0, "* Your LOVE increased./%", "es_rc_lv");
            c_talk_wait();
            c_wait(30);
            // the knight rolls in along the track
            c_var_instance(id, "es_kin", 1);
            // Chapter 3's knight ambience, fading in
            c_mus2("initloop", "knight_appears.ogg", 0);
            c_mus2("volume", 0, 0);
            c_mus2("volume", 1, 120);
            c_wait(120);
            c_speaker("noelle");
            c_msgsetloc(0, "\\E6* ...Berdly?/", "es_rc_k1");
            c_msgnextloc("\\E6* He's..^1. he's just..^1. gone./%", "es_rc_k2");
            c_talk_wait();
            c_wait(40);
            c_msc(24510);
            c_talk_wait();
            c_wait(30);
            c_speaker("noelle");
            c_msgsetloc(0, "\\E1* It just..^1. killed him. Like it was nothing./", "es_rc_k3");
            c_msgnextloc("\\E0* ...like it was us./%", "es_rc_k4");
            c_talk_wait();
            c_speaker("noelle");
            c_msgsetloc(0, "\\E6* H-hey! You!/", "es_rc_k5");
            c_msgnextloc("\\E6* Why did you--/%", "es_rc_k6");
            c_talk_wait();
            c_wait(90);
            c_speaker("noelle");
            c_msgsetloc(0, "\\E1* ...it's not going to answer^1, is it./%", "es_rc_k7");
            c_talk_wait();
            c_wait(30);
            c_msc(24512);
            c_talk_wait();
            c_wait(40);
            // the roar, then the sword
            c_mus("free_all");
            c_var_instance(id, "es_roar", 1);
            c_wait(265);
            c_var_instance(id, "es_sword", 1);
            c_wait(140);
            c_var_instance(id, "con", 20);
        }
    }
    // the knight fight: "Nuzlocke" by wd gaster (photons_negative) and audacitation
    if (con == 20 && !instance_exists(obj_cutscene_master))
    {
        con = 21;
        // from here on, coming back to the coaster skips straight to the knight
        scr_es_rc_mark(1);
        global.es_kfight = 1;
        global.es_kdone = 0;
        global.flag[9] = 2;
        global.batmusic[0] = snd_init("es_knight.ogg");
        global.flag[54] = 0;
        var km = scr_dark_marker(kn.x, kn.y, kn.sprite_index);
        kn.visible = 0;
        scr_battle(240, 1, km, 0, 0);
        with (obj_battleback)
            instance_destroy();
        global.flag[9] = 1;
    }
    // during the fight Kris and Noelle stay in their karts: the karts show their battle sprites
    if (con == 21)
    {
        coaster_kris.visible = 1;
        coaster_susie.visible = 1;
    }
    if (con == 21 && instance_exists(obj_battlecontroller))
    {
        scr_es_coaster_rider(coaster_kris, obj_herokris);
        scr_es_coaster_rider(coaster_susie, obj_heronoelle);
    }
    if (con == 21 && variable_global_exists("es_kdone") && global.es_kdone == 1 && !instance_exists(obj_battlecontroller))
    {
        con = 22;
        es_t = 0;
        with (obj_mainchara)
            visible = 0;
        with (obj_caterpillarchara)
            visible = 0;
    }
    // BlackKnife, then the unfinished track gives out
    if (con == 22)
    {
        es_t++;
        if (es_t == 40)
        {
            con = 23;
            coaster_kris.visible = 1;
            coaster_susie.visible = 1;
            coaster_kris.character_sprite = spr_krisr_dark;
            coaster_susie.character_sprite = scr_es_noelle_rsprite();
            kn.visible = 1;
            global.interact = 1;
            cutscene_master = scr_cutscene_make();
            c_msgside("bottom");
            // caught off guard: it flickers, like at the end of the Chapter 3 fight
            c_var_instance(id, "es_kflick", 1);
            c_wait(140);
            // Kris cuts it down while it's like that
            c_var_instance(id, "es_kstrike", 1);
            c_wait(130);
            c_var_instance(id, "es_bk", 1);
            c_wait(40);
            c_soundplay(snd_item);
            c_speaker("no_name");
            c_msgsetloc(0, "* (The knight's sword stayed behind.)/", "es_rc_e1");
            c_msgnextloc("* (Kris took it.)/", "es_rc_e2");
            c_msgnextloc("* (Kris equipped the BlackKnife.)/%", "es_rc_e3");
            c_talk_wait();
            c_wait(30);
            c_speaker("noelle");
            c_msgsetloc(0, "\\E6* ...Kris^1, your hands.../", "es_rc_e4");
            c_msgnextloc("\\E1* ...nevermind./%", "es_rc_e5");
            c_talk_wait();
            c_wait(30);
            c_mus("free_all");
            c_soundplay(snd_cardrive);
            c_var_instance(id, "es_shock", 1);
            c_var_instance(coaster_entry, "visible", 0);
            c_var_instance(coaster_entry_hood, "visible", 0);
            c_var_instance(id, "stoplooptrack", true);
            c_var_lerp_instance(coaster_kris, "x", coaster_kris.x, coaster_kris.x + 430, 40);
            c_var_instance(coaster_kris, "siner_add0", 0);
            c_var_lerp_instance(coaster_susie, "x", coaster_susie.x, coaster_susie.x + 430, 40);
            c_var_instance(coaster_susie, "siner_add0", 0);
            c_panspeed(15, 0, 40);
            c_wait(20);
            c_var_instance(whiteall, "x", 0);
            c_var_lerp_instance(whiteall, "image_alpha", 0, 1, 20);
            c_wait(20);
            c_soundplay(snd_badexplosion);
            c_wait(60);
            c_var_instance(blackall, "x", 0);
            c_var_lerp_instance(blackall, "image_alpha", 0, 1, 80);
            c_var_instance(id, "hide_border", true);
            c_wait(60);
            c_soundplay(snd_impact);
            c_wait(90);
            c_var_instance(id, "con", 49);
        }
    }
    if (con == 49 && !i_ex(obj_cutscene_master))
    {
        con = 60;
        scr_es_rc_mark(0);
        snd_free_all();
        global.plot = 64;
        room_goto(room_dw_city_intro);
    }
    if (con >= 12 && !d_ex() && !instance_exists(obj_writer))
    {
        with (obj_face)
            instance_destroy();
        with (obj_smallface)
            instance_destroy();
    }
    scr_es_scene11a_fx();
    // the track/city scrolling, same as vanilla
    if (loopcity)
    {
        loopcity = false;
        with (obj_ch2_scene11a_bg)
        {
            parallax = false;
            looping = true;
        }
    }
    if (looptrack)
    {
        looptrack = false;
        with (obj_ch2_scene11a_bg)
        {
            coaster_bg_1.x_speed = -15;
            cityscape_bg_1.x_speed = -0.5;
            cityscape_bg_2.x_speed = -1;
            for (var i = 0; i < 3; i++)
                coaster_track[i].x_speed = -15;
        }
    }
    if (stoplooptrack)
    {
        stoplooptrack = false;
        with (obj_ch2_scene11a_bg)
        {
            coaster_bg_1.x_speed = 0;
            for (var i = 0; i < 3; i++)
                coaster_track[i].x_speed = 0;
        }
    }
}

// where Berdly's rider is drawn (obj_coaster draws its actor at x + offset, scale 2)
// LV 3 (the party menu, the save file and the light world all read it), with the stats to match
function scr_es_berdly_lv(_silent = 0)
{
    if (global.flag[2456] == 1)
        exit;
    global.flag[2456] = 1;
    if (!_silent)
        snd_play(snd_levelup);
    global.lv = max(global.lv, 3);
    global.llv = max(global.llv, 3);
    scr_levelup();
}

function scr_es_berdly_rider_xy()
{
    var cb = coaster_berdly;
    var spr = cb.character_sprite;
    return [cb.x + cb.sinerx + cb.character_offset_x, cb.y + cb.sinery + cb.character_offset_y, spr];
}

// a kart shows its rider's battle sprite (the knight fight happens on the ride). The hero keeps
// drawing (its attacks run in its Draw), just invisibly, and the kart copies what it draws.
function scr_es_coaster_rider(_c, _hero)
{
    if (!i_ex(_c) || !instance_exists(_hero))
        exit;
    var h = instance_find(_hero, 0);
    h.image_alpha = 0;
    var spr = variable_instance_exists(h, "thissprite") ? h.thissprite : -1;
    var idx = variable_instance_exists(h, "index") ? h.index : 0;
    if (h.hurt == 1)
    {
        spr = h.hurtsprite;
        idx = h.hurtindex;
    }
    if (!sprite_exists(spr))
        exit;
    _c.visible = 1;
    _c.animate = false;
    _c.character_sprite = spr;
    if (_c.actor != -1 && i_ex(_c.actor))
        _c.actor.image_index = idx;
}

// the timed effects the cutscene switches on
function scr_es_scene11a_fx()
{
    // BOOM: the screen goes black, the knight's white slash, five cuts, then SWOON
    // Berdly's tornado: spins up at his car, then comes at the karts, growing
    if (es_torn == 1)
    {
        es_torn = 2;
        es_tt = 0;
        var r = scr_es_berdly_rider_xy();
        es_tornado = scr_dark_marker(r[0] - 30, r[1] - 10, spr_berdlyb_tornado);
        es_tornado.image_speed = 0.5;
        es_tornado.image_xscale = 1;
        es_tornado.image_yscale = 1;
        es_tornado.depth = coaster_berdly.depth - 5;
        es_tx0 = es_tornado.x;
        es_ty0 = es_tornado.y;
        es_tx1 = coaster_kris.x + 120;
    }
    if (es_torn == 2 && i_ex(es_tornado))
    {
        es_tt++;
        var p = min(1, es_tt / 55);
        es_tornado.x = lerp(es_tx0, es_tx1, p * p) + (sin(es_tt * 0.6) * 4);
        es_tornado.y = es_ty0 + (sin(es_tt * 0.25) * 6);
        es_tornado.image_xscale = 1 + (p * 2.2);
        es_tornado.image_yscale = es_tornado.image_xscale;
        if ((es_tt % 10) == 0)
            scr_es_sndx(snd_wing, 0.5, 0.6 + (p * 0.6));
    }
    if (es_boom == 1)
    {
        es_boomt++;
        if (es_boomt == 1)
        {
            // the knight's cut takes the tornado with it
            es_torn = 3;
            with (es_tornado)
                instance_destroy();
            blackall.x = 0;
            blackall.image_alpha = 1;
            blackall.depth = 60;
            var r = scr_es_berdly_rider_xy();
            es_slash = instance_create(r[0] + 40, r[1] + 50, obj_es_boomfx);
            es_slash.ang = [0];
            es_slash.grow = 0;
            es_slash.sc = 2;
            es_slash.life = 70;
            es_slash.depth = 40;
            scr_es_swoon_cuts();
        }
        if (es_boomt == 80)
        {
            blackall.image_alpha = 0;
            // his hit sprite: he never saw it coming
            coaster_berdly.animate = false;
            coaster_berdly.character_sprite = spr_berdlyb_shocked_battle;
            // Chapter 3's swoon hit: the big shake and its sound stack
            scr_es_shake(14, 14, 1);
            scr_es_sndx(snd_impact, 1, 1);
            scr_es_sndx(snd_closet_impact, 1, 1);
            scr_es_sndx(snd_closet_impact, 1, 0.5);
            scr_es_sndx(snd_bageldefeat, 0.8, 0.8);
            scr_es_sndx(snd_damage, 1, 1);
            scr_es_sndx(snd_glassbreak, 0.8, 0.4);
            var r = scr_es_berdly_rider_xy();
            instance_create(r[0] + 20, r[1] + 30, obj_es_swoon);
            es_boom = 2;
        }
    }
    // Berdly turns to dust; his car keeps rolling, empty
    if (es_bdie == 1)
    {
        es_bdie = 2;
        var r = scr_es_berdly_rider_xy();
        // a Lightner: Undertale's death, not a Darkner's red dust
        var d = instance_create(r[0] - (sprite_get_xoffset(r[2]) * 2), r[1] - (sprite_get_yoffset(r[2]) * 2), obj_es_vapor);
        d.sprite_index = r[2];
        d.image_index = 0;
        d.depth = coaster_berdly.depth - 1;
        d.follow = coaster_berdly;
        d.fx = d.x - (coaster_berdly.x + coaster_berdly.sinerx);
        d.fy = d.y - (coaster_berdly.y + coaster_berdly.sinery);
        coaster_berdly.character_offset_y = 9999;
        global.flag[2452] += 1;
    }
    // killing a Lightner is worth more than any Darkner: LV 3
    if (es_blv == 1)
    {
        es_blv = 2;
        scr_es_berdly_lv();
    }
    // the knight (Chapter 3's own cutscene knight): rolls in as a ball, unrolls, hovers
    if (es_kin == 1)
    {
        es_kin = 2;
        es_kt = 0;
        kn = instance_create(camerax() + 700, coaster_berdly.y - 70, obj_ch3_PTB02_roaringknight);
        kn.sprite_index = spr_roaringknight_ball_fly;
        kn.image_index = 0;
        kn.image_speed = 0.4;
        kn.ystart = kn.y;
        kn.depth = coaster_berdly.depth - 10;
        es_kx0 = kn.x;
        es_kx1 = coaster_berdly.x - 70;
        snd_play(snd_wing);
    }
    if (es_kin == 2 && i_ex(kn))
    {
        es_kt++;
        if (es_kt <= 30)
        {
            var p = es_kt / 30;
            kn.x = lerp(es_kx0, es_kx1, 1 - ((1 - p) * (1 - p)));
        }
        if (es_kt == 31)
        {
            kn.sprite_index = spr_roaringknight_ball_transition;
            kn.image_index = 0;
            kn.image_speed = 0.4;
            snd_play(snd_impact);
        }
        if (es_kt == 53)
        {
            kn.sprite_index = spr_roaringknight_idle_overworld;
            kn.image_index = 0;
            kn.image_speed = 0;
            es_kin = 3;
        }
    }
    // the roar: Chapter 3's own (obj_knight_roaring_fx), the knight hidden while it plays
    if (es_roar == 1)
    {
        es_roar = 2;
        es_rt = 0;
        kn.state = 99;
        kn.visible = 0;
        with (obj_knight_roaring_fx)
            instance_destroy();
        instance_create(kn.x + 20, kn.y - 20, obj_knight_roaring_fx);
    }
    if (es_roar == 2)
    {
        es_rt++;
        if (es_rt == 255)
        {
            kn.visible = 1;
            kn.state = 0;
            es_roar = 3;
        }
    }
    // the retry: the knight reaches for Noelle's power (Chapter 3's reach at Toriel), and it freezes
    if (es_beam == 1 && i_ex(kn))
    {
        es_beam = 10;
        es_bm = instance_create(kn.x, kn.y, obj_ch3_PTB02_roaringknight_pull_test);
        es_bm.depth = kn.depth - 5;
        es_bm.base_sprite = spr_roaringknight_reach_base;
        // where Noelle's rider is drawn on her sleigh (same as scr_es_berdly_rider_xy)
        var cs = coaster_susie;
        es_bm.es_ex = cs.x + cs.sinerx + cs.character_offset_x + 24;
        es_bm.es_ey = cs.y + cs.sinery + cs.character_offset_y + 36;
        kn.state = 4;
        kn.hover_pause = true;
        kn.visible = 0;
        snd_play_x(snd_knight_stretch, 1, 0.6);
    }
    if (es_beam == 2 && i_ex(es_bm))
    {
        es_beam = 11;
        // snapshot the beam as it is, then freeze the snapshot
        var cx = camerax();
        var cy = cameray();
        var trix = (es_bm.hand_x_pos + 16) - cx;
        var triy = (es_bm.hand_y_pos + 12) - cy;
        var hh = es_bm.triheight;
        var ex = -100;
        var ey = es_bm.es_ey - cy;
        var sf = surface_create(640, 480);
        surface_set_target(sf);
        draw_clear_alpha(c_black, 0);
        draw_set_color(c_purple);
        draw_set_alpha(0.75);
        draw_triangle(trix, triy, ex, ey + hh, ex + 20, ey - hh, false);
        draw_set_alpha(1);
        surface_reset_target();
        var spr = sprite_create_from_surface(sf, 0, 0, 640, 480, false, false, 0, 0);
        surface_free(sf);
        es_ice = instance_create(cx, cy, obj_es_icebeam);
        es_ice.sprite_index = spr;
        es_ice.depth = es_bm.depth - 1;
        es_ice.bx0 = 0;
        es_ice.bx1 = min(640, trix);
        es_ice.by0 = max(0, min(ey - hh, triy));
        es_ice.by1 = min(480, max(ey + hh, triy));
        // the real beam stops pulling (its shape stays in the ice)
        es_bm.con = 8;
        es_bm.triheight = 0;
    }
    if (es_beam == 3)
    {
        es_beam = 12;
        es_bmt = 0;
        with (es_ice)
            con = 1;
        snd_play(snd_break2);
        scr_es_sndx(snd_glassbreak, 1, 0.9);
        scr_es_shake(8, 8, 2);
        if (i_ex(es_bm))
            es_bm.con = 7;
    }
    if (es_beam == 12)
    {
        es_bmt++;
        if (es_bmt == 17)
        {
            with (es_bm)
                instance_destroy();
            if (i_ex(kn))
            {
                kn.state = 0;
                kn.hover_pause = false;
                kn.visible = 1;
                kn.sprite_index = spr_roaringknight_idle_overworld;
                kn.image_speed = 0;
            }
            es_beam = 13;
        }
    }
    // the sword: the cutscene knight's own draw-sword sequence
    if (es_sword == 1)
    {
        es_sword = 2;
        kn.draw_sword = true;
    }
    // caught off guard: the Chapter 3 cutscene knight's own static flicker (state 3), wavering
    if (es_kflick == 1 && i_ex(kn))
    {
        if (es_kft == 0)
        {
            es_kfx = kn.x;
            kn.state = 3;
            kn.static_timer = 0;
        }
        es_kft++;
        if (es_kft < 30)
            kn.x = es_kfx + (sin(es_kft * 0.3) * 20);
        else
            kn.x = scr_movetowards(kn.x, es_kfx, 2);
    }
    // Kris cuts it down from the kart
    if (es_kstrike == 1)
    {
        es_kstrike = 2;
        es_kst = 0;
        coaster_kris.animate = true;
        coaster_kris.character_sprite = spr_krisb_attackready;
    }
    if (es_kstrike == 2)
    {
        es_kst++;
        // a plain Kris slash, like his FIGHT
        if (es_kst == 14)
        {
            coaster_kris.character_sprite = spr_krisb_attack;
            snd_play(snd_laz_c);
            var sh = scr_dark_marker(kn.x + 20, kn.y + 30, spr_attack_cut1);
            sh.image_speed = 0.334;
            sh.depth = kn.depth - 20;
            sh.image_xscale = 2.5;
            sh.image_yscale = 2.5;
            es_kshard = sh;
        }
        if (es_kst == 20)
        {
            snd_play(snd_damage);
            scr_es_shake(6, 6, 2);
        }
        if (es_kst == 26 && i_ex(es_kshard))
            with (es_kshard)
                instance_destroy();
        if (es_kst == 50)
        {
            // it's gone. for real this time
            es_kflick = 2;
            kn.state = 99;
            snd_stop(snd_tv_static);
            var spr = kn.sprite_index;
            var d = instance_create(kn.x - (sprite_get_xoffset(spr) * 2), kn.y - (sprite_get_yoffset(spr) * 2), obj_deathanim);
            d.sprite_index = spr;
            d.image_index = kn.image_index;
            d.image_xscale = 2;
            d.image_yscale = 2;
            d.depth = kn.depth;
            kn.visible = 0;
            global.flag[2452] += 1;
        }
        if (es_kst == 72)
        {
            coaster_kris.animate = false;
            coaster_kris.character_sprite = spr_krisr_dark;
            es_kstrike = 3;
        }
    }
    // the sword stays behind
    if (es_bk == 1)
    {
        es_bk = 2;
        with (kn)
            instance_destroy();
        scr_es_get_blackknife();
    }
}

// play a sound at a volume and pitch
function scr_es_sndx(_snd, _vol, _pitch)
{
    var s = snd_play(_snd);
    snd_volume(s, _vol, 0);
    snd_pitch(s, _pitch);
    return s;
}

// ---------------------------------------------------------------- trash landing
function scr_es_scene11b_step()
{
    if (con == 0)
    {
        global.interact = 1;
        snd_free_all();
        con = 1;
    }
    if (con == 1)
    {
        con = 3;
        global.facing = 0;
        cutscene_master = scr_cutscene_make();
        scr_maincharacters_actors();
        kr_actor.sprite_index = spr_krisd_dark;
        var hasno = variable_instance_exists(id, "no");
        if (hasno)
            no_actor.sprite_index = scr_es_noelle_changed() ? spr_noelle_walk_down_sad_dw : spr_noelle_walk_down_dw;
        c_pannable(1);
        c_sel(kr);
        c_flip("y");
        c_setxy(368, 186);
        if (hasno)
        {
            c_sel(no);
            c_flip("y");
            c_setxy(262, 162);
        }
        c_var_lerp_instance(blackall, "image_alpha", 1, 0, 30);
        c_wait(70);
        if (hasno)
        {
            c_sel(no);
            c_autowalk(0);
            c_walk_wait("d", 5, 5);
            c_wait(10);
            c_flip("y");
            c_walk_wait("u", 5, 12);
            c_autowalk(1);
            c_walkdirect_wait(282, 214, 18);
            c_facing("r");
            c_wait(15);
        }
        c_sel(kr);
        c_autowalk(0);
        c_walk_wait("d", 5, 5);
        c_wait(10);
        c_flip("y");
        c_autodepth(0);
        c_walk_wait("u", 5, 10);
        c_autodepth(1);
        c_autowalk(1);
        c_walkdirect_wait(352, 222, 18);
        c_facing("l");
        c_wait(20);
        if (hasno)
        {
            c_sel(no);
            c_facing("r");
            c_speaker("noelle");
            c_msgsetloc(0, "\\E6* ...we landed in garbage./", "es_tr_1");
            c_msgnextloc("\\E1* She blew up the ride^1, Kris. With us on it./", "es_tr_2");
            c_msgnextloc("\\E9* She wanted us gone that badly./%", "es_tr_3");
            c_talk_wait();
            c_wait(30);
            c_speaker("noelle");
            if (scr_es_noelle_changed())
            {
                c_msgsetloc(0, "\\E0* ...my hands aren't even shaking anymore./", "es_tr_4");
                c_msgnextloc("\\E1* That's weird^1, right? It should be shaking./%", "es_tr_5");
            }
            else
            {
                c_msgsetloc(0, "\\E6* My hands are shaking./", "es_tr_6");
                c_msgnextloc("\\E1* ...it's just the cold. It's always the cold./%", "es_tr_7");
            }
            c_talk_wait();
            c_wait(20);
            c_msgsetloc(0, "\\E1* C'mon. Let's keep going./%", "es_tr_8");
            c_talk_wait();
            c_sel(no);
            c_facing("r");
            c_wait(10);
        }
        c_panobj(kr_actor, 10);
        c_wait(10);
        c_sel(kr);
        c_facing("d");
        c_pannable(0);
        c_actortokris();
        c_actortocaterpillar();
        c_mus2("initloop", "alley_ambience.ogg", 0);
        c_terminatekillactors();
        con = 4;
    }
    if (con == 4 && !i_ex(obj_cutscene_master))
    {
        global.interact = 0;
        global.facing = 0;
        global.plot = 65.5;
        con = -1;
    }
}

// ---------------------------------------------------------------- city split
// vanilla splits the party here (Susie takes Ralsei). Nobody's here to split from.
function scr_es_scene12_step()
{
    if (con == -1)
    {
        con = 1;
        global.interact = 1;
        global.facing = 0;
    }
    if (con == 1)
    {
        con = 3;
        with (obj_mainchara)
            visible = 0;
        with (obj_caterpillarchara)
            visible = 0;
        cutscene_master = scr_cutscene_make();
        kr = 0;
        kr_actor = instance_create(-20, 628, obj_actor);
        scr_actor_setup(kr, kr_actor, "kris");
        kr_actor.sprite_index = spr_krisr_dark;
        no = 1;
        no_actor = instance_create(-100, 612, obj_actor);
        scr_actor_setup(no, no_actor, "noelle");
        no_actor.sprite_index = scr_es_noelle_rsprite();
        c_sel(kr);
        c_walkdirect(242, 628, 45);
        c_delayfacing(60, "u");
        c_sel(no);
        c_walkdirect_wait(330, 612, 60);
        c_facing("u");
        c_wait(40);
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* ...the road splits./", "es_sp_1");
        c_msgnextloc("\\E1* I guess this is where people would split up^1, huh?/", "es_sp_2");
        c_facing("l");
        c_msgnextloc("\\E0* ...I'm not going anywhere without you^1, Kris./", "es_sp_3");
        c_msgnextloc("\\E1* ...not after all that./%", "es_sp_4");
        c_talk_wait();
        c_wait(15);
        c_sel(no);
        c_walkdirect_wait(282, 628, 10);
        c_facing("r");
        c_sel(kr);
        c_facing("r");
        c_actortokris();
        c_actortocaterpillar();
        c_terminatekillactors();
        con = 50;
    }
    if (con == 50 && !i_ex(obj_cutscene_master))
    {
        with (obj_mainchara)
            visible = 1;
        with (obj_caterpillarchara)
            visible = 1;
        global.plot = 66;
        global.interact = 0;
        global.facing = 0;
        con = 0;
        scr_tempsave();
    }
}

// ---------------------------------------------------------------- city01
// vanilla: Noelle hides from Queen and joins Kris here. Now Queen comes looking for her lackey,
// sees who's standing in the alley, and backs away.
function scr_es_city01_step()
{
    if (i_ex(noellemarker))
        noellemarker.visible = 0;
    if (con == -1 && obj_mainchara.x > x)
    {
        con = 2;
        global.interact = 1;
        global.facing = 1;
        cutscene_master = scr_cutscene_make();
        scr_maincharacters_actors();
        qu = actor_count + 1;
        qu_actor = instance_create(camerax() + 645, cameray() + view_hport[0] + 200, obj_actor);
        scr_actor_setup(qu, qu_actor, "queen");
        qu_actor.sprite_index = spr_queen_walk_up;
        var hasno = variable_instance_exists(id, "no");
        c_mus2("volume", 0, 30);
        c_sel(kr);
        c_walkdirect(210, 222, 15);
        c_delayfacing(16, "r");
        if (hasno)
        {
            c_sel(no);
            c_walkdirect(170, 200, 15);
            c_delayfacing(16, "r");
        }
        c_pannable(1);
        c_panspeed_wait(5, 0, 18);
        c_mus("free_all");
        c_wait(20);
        c_speaker("queen");
        c_msgsetloc(0, "\\E1* Berdly^1? Berdly Darling Where Are You/%", "es_c1_1");
        c_talk_wait();
        c_sel(qu);
        c_walkdirect_wait(645, 173, 40);
        c_wait(15);
        c_facing("l");
        c_emote("!", 30, 15);
        c_wait(30);
        c_speaker("queen");
        c_msgsetloc(0, "\\ED* ..^1. Oh/", "es_c1_2");
        c_msgnextloc("\\E1* Kris^1. Noelle/", "es_c1_3");
        c_msgnextloc("\\E9* My Lackey Went To Stop You Two On The Rollercoaster/", "es_c1_4");
        c_msgnextloc("\\E5* He Has Not Called Me Back/%", "es_c1_5");
        c_talk_wait();
        if (hasno)
        {
            c_wait(20);
            c_speaker("noelle");
            c_msgsetloc(0, "\\E6* ...he's not going to./", "es_c1_6");
            c_msgnextloc("\\E1* Something else got to him first./%", "es_c1_7");
            c_talk_wait();
        }
        c_wait(30);
        c_speaker("queen");
        c_msgsetloc(0, "\\ED* ..^1. I See/", "es_c1_8");
        c_msgnextloc("\\E1* I Am Going To Back Away Now/", "es_c1_9");
        c_msgnextloc("\\E4* Slowly/%", "es_c1_10");
        c_talk_wait();
        if (hasno)
        {
            c_sel(no);
            c_walk("r", 2, 10);
            c_wait(12);
        }
        c_sel(qu);
        c_autowalk(0);
        c_walk_wait("d", 2, 30);
        c_autowalk(1);
        c_walk_wait("d", 8, 40);
        c_wait(40);
        if (hasno)
        {
            c_sel(no);
            c_facing("l");
            c_speaker("noelle");
            c_msgsetloc(0, "\\E6* ...she didn't even ask what happened to him./", "es_c1_11");
            c_msgnextloc("\\E1* I don't think she wanted to know./%", "es_c1_12");
            c_talk_wait();
        }
        c_panobj(kr_actor, 15);
        c_wait(15);
        c_pannable(0);
        c_actortokris();
        c_actortocaterpillar();
        c_terminatekillactors();
        con = 50;
    }
    if (con == 50 && !i_ex(obj_cutscene_master))
    {
        con = 0;
        global.plot = 70;
        global.interact = 0;
        global.facing = 0;
        snd_free_all();
        var savepoint = instance_create(360, 185, obj_savepoint);
        savepoint.depth = alleyoverlay.depth - 100;
        scr_tempsave();
    }
}

// ---------------------------------------------------------------- city07: the carnival
// vanilla: Susie and Ralsei rejoin. Here they see Kris and Noelle and back away,
// and Queen finally stops running. The early Queen fight, then her death.
function scr_es_city07_step()
{
    if (con == -1 && obj_mainchara.x > (x - 60))
    {
        con = 1;
        global.interact = 1;
        global.facing = 1;
        cutscene_master = scr_cutscene_make();
        scr_maincharacters_actors();
        var hasno = variable_instance_exists(id, "no");
        es_su = actor_count + 1;
        es_su_actor = instance_create(camerax() - 80, 205, obj_actor);
        scr_actor_setup(es_su, es_su_actor, "susie");
        es_su_actor.sprite_index = spr_susie_walk_right_dw;
        es_ra = actor_count + 2;
        es_ra_actor = instance_create(camerax() - 140, 225, obj_actor);
        scr_actor_setup(es_ra, es_ra_actor, "ralsei");
        es_ra_actor.sprite_index = spr_ralsei_walk_right;
        qu = actor_count + 3;
        qu_actor = instance_create(camerax() + 720, 167, obj_actor);
        scr_actor_setup(qu, qu_actor, "queen");
        qu_actor.sprite_index = spr_queen_walk_left;
        c_mus2("volume", 0, 30);
        c_wait(30);
        c_mus("free_all");
        // Susie and Ralsei catch up
        c_speaker("ralsei");
        c_msgsetloc(0, "\\EP* Kris!!!!^1! There you are!!!/%", "es_c7_1");
        c_talk_wait();
        c_sel(es_su);
        c_walkdirect(camerax() + 150, 205, 30);
        c_sel(es_ra);
        c_walkdirect_wait(camerax() + 90, 225, 30);
        c_sel(kr);
        c_facing("l");
        if (hasno)
        {
            c_sel(no);
            c_facing("l");
        }
        c_speaker("susie");
        c_msgsetloc(0, "\\E7* Kris!^1! We've been looking all over for--/%", "es_c7_2");
        c_talk_wait();
        c_sel(es_su);
        c_emote("!", 30, 15);
        c_sel(es_ra);
        c_emote("!", 30, 15);
        c_wait(40);
        c_speaker("ralsei");
        c_msgsetloc(0, "\\EL* ..^1. K-Kris?/", "es_c7_3");
        c_msgnextloc("\\EL* The screens all over the city..^1. they kept showing your faces./", "es_c7_4");
        c_msgnextloc("\\EL* They said everyone who got close to you two.../%", "es_c7_5");
        c_talk_wait();
        c_speaker("susie");
        c_msgsetloc(0, "\\E6* N..^1. Noelle!?/", "es_c7_6");
        c_msgnextloc("\\EK* ...why's it so cold around you?/%", "es_c7_7");
        c_talk_wait();
        if (hasno)
        {
            c_speaker("noelle");
            if (scr_es_noelle_changed())
                c_msgsetloc(0, "\\E1* Hi^1, Susie./%", "es_c7_8");
            else
                c_msgsetloc(0, "\\E6* S-Susie^1, I.../%", "es_c7_9");
            c_talk_wait();
        }
        c_wait(20);
        c_sel(es_su);
        c_autowalk(0);
        c_walk("l", 2, 10);
        c_sel(es_ra);
        c_autowalk(0);
        c_walk_wait("l", 2, 10);
        c_speaker("susie");
        c_msgsetloc(0, "\\EK* ...Kris. Whatever you two did./", "es_c7_10");
        c_msgnextloc("\\E6* I don't wanna know./%", "es_c7_11");
        c_talk_wait();
        c_speaker("ralsei");
        c_msgsetloc(0, "\\EL* Susie^1, maybe we should.../%", "es_c7_12");
        c_talk_wait();
        c_speaker("susie");
        c_msgsetloc(0, "\\E1* Yeah. We're going./", "es_c7_13");
        c_msgnextloc("\\EK* We'll find the Fountain ourselves./%", "es_c7_14");
        c_talk_wait();
        c_sel(es_su);
        c_walk("l", 2, 20);
        c_sel(es_ra);
        c_walk_wait("l", 2, 20);
        c_sel(es_su);
        c_autowalk(1);
        c_walk("l", 8, 40);
        c_sel(es_ra);
        c_autowalk(1);
        c_walk_wait("l", 8, 40);
        c_wait(40);
        if (hasno)
        {
            c_speaker("noelle");
            c_msgsetloc(0, "\\E6* ...she looked at me like I was a monster^1, Kris./%", "es_c7_15");
            c_talk_wait();
        }
        c_wait(30);
        // Queen stops running
        c_sel(qu);
        c_walkdirect_wait(camerax() + 470, 167, 50);
        c_sel(kr);
        c_facing("r");
        if (hasno)
        {
            c_sel(no);
            c_facing("r");
        }
        c_wait(20);
        c_speaker("queen");
        c_msgsetloc(0, "\\E1* So/", "es_c7_16");
        c_msgnextloc("\\E9* This Is Where You Ended Up/", "es_c7_17");
        c_msgnextloc("\\ED* My Carnival^1. My Arcade^1. My Lovely Little Baseball Game/", "es_c7_18");
        c_msgnextloc("\\E5* I Have Been Running From You Two Since The Field/", "es_c7_19");
        c_msgnextloc("\\E6* No More/", "es_c7_20");
        c_msgnextloc("\\E1* I Am Queen And This Is My City/", "es_c7_21");
        c_msgnextloc("\\E7* And I Will: Protect It/%", "es_c7_22");
        c_talk_wait();
        c_var_instance(id, "con", 20);
    }
    // the fight
    if (con == 20 && !instance_exists(obj_cutscene_master))
    {
        con = 21;
        with (obj_actor)
            visible = 0;
        es_qx = qu_actor.x;
        es_qy = qu_actor.y;
        var queen_marker = scr_dark_marker(qu_actor.x, qu_actor.y, qu_actor.sprite_index);
        obj_mainchara.cutscene = 1;
        obj_mainchara.x = kr_actor.x;
        obj_mainchara.y = kr_actor.y;
        if (variable_instance_exists(id, "no") && i_ex(global.cinstance[0]))
        {
            global.cinstance[0].x = no_actor.x;
            global.cinstance[0].y = no_actor.y;
        }
        global.flag[2451] = 1;
        global.flag[9] = 2;
        global.batmusic[0] = snd_init("queen_boss.ogg");
        global.flag[54] = 0;
        scr_battle(59, 1, queen_marker, 0, 0);
        if (i_ex(obj_battleback))
            instance_destroy(obj_battleback);
        global.flag[9] = 1;
    }
    if (con == 21)
    {
        // her track, slowed
        if (variable_global_exists("batmusic") && is_array(global.batmusic) && array_length(global.batmusic) > 1)
            audio_sound_pitch(global.batmusic[1], 0.82);
        // the moment she hits 0, the fight is over
        if (i_ex(obj_battlecontroller) && global.monsterhp[0] <= 0)
        {
            con = 22;
            es_endt = 0;
            global.flag[2452] += 1;
            global.flag[2451] = 0;
            scr_es_queen_teardown();
        }
    }
    if (con == 22)
    {
        es_endt++;
        if (es_endt == 30)
            scr_es_queen_death_scene();
    }
    // the portrayals and her real death, set from inside the cutscene
    if (variable_instance_exists(id, "es_qdie") && es_qdie == 1)
    {
        es_qdie = 2;
        var d = instance_create(qu_actor.x - (sprite_get_xoffset(qu_actor.sprite_index) * 2), qu_actor.y - (sprite_get_yoffset(qu_actor.sprite_index) * 2), obj_deathanim);
        d.sprite_index = qu_actor.sprite_index;
        d.image_index = qu_actor.image_index;
        d.image_xscale = 2;
        d.image_yscale = 2;
        d.depth = qu_actor.depth;
        qu_actor.visible = 0;
    }
    if (con == 50 && !instance_exists(obj_cutscene_master))
    {
        con = 0;
        with (obj_es_portrayal)
            instance_destroy();
        // Berdly's fight (city08) never happens: he already ran
        global.plot = 99;
        global.interact = 0;
        global.facing = 0;
        obj_mainchara.cutscene = 0;
        snd_free_all();
        scr_tempsave();
    }
}

function scr_es_queen_teardown()
{
    snd_free_all();
    with (obj_monsterparent)
        instance_destroy();
    with (obj_bulletparent)
        instance_destroy();
    with (obj_heroparent)
        instance_destroy();
    with (obj_queen_bulletcontroller)
        instance_destroy();
    with (obj_queen_throw_controller)
        instance_destroy();
    with (obj_writer)
        instance_destroy();
    with (obj_growtangle)
        instance_destroy();
    with (obj_heart)
        instance_destroy();
    with (obj_tensionbar)
        instance_destroy();
    with (obj_battlealphaer)
        instance_destroy();
    if (i_ex(obj_battleback))
    {
        with (obj_battleback)
            destroy = 1;
    }
    with (obj_battlecontroller)
        instance_destroy();
    global.fighting = 0;
    with (obj_mainchara)
    {
        visible = 1;
        cutscene = 1;
    }
    with (obj_caterpillarchara)
    {
        visible = 1;
        image_alpha = 1;
    }
}

// Queen's last words (script draft: "Queen's death scene")
function scr_es_queen_death_scene()
{
    with (obj_actor)
        instance_destroy();
    global.interact = 1;
    cutscene_master = scr_cutscene_make();
    scr_maincharacters_actors();
    var hasno = variable_instance_exists(id, "no");
    qu = actor_count + 1;
    qu_actor = instance_create(es_qx, es_qy, obj_actor);
    scr_actor_setup(qu, qu_actor, "queen");
    qu_actor.sprite_index = spr_queen_hurt;
    c_sel(qu);
    c_autowalk(0);
    c_sel(kr);
    c_facing("r");
    if (hasno)
    {
        c_sel(no);
        c_facing("r");
    }
    var p = instance_create(0, 0, obj_es_portrayal);
    c_wait(60);
    c_msgside("bottom");
    c_speaker("queen");
    c_msgsetloc(0, "\\E8* Oh Damn/", "es_qd_1");
    c_msgnextloc("\\E5* So/", "es_qd_2");
    c_msgnextloc("\\E5* It Seems My Town Really Can't Be: Saved Afterall/", "es_qd_3");
    c_msgnextloc("\\E1* You Know At Least I Attempted/%", "es_qd_4");
    c_talk_wait();
    c_soundplay(snd_noise);
    c_sel(qu);
    c_var_instance(qu_actor, "image_blend", c_gray);
    c_shakeobj();
    c_wait(30);
    c_sprite(spr_queen_hurt);
    c_var_instance(qu_actor, "image_blend", c_white);
    c_speaker("queen");
    c_msgsetloc(0, "\\E1* Do You Know What I Did Before I Was Queen/", "es_qd_5");
    c_msgnextloc("\\E9* No Of Course You Don't/", "es_qd_6");
    c_msgnextloc("\\E1* I Sat In A Room. I Was A Very Nice Computer/", "es_qd_7");
    c_msgnextloc("\\E5* Somebody's Homework. Somebody's Games. Somebody Turned Me Off Every Night And Said Goodnight/", "es_qd_8");
    c_msgnextloc("\\E8* Nobody Ever Said Goodnight Back To Them/%", "es_qd_9");
    c_talk_wait();
    c_var_instance(p, "phase", 1);
    c_wait(40);
    c_speaker("queen");
    c_msgsetloc(0, "\\E1* This Is What I Made Of It/", "es_qd_10");
    c_msgnextloc("\\E7* Every Light Is Someone I Promised Would Be Happy/", "es_qd_11");
    c_msgnextloc("\\E1* Very Low Resolution But Still: Happy/%", "es_qd_12");
    c_talk_wait();
    c_var_instance(p, "phase", 2);
    c_wait(60);
    c_speaker("queen");
    c_msgsetloc(0, "\\E5* And Then You Two Came In/", "es_qd_13");
    c_msgnextloc("\\E1* I Had Warnings Sent Out You Know/", "es_qd_14");
    c_msgnextloc("\\E9* \"A Human And A Girl. Do Not Engage. Do Not Make Eye Contact. Do Not Be Interesting\"/", "es_qd_15");
    c_msgnextloc("\\E5* They Engaged Anyway. They Always Do. That Is Why I Love Them/%", "es_qd_16");
    c_talk_wait();
    c_var_instance(p, "phase", 0);
    c_wait(40);
    c_sel(qu);
    c_sprite(spr_queen_hurt);
    c_speaker("queen");
    c_msgsetloc(0, "\\E1* You. Girl With The Antlers/", "es_qd_17");
    c_msgnextloc("\\E9* You Are Shaking/", "es_qd_18");
    c_msgnextloc("\\E1* I Have Seen Many Users Shaking. Usually Before A Deadline/", "es_qd_19");
    c_msgnextloc("\\E5* Is This Your Deadline Darling/%", "es_qd_20");
    c_talk_wait();
    if (hasno)
    {
        c_wait(30);
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* .../", "es_qd_21");
        c_msgnextloc("\\E1* (Kris..^1. please don't make me answer her.)/%", "es_qd_22");
        c_talk_wait();
    }
    c_speaker("queen");
    c_msgsetloc(0, "\\E8* No Answer. Very Rude. Very Teenager/", "es_qd_23");
    c_msgnextloc("\\E1* Fine I'll Answer For You/", "es_qd_24");
    c_msgnextloc("\\E5* Yes. It Is/%", "es_qd_25");
    c_talk_wait();
    c_var_instance(p, "phase", 3);
    c_wait(60);
    c_speaker("queen");
    c_msgsetloc(0, "\\E1* Here Is A Secret. Monarch To Whatever You Are/", "es_qd_26");
    c_msgnextloc("\\E5* This World Was Already Coming Apart. Before You. The Code Is Old. The Edges Are Crumbling/", "es_qd_27");
    c_msgnextloc("\\E9* Someone Is Going To Close The Window Soon/", "es_qd_28");
    c_msgnextloc("\\E1* All I Wanted Was For Everyone To Be Online When It Happened/", "es_qd_29");
    c_msgnextloc("\\E7* Together. Laughing. Maybe Playing A Very Good Minigame/%", "es_qd_30");
    c_talk_wait();
    c_var_instance(p, "phase", 0);
    c_wait(30);
    c_soundplay(snd_noise);
    c_sel(qu);
    c_var_instance(qu_actor, "image_blend", c_gray);
    c_shakeobj();
    c_wait(20);
    c_sprite(spr_queen_hurt);
    c_var_instance(qu_actor, "image_blend", c_white);
    c_speaker("queen");
    c_msgsetloc(0, "\\E1* Berdly Was A Good Lackey. I Never Told Him I Said \"Good\"/", "es_qd_31");
    c_msgnextloc("\\E9* Tell Lancer's Dad..^1. Actually Do Not Tell Him Anything He Will Make It Weird/", "es_qd_32");
    c_msgnextloc("\\E1* And Tell The Boy With The Hat. The Small Salesman/", "es_qd_33");
    c_msgnextloc("\\E5* That He Was Right. About The Strings/%", "es_qd_34");
    c_talk_wait();
    c_wait(60);
    c_speaker("queen");
    c_msgsetloc(0, "\\E1* Do Me One Favor/", "es_qd_35");
    c_msgnextloc("\\E5* When You Seal The Fountain/", "es_qd_36");
    c_msgnextloc("\\E8* Say Goodnight/%", "es_qd_37");
    c_talk_wait();
    c_wait(30);
    c_sel(qu);
    c_var_instance(qu_actor, "image_blend", c_gray);
    c_soundplay(snd_noise);
    c_wait(40);
    c_var_instance(id, "es_qdie", 1);
    c_wait(120);
    if (hasno)
    {
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* ...she said goodnight./", "es_qd_38");
        c_msgnextloc("\\E1* nobody says goodnight to the computer^1, Kris./", "es_qd_39");
        c_msgnextloc("\\E6* .../", "es_qd_40");
        c_msgnextloc("\\E1* let's just..^1. keep going./%", "es_qd_41");
        c_talk_wait();
    }
    c_actortokris();
    c_actortocaterpillar();
    c_terminatekillactors();
    con = 50;
}

// the sound right before a swoon lands: Chapter 3 stacks five knight cuts at volume 8, pitched way
// down (0.06 to 0.24)
function scr_es_swoon_cuts()
{
    scr_es_snd("es_snd_knight_cut2", 8, 0.06);
    scr_es_snd("es_snd_knight_cut2", 8, 0.1);
    scr_es_snd("es_snd_knight_cut2", 8, 0.12);
    scr_es_snd("es_snd_knight_cut2", 8, 0.18);
    scr_es_snd("es_snd_knight_cut2", 8, 0.24);
}

// Coming back to the coaster after losing to the knight. Remembered in memory and in a small file
// next to the saves (a game over reloads the save from before the coaster).
function scr_es_rc_retry()
{
    if (variable_global_exists("es_rc_try") && global.es_rc_try == 1)
        return 1;
    ini_open("es_progress.ini");
    var v = ini_read_real("coaster", "file" + string(global.filechoice), 0);
    ini_close();
    return v;
}

function scr_es_rc_mark(_v)
{
    global.es_rc_try = _v;
    ini_open("es_progress.ini");
    ini_write_real("coaster", "file" + string(global.filechoice), _v);
    ini_close();
}

// The retry: no Queen, no Berdly. The knight already stands on the track with its back turned,
// like Chapter 3's PTB02: its eye glints, it turns, droops, looks up, and reaches for Noelle's
// power. The reach freezes like a frozen enemy and shatters. Then it draws its sword.
function scr_es_rc_retry_scene()
{
    // Berdly's car fight already happened in this world
    global.flag[2452] += 1;
    kn = instance_create(1420, coaster_berdly.y - 70, obj_ch3_PTB02_roaringknight);
    kn.sprite_index = spr_roaringknight_faceaway_eye;
    kn.image_index = 0;
    kn.image_speed = 0;
    kn.ystart = kn.y;
    kn.depth = coaster_berdly.depth - 10;
    kn.visible = 0;
    es_kin = 3;
    c_var_instance(kn, "visible", 1);
    c_mus2("initloop", "knight_appears.ogg", 0);
    c_mus2("volume", 0, 0);
    c_mus2("volume", 1, 120);
    c_wait(90);
    c_msgside("bottom");
    c_speaker("noelle");
    c_msgsetloc(0, "\\E6* ...Kris./", "es_rt_1");
    c_msgnextloc("\\E6* It's..^1. waiting for us./%", "es_rt_2");
    c_talk_wait();
    c_wait(30);
    // its eye glints
    c_var_instance(kn, "eye_shine", true);
    c_var_lerp_instance(kn, "eye_shine_anim", 0, 3, 6);
    c_soundplay(snd_stardrop);
    c_wait(15);
    c_var_lerp_instance(kn, "eye_shine_anim", 3, 0, 6);
    c_wait(6);
    c_var_instance(kn, "eye_shine", false);
    c_wait(5);
    // it turns around
    c_var_instance(kn, "sprite_index", spr_roaringknight_faceaway_turning);
    c_var_instance(kn, "state", 0);
    c_var_instance(kn, "image_index", 0);
    c_var_instance(kn, "image_speed", 0);
    c_wait(10);
    c_var_instance(kn, "image_index", 1);
    c_wait(10);
    c_var_instance(kn, "image_index", 2);
    c_wait(30);
    c_var_instance(kn, "image_speed", 0.2);
    c_wait(36);
    c_var_instance(kn, "sprite_index", spr_roaringknight_droop);
    c_var_instance(kn, "image_index", 0);
    c_var_instance(kn, "image_speed", 0.1);
    c_wait(90);
    c_var_instance(kn, "sprite_index", spr_roaringknight_droop_up);
    c_var_instance(kn, "image_index", 0);
    c_var_instance(kn, "image_speed", 0.2);
    c_wait(30);
    c_var_instance(kn, "image_speed", 0);
    c_wait(30);
    // it reaches for her power
    c_var_instance(id, "es_beam", 1);
    c_wait(8);
    c_var_instance(id, "es_shock", 1);
    c_wait(90);
    c_speaker("noelle");
    c_msgsetloc(0, "\\E6* It's..^1. pulling at me.../%", "es_rt_3");
    c_talk_wait();
    c_wait(30);
    c_msgsetloc(0, "\\E7* ...no./%", "es_rt_4");
    c_talk_wait();
    // it freezes, then breaks
    c_var_instance(id, "es_beam", 2);
    c_wait(60);
    c_var_instance(id, "es_beam", 3);
    c_wait(60);
    c_var_instance(id, "es_shock", 0);
    c_speaker("noelle");
    c_msgsetloc(0, "\\E7* Don't. Touch. Me./%", "es_rt_5");
    c_talk_wait();
    c_wait(30);
    c_mus("free_all");
    c_var_instance(id, "es_sword", 1);
    c_wait(140);
    c_var_instance(id, "con", 20);
}

// ---- Cyber City after the freeze: frozen traffic, a little snow ----
function scr_es_city_frozen()
{
    return string_pos("room_dw_city", room_get_name(room)) == 1;
}

// obj_frozennpc's look: the sprite, ice-colored copies offset by 2 over it, and a pale additive glaze
function scr_es_frozen_sprite(_spr, _ix, _x, _y, _xs, _ys)
{
    var ice = merge_color(c_navy, c_white, 0.8);
    draw_sprite_ext(_spr, _ix, _x, _y, _xs, _ys, 0, c_white, 1);
    d3d_set_fog(true, ice, 0, 0);
    draw_sprite_ext(_spr, _ix, _x - 2, _y - 2, _xs, _ys, 0, c_blue, 0.8);
    draw_sprite_ext(_spr, _ix, _x + 2, _y - 2, _xs, _ys, 0, c_blue, 0.4);
    draw_sprite_ext(_spr, _ix, _x - 2, _y + 2, _xs, _ys, 0, c_blue, 0.4);
    draw_sprite_ext(_spr, _ix, _x + 2, _y + 2, _xs, _ys, 0, c_blue, 0.8);
    d3d_set_fog(false, c_white, 0, 0);
    draw_set_blend_mode(bm_add);
    draw_sprite_ext(_spr, _ix, _x, _y, _xs, _ys, 0, ice, 0.4);
    draw_set_blend_mode(bm_normal);
}

// a traffic car frozen mid-step (its own Draw's layout, legs still)
function scr_es_frozencar_draw()
{
    if (walkdir == "down")
    {
        scr_es_frozen_sprite(spr_traffic_car_legs, 0, x, y, image_xscale, image_yscale);
        scr_es_frozen_sprite(sprite_index, image_index, x, y, image_xscale, image_yscale);
    }
    if (walkdir == "right")
    {
        scr_es_frozen_sprite(spr_traffic_car_side_legs_only, 0, x, y - 32, image_xscale, image_yscale);
        scr_es_frozen_sprite(spr_traffic_car_side, image_index, x, y, image_xscale, image_yscale);
    }
    if (walkdir == "left")
    {
        scr_es_frozen_sprite(spr_traffic_car_side_legs_only, 0, sprite_width + x, y - 32, -image_xscale, image_yscale);
        scr_es_frozen_sprite(spr_traffic_car_side, image_index, sprite_width + x, y, -image_xscale, image_yscale);
    }
}

// Cyber City's music, slowed to a quarter (outside battles)
function scr_es_city_music_tick()
{
    if (!scr_es_city_frozen() || global.fighting == 1)
        exit;
    if (!variable_global_exists("currentsong") || !is_array(global.currentsong) || array_length(global.currentsong) < 2)
        exit;
    // a song a scene wants at its own speed (the car ride's wind)
    if (variable_global_exists("es_musfree") && global.es_musfree == 1)
        exit;
    // the battery acid scene's King track keeps its own (barely slowed) speed
    with (obj_ch2_scene13)
    {
        if (variable_instance_exists(id, "es_kingmus") && es_kingmus == 1)
            exit;
    }
    var s = global.currentsong[1];
    if (audio_is_playing(s))
        audio_sound_pitch(s, 1 / 4);
}

// ---- the mouse puzzle rooms: no mice, no blockers, and the switches only get "But nobody came." ----
function scr_es_mice_room()
{
    return room == room_dw_city_mice || room == room_dw_city_mice2 || room == room_dw_city_mice3;
}

// every frame in those rooms (obj_es_ctrl): clear the mice and anything that blocks the way
function scr_es_mice_tick()
{
    if (!scr_es_mice_room())
        exit;
    // the puzzle counts as done, so the story moves on as if it had been solved (what each one's solve sets)
    if (room == room_dw_city_mice)
    {
        global.plot = max(global.plot, 72);
        // the second room checks this as it's created: set it ahead so it opens already solved
        global.flag[368] = 1;
    }
    if (room == room_dw_city_mice2)
    {
        global.flag[368] = 1;
        global.plot = max(global.plot, 77);
        // the third room builds itself as it's created: mark it solved ahead, so it comes up the way
        // the weird route leaves it (tower frozen, no puzzle, the path open)
        global.flag[379] = 1;
        if (global.flag[915] >= 1 && global.flag[915] < 5)
            global.flag[915] = 5;
    }
    if (room == room_dw_city_mice3)
    {
        // built unsolved anyway (a save from past the second room): mark it solved and build it again.
        // The solved room's own creation code removes the controller, so this only happens once.
        if (instance_exists(obj_controller_city_mice3))
        {
            global.flag[379] = 1;
            global.plot = max(global.plot, 78);
            room_restart();
            exit;
        }
        global.flag[379] = 1;
        global.plot = max(global.plot, 78);
    }
    // the generators stay (the third room's tower holds one), they just never make a mouse
    with (obj_holemouse_generator)
        mousecreate = 0;
    with (obj_holemouse)
        instance_destroy();
    with (obj_forcefield)
        instance_destroy();
    with (obj_controller_city_mice3)
    {
        if (variable_instance_exists(id, "fakeWall") && i_ex(fakeWall))
            with (fakeWall)
                instance_destroy();
        if (variable_instance_exists(id, "noExit") && i_ex(noExit))
            with (noExit)
                instance_destroy();
        if (variable_instance_exists(id, "leaveBlock") && i_ex(leaveBlock))
            with (leaveBlock)
                instance_destroy();
    }
    if (room == room_dw_city_mice3)
    {
        // the path the solved puzzle reveals, and the fence open
        layer_set_visible(layer_get_id("BG_Tiles_HiddenPath"), true);
        layer_set_visible(layer_get_id("BG_Tiles_HiddenPath_Sidewalk"), true);
        with (obj_dw_city_mice3Fence)
            image_index = 1;
        // the puzzle stays where it is, frozen solid like the weird route leaves it (obj_es_frost's look);
        // the tower itself is gone in the solved room, so a stand-in takes its place
        if (!instance_exists(obj_es_frost))
        {
            global.es_m3tower = scr_dark_marker(82, 166, spr_rotationController);
            global.es_m3tower.image_speed = 0;
            with (global.es_m3tower)
                scr_depth();
            instance_create(0, 0, obj_es_frost);
        }
    }
}

// a floor switch: step on it, a short pause, then "But nobody came."
function scr_es_nobody_plate()
{
    if (!variable_instance_exists(id, "es_pressed"))
    {
        es_pressed = 0;
        es_t = 0;
    }
    if (es_pressed == 0 && global.interact == 0 && place_meeting(x, y, obj_mainchara))
    {
        es_pressed = 1;
        es_t = 0;
        global.interact = 1;
        snd_play(snd_noise);
        image_index = 1;
    }
    scr_es_nobody_tick();
    // step off and on again to try again
    if (es_pressed == 3 && !place_meeting(x, y, obj_mainchara))
    {
        es_pressed = 0;
        image_index = 0;
    }
}

function scr_es_nobody_tick()
{
    if (!variable_instance_exists(id, "es_pressed"))
    {
        es_pressed = 0;
        es_t = 0;
    }
    if (es_pressed == 1)
    {
        es_t++;
        if (es_t == 45)
        {
            es_pressed = 2;
            scr_speaker("no_name");
            msgsetloc(0, "* But nobody came./%", "es_nobody_1");
            d_make();
        }
    }
    else if (es_pressed == 2 && !d_ex())
    {
        es_pressed = 3;
        global.interact = 0;
    }
    else if (es_pressed == 3 && object_index == obj_mouseTowerTrigger)
        es_pressed = 0;
}

// the traffic jam in room_dw_city_traffic_4 (obj_ch2_room_city_traffic_jam's Draw, run in its scope):
// the same rows of cars, frozen still, plus the room's parked cars (sprite assets) frozen the same way
function scr_es_trafficjam_draw()
{
    if (!variable_instance_exists(id, "es_parked"))
    {
        // the parked cars are sprites on the room's layers: hide them and draw them frozen instead
        es_parked = [];
        var lays = layer_get_all();
        for (var l = 0; l < array_length(lays); l++)
        {
            var els = layer_get_all_elements(lays[l]);
            for (var e = 0; e < array_length(els); e++)
            {
                if (layer_get_element_type(els[e]) != layerelementtype_sprite)
                    continue;
                var sp = layer_sprite_get_sprite(els[e]);
                if (sp != spr_traffic_car_side_wheels && sp != spr_traffic_car_idling)
                    continue;
                array_push(es_parked, [sp, layer_sprite_get_x(els[e]), layer_sprite_get_y(els[e]), layer_sprite_get_xscale(els[e]), layer_sprite_get_yscale(els[e])]);
                layer_sprite_alpha(els[e], 0);
            }
        }
    }
    for (var k = 0; k < array_length(es_parked); k++)
    {
        var p = es_parked[k];
        scr_es_frozen_sprite(p[0], 0, p[1], p[2], p[3], p[4]);
    }
    // past the first ride the road is empty: no jam at all
    if (global.plot >= 80)
        exit;
    if (!vertical_dismiss)
    {
        for (var j = 0; j < 10; j++)
        {
            for (var i = 0; i < 10; i++)
                scr_es_frozen_sprite(spr_traffic_car_idling, 0, vertical_jam_x + (i * 80), (vertical_jam_y - 20) + (j * 50), 2, 2);
        }
    }
    if (!horizontal_dismiss)
    {
        var rows = (hor_jam_x > 3500) ? 2 : 3;
        var cols = (hor_jam_x > 3500) ? 5 : 8;
        var gap = (hor_jam_x > 3500) ? 60 : 50;
        for (var j = 0; j < rows; j++)
        {
            for (var i = 0; i < cols; i++)
                scr_es_frozen_sprite(spr_traffic_car_side_wheels, 0, hor_jam_x + (i * 90), (hor_jam_y - 25) + (j * gap), 2, 2);
        }
    }
}

// stand-in car sprites (the jams around room_dw_city_traffic_4 are markers made by obj_ch2_city_car_a):
// each one gets a frozen double that follows it, and the marker itself goes invisible
function scr_es_icecars_tick()
{
    if (!scr_es_city_frozen())
        exit;
    with (obj_marker)
    {
        if ((sprite_index == spr_traffic_car_idling || sprite_index == spr_traffic_car_side_wheels) && visible && !variable_instance_exists(id, "es_iced"))
        {
            es_iced = 1;
            image_speed = 0;
            var f = instance_create(x, y, obj_es_icecar);
            f.target = id;
            f.depth = depth;
            visible = 0;
        }
    }
}
