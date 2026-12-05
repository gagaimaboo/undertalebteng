// Even Stronger: Sweet Cap'n Cakes. Runs as obj_ch2_cyber01's Step (its Create and alarm are the game's own).
// They heard Queen's warning, they're the last ones left in the field, and they don't run.

function scr_es_sweet_step()
{
    if (instance_exists(obj_sweet_enemy))
    {
        audio_sound_gain(cyber_battle_backing, 0, 0);
        audio_sound_gain(cyber_battle_backing_solo, 0, 0);
    }
    // Sweet slides in (as in the original)
    if (obj_mainchara.x > (x - 80) && con == -1)
    {
        with (nisesweet)
            x -= 5;
        with (djtable)
            x -= 5;
        if (nisesweet.x <= (camerax() + 520))
            con = 10;
    }
    if (con == 10)
    {
        with (nisesweet)
            x = camerax() + 520;
        floattimer += 0.35;
        desy = targy + sin(floattimer);
        with (nisesweet)
        {
            if (y != other.desy)
                y = lerp(y, other.desy, 0.25);
            sprite_index = spr_sweet_idle;
        }
        var xpos = nisesweet.x - 40;
        var ypos = nisesweet.y + 64;
        with (djtable)
        {
            x = xpos;
            y = ypos;
        }
        if (djtable.x >= 2250)
            con = 20;
    }
    if (con == 20)
    {
        con = 21;
        global.interact = 1;
        global.facing = 1;
        cutscene_master = scr_cutscene_make();
        cutscene_master.save_object[0] = id;
        scr_maincharacters_actors();
        sw = 5;
        sw_actor = instance_create(nisesweet.x, nisesweet.y, obj_actor);
        scr_actor_setup(sw, sw_actor, "sweet");
        sw_actor.sprite_index = spr_sweet_idle;
        c_sel(sw);
        c_autowalk(0);
        nisesweet.visible = 0;
        hg = 6;
        hg_actor = instance_create(2200, cameray() - 80, obj_actor);
        hg_actor.y = cameray() - 800;
        scr_actor_setup(hg, hg_actor, "hatguy");
        hg_actor.sprite_index = spr_hatguy_idle;
        c_sel(hg);
        c_autowalk(0);
        nisekk.x = 2200;
        nisekk.y = cameray() - 400;
        with (nisekk)
            depth = 95000;
    }
    if (con == 21)
    {
        con = 22;
        c_mus2("volume", 0, 30);
        c_soundplay(snd_impact);
        c_shake();
        c_sel(sw);
        c_jump(2156, 175, 40, 10);
        c_wait(8);
        c_soundplay(snd_noise);
        c_sprite(spr_cutscene_cyber01_sweet_splat);
        c_shakeobj();
        c_wait(10);
        c_var_instance(djtable, "sprite_index", spr_cutscene_cyber01_dj_table_hover);
        c_var_lerp_instance(djtable, "y", djtable.y, cameray() - 100, 30);
        c_wait(40);
        c_sprite(spr_sweet_idle);
        c_shakeobj();
        c_imagespeed(0.25);
        c_msgside("bottom");
        scr_miniface_init_sweet();
        c_speaker("no_name");
        c_msgsetloc(0, "\\m1\t\t*D-dead end...!/%", "es_sw_1");
        c_talk_wait();
        c_sel(sw);
        c_sprite(spr_sweet_idle);
        c_msgsetloc(0, "\\m1\t\t*Y-you're them!^1! The Human&\tand the Girl!/", "es_sw_2");
        c_msgnextloc("\\m1\t\t*Queen put you on every&\tscreen in the city!/%", "es_sw_3");
        c_talk_wait();
        c_var_instance(hg_actor, "y", cameray() - 80);
        c_var_instance(nisekk, "y", cameray() - 180);
        // Cap'n drops in next to Sweet, then K_K lands on the table (same moves as vanilla)
        c_sel(hg);
        c_imagespeed(0.25);
        c_soundplay(snd_lancerwhistle);
        c_walkdirect_wait(2200, 110, 15);
        c_soundplay(snd_impact);
        c_shake();
        c_wait(10);
        c_var_lerp_instance(nisekk, "y", cameray() - 180, 175, 15);
        c_wait(15);
        c_soundplay(snd_impact);
        c_shake();
        c_wait(20);
        c_msgsetloc(0, "\\m3\t\t*\"Do not engage.\"&\tHeh. Funny word^1, engage./%", "es_sw_4");
        c_talk_wait();
        c_msgsetloc(0, "\\m2\t\t*.../", "es_sw_5");
        c_msgnextloc("\\m2\t\t*Where's everyone else?/%", "es_sw_6");
        c_talk_wait();
        c_wait(30);
        c_speaker("noelle");
        c_msgside("top");
        c_msgsetloc(0, "\\E7* ..^1. gone./%", "es_sw_7");
        c_talk_wait();
        c_wait(30);
        c_msgside("bottom");
        scr_miniface_init_sweet();
        c_speaker("no_name");
        // the weird route's hidden track (vanilla plays it before Berdly's last stand)
        c_mus("free_all");
        c_mus2("initloop", "d.ogg", 0);
        c_msgsetloc(0, "\\m1\t\t*...gone?/%", "es_sw_8");
        c_talk_wait();
        c_msgsetloc(0, "\\m1\t\t*Alright^1. Fine^1. FINE!/", "es_sw_9");
        c_msgnextloc("\\m1\t\t*We're the last resistance&\tin this field^1, and we're&\tNOT running!/", "es_sw_10");
        c_msgnextloc("\\m1\t\t*K_K^1! Battle music!!/%", "es_sw_11");
        c_talk_wait();
        c_msgsetloc(0, "\\m2\t\t*...OK./%", "es_sw_12");
        c_talk_wait();
        c_mus2("volume", 0, 20);
        c_wait(20);
        c_mus("free_all");
        c_var_instance(id, "con", 23);
    }
    // the fight
    if (con == 23 && !instance_exists(obj_cutscene_master))
    {
        with (obj_actor)
            visible = 0;
        con = 29;
        alarm[0] = 30;
        global.es_sweet_turns = 0;
        global.es_snapped = 0;
        var sweet_marker = scr_dark_marker(sw_actor.x, sw_actor.y, sw_actor.sprite_index);
        var hg_marker = scr_dark_marker(hg_actor.x, hg_actor.y, hg_actor.sprite_index);
        var kk_marker = instance_create(x, y, obj_marker);
        kk_marker_fake = scr_dark_marker((room_width - 442) + 92, room_height - 176 - 109, nisekk.sprite_index);
        nisekk.visible = false;
        encounterflag = 552;
        global.flag[54] = encounterflag;
        obj_mainchara.cutscene = 1;
        obj_mainchara.x = kr_actor.x;
        obj_mainchara.y = kr_actor.y;
        if (i_ex(global.cinstance[0]))
        {
            global.cinstance[0].x = no_actor.x;
            global.cinstance[0].y = no_actor.y;
        }
        global.flag[9] = 2;
        global.batmusic[0] = -1;
        // Berdly's weird-route theme instead of the trio's own song (that one keeps running, silent,
        // because their attacks are timed to its beat)
        snd_free_all();
        global.currentsong[0] = snd_init("berdly_battle_heartbeat_true.ogg");
        global.currentsong[1] = mus_loop(global.currentsong[0]);
        scr_battle(62, 1, sweet_marker, kk_marker, hg_marker);
        with (kk_marker_fake)
        {
            scr_move_to_point_over_time(camerax() + 520, cameray() + 110, 20);
            __doom = instance_create(x, y, obj_doom);
            __doom.target = id;
            __doom.alarm[0] = 25;
        }
    }
    // after the snap (it tears the battle down itself): wait a moment, then the aftermath
    if (con == 30 && variable_global_exists("es_snapped") && global.es_snapped == 2)
    {
        con = 31;
        es_endt = 0;
    }
    if (con == 31)
    {
        es_endt++;
        if (es_endt > 20)
            con = 32;
    }
    if (con == 32)
    {
        con = 35;
        global.interact = 1;
        cutscene_master = scr_cutscene_make();
        scr_maincharacters_actors();
        c_mus("free_all");
        c_wait(30);
        // what the fight paid
        if (variable_global_exists("es_snapmsg"))
        {
            c_speaker("no_name");
            c_msgsetloc(0, global.es_snapmsg, "es_sw_win");
            c_talk_wait();
        }
        c_wait(40);
        c_sel(no);
        c_facing("r");
        c_speaker("noelle");
        c_msgsetloc(0, "\\E2* K..^1. Kris...?/%", "es_sw_20");
        c_talk_wait();
        c_wait(45);
        c_sel(no);
        c_facing("d");
        c_msgsetloc(0, "\\E7* That wasn't..^1. that wasn't you./", "es_sw_21");
        c_msgnextloc("\\E7* Was it?/%", "es_sw_22");
        c_talk_wait();
        c_wait(60);
        c_msgsetloc(0, "\\E6* ...The music stopped./", "es_sw_23");
        c_msgnextloc("\\E1* Everything here stopped./%", "es_sw_24");
        c_talk_wait();
        c_wait(30);
        c_mus2("initloop", "spamton_neo_meeting.ogg", 0);
        c_wait(60);
        c_sel(no);
        c_facing("r");
        c_msgsetloc(0, "\\E1* ...Let's go./%", "es_sw_25");
        c_talk_wait();
        c_actortokris();
        c_actortocaterpillar();
        c_terminatekillactors();
        con = 50;
    }
    if (con == 50 && !i_ex(obj_cutscene_master))
    {
        con = 0;
        global.interact = 0;
        global.encounterno = 52;
        global.facing = 0;
        global.plot = 60;
        global.flag[34] = 0;
    }
}

// Kris snaps (called when he acts in the Sweet Cap'n Cakes fight after three of their turns)
function scr_es_try_snap()
{
    if (!instance_exists(obj_sweet_enemy) || !variable_global_exists("es_sweet_turns"))
        return 0;
    if (global.es_sweet_turns < 3 || global.es_snapped == 1)
        return 0;
    global.es_snapped = 1;
    instance_create(0, 0, obj_es_snap);
    global.spelldelay = 99999;
    return 1;
}

// tears down the special battle by hand (like the original scene does), all in one step
function scr_es_sweet_teardown()
{
    instance_activate_object(obj_battlecontroller);
    instance_activate_object(obj_dbulletcontroller);
    snd_free_all();
    with (obj_dbulletcontroller)
        instance_destroy();
    with (obj_monsterparent)
        instance_destroy();
    with (obj_bulletparent)
        instance_destroy();
    with (obj_heroparent)
        instance_destroy();
    with (obj_marker)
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
    with (obj_musicalfight_speakers)
        instance_destroy();
    with (obj_musical_controller)
        instance_destroy();
    with (obj_musicalbullet_controller)
        instance_destroy();
    with (obj_musicalbattlebullet)
        instance_destroy();
    with (obj_musicalbattlenote)
        instance_destroy();
    with (obj_musical_battle_end)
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
        cutscene = 0;
    }
    with (obj_caterpillarchara)
    {
        visible = 1;
        image_alpha = 1;
    }
    with (obj_kk_npc)
        visible = false;
    // the trio's stage show in this room: dancers, boomboxes, the dimming, the note section
    // (not obj_overworldheart: that's Kris's own SOUL, obj_mainchara draws it every frame)
    with (obj_musicenemy_dancer)
        instance_destroy();
    with (obj_musicenemy_boombox)
        instance_destroy();
    with (obj_darkener)
        instance_destroy();
    with (obj_battleLayerHighlight)
        instance_destroy();
    with (obj_cyber_music_battleBullets)
        instance_destroy();
    global.es_snapped = 2;
}

// the win after the snap, as the battle would have paid it (obj_battlecontroller's victory)
function scr_es_snap_rewards()
{
    global.monstergold[3] += floor(global.tension / 10) * global.chapter;
    if (global.charweapon[1] == 8)
        global.monstergold[3] += floor(global.monstergold[3] / 20);
    global.monstergold[3] *= 1 + (scr_armorcheck_equipped_party(8) * 0.05);
    global.monstergold[3] *= 1 + (scr_armorcheck_equipped_party(21) * 0.3);
    global.monstergold[3] = floor(global.monstergold[3]);
    global.gold += global.monstergold[3];
    global.xp += global.monsterexp[3];
    global.es_snapmsg = "* You won^1!&* Got " + string(global.monsterexp[3]) + " EXP and " + string(global.monstergold[3]) + " D$./%";
    if (global.flag[63] == 1)
    {
        global.es_snapmsg = "* You won^1!&* Got " + string(global.monstergold[3]) + " D$^1.&* " + (scr_havechar(4) ? "Noelle" : "You") + " became stronger./%";
        snd_volume(snd_play_pitch(snd_dtrans_lw, 2), 0.7, 0);
        scr_levelup();
    }
}
