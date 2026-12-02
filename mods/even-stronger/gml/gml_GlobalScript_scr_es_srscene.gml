// DT Chapter 2: Even Stronger - the carnival (obj_ch2_city07): Susie and Ralsei, and their fight.
//
//   con -1  Kris walks in. Queen isn't here. The prize is on the stand: Kris takes it and opens it early, it's
//           trash, Noelle freezes it and Kris tosses it aside. Susie and Ralsei catch up, put the screens down to
//           Queen being scared of the Fountain, and join the party (the jingle starts normal and slows right down).
//   con 3   free walking, the four of them. A little way on, at wherever Kris is standing:
//   con 5   Kris shakes. Black. Then red, everyone a black silhouette, and the one choice: Proceed. Five fast
//           slashes on Ralsei. Back to normal, GALLERY. Susie's axe catches Kris (it stays for the fight), Kris
//           misses her, she goes for a Rude Buster: black, Noelle's ice, Susie's grunt, a slash. Both on the floor.
//           They talk, get up, and the fight starts.
//   con 11  the fight (encounter 250, scr_sr*). A game over brings you back here, straight into it (flag 2467).
//   con 12  after: Ralsei's gone, Susie's down. Noelle and Kris move on.

function scr_es_srfight()
{
    return variable_global_exists("es_srfight") && global.es_srfight == 1;
}

// the ToxicRing and BloodRing hit far softer against these two: most of the ring's ATK and MAG is gone
function scr_es_sr_ringnerf()
{
    var w = global.charweapon[4];
    if (w != 61 && w != 62)
        exit;
    var at = (w == 61) ? 13 : 18;
    var mg = (w == 61) ? 13 : 19;
    for (var i = 0; i < 3; i++)
    {
        if (global.char[i] == 4)
        {
            global.battleat[i] = max(1, global.battleat[i] - at);
            global.battlemag[i] = max(1, global.battlemag[i] - mg);
        }
    }
}

// the fight, from the overworld: markers where Susie and Ralsei stand
function scr_es_sr_battle(_sm, _rm)
{
    global.flag[2467] = 1;
    global.sr_hard = (global.flag[2466] == 1);
    global.sr_start = 1;
    global.es_srfight = 1;
    global.es_srnerf = 1;
    // the track: "vs. susie (arrangement)" by rundown (music/es_srfight.ogg); without it, the weird route's Berdly theme
    global.flag[9] = 2;
    snd_free_all();
    var trk = "berdly_battle_heartbeat_true.ogg";
    if (file_exists(working_directory + "even_stronger/es_srfight.ogg"))
        trk = "es_srfight.ogg";
    global.currentsong[0] = snd_init(trk);
    global.currentsong[1] = mus_loop(global.currentsong[0]);
    audio_sound_pitch(global.currentsong[1], 1);
    global.flag[54] = 0;
    // a game over comes back to right here
    scr_tempsave();
    scr_battle(250, 1, _sm, _rm, 0);
}

// a pose on an actor, in place: the body and the feet stay where they were. Battle sprites are wider and taller
// than overworld ones and face right, so a flipped one is mirrored around the body.
function scr_es_sr_bodyoff(_spr)
{
    var w = sprite_get_width(_spr);
    return (w > 50) ? (w * 2 * 0.4) : w;
}

function scr_es_sr_pose(_a, _spr, _img, _flip)
{
    with (_a)
    {
        var cx = (image_xscale < 0) ? (x - scr_es_sr_bodyoff(sprite_index)) : (x + scr_es_sr_bodyoff(sprite_index));
        var foot = y + (sprite_get_height(sprite_index) * 2);
        sprite_index = _spr;
        image_index = _img;
        image_speed = 0;
        image_xscale = _flip ? -2 : 2;
        x = _flip ? (cx + scr_es_sr_bodyoff(_spr)) : (cx - scr_es_sr_bodyoff(_spr));
        y = foot - (sprite_get_height(_spr) * 2);
    }
}

function scr_es_city07_step()
{
    // walking in (or back in after a game over): the city's slowed music, until the scene starts
    if (con == -1 && !global.fighting && variable_global_exists("es_musfree") && global.es_musfree == 1)
        global.es_musfree = 0;
    // ---- Kris walks in
    if (con == -1 && obj_mainchara.x > (x - 60))
    {
        if (global.flag[2467] == 1 && global.flag[2468] == 0)
        {
            scr_es_sr_retryscene();
            exit;
        }
        con = 1;
        global.interact = 1;
        global.facing = 1;
        // from here to the end of the fight the music plays at its own speed (not the city's quarter speed)
        global.es_musfree = 1;
        es_jt = 0;
        es_ev = 0;
        cutscene_master = scr_cutscene_make();
        scr_maincharacters_actors();
        var hasno = variable_instance_exists(id, "no");
        // the prize, on the stand where Queen would have asked for it
        gi = actor_count + 1;
        gi_actor = instance_create(1402, 150, obj_actor);
        scr_actor_setup(gi, gi_actor, "gift");
        gi_actor.sprite_index = spr_cutscene_15_gift;
        es_su = actor_count + 2;
        es_su_actor = instance_create(980, 205, obj_actor);
        scr_actor_setup(es_su, es_su_actor, "susie");
        es_su_actor.sprite_index = spr_susie_walk_right_dw;
        es_ra = actor_count + 3;
        es_ra_actor = instance_create(920, 225, obj_actor);
        scr_actor_setup(es_ra, es_ra_actor, "ralsei");
        es_ra_actor.sprite_index = spr_ralsei_walk_right;
        c_sel(gi);
        c_autodepth(0);
        c_mus2("volume", 0, 30);
        c_wait(30);
        c_mus("free_all");
        c_pannable(1);
        c_pan(1070, 0, 40);
        c_sel(kr);
        c_walkdirect_wait(1388, 196, 40);
        c_facing("u");
        if (hasno)
        {
            c_sel(no);
            c_walkdirect(1330, 204, 30);
            c_delayfacing(31, "u");
        }
        c_wait(30);
        c_speaker("no_name");
        c_msgsetloc(0, "* (Nobody is minding the prize stand.)/", "es_sr_a1");
        c_msgnextloc("* (You took the prize.)/%", "es_sr_a2");
        c_talk_wait();
        c_soundplay(snd_item);
        c_var_lerp_instance(gi_actor, "y", 150, 176, 6);
        c_wait(20);
        c_speaker("no_name");
        c_msgsetloc(0, "* (You opened it early.)/", "es_sr_a3");
        c_msgnextloc("* (Inside is a paper crown with \"No. 1 FAN\" written on it. Someone chewed on the corner.)/", "es_sr_a4");
        c_msgnextloc("* (It's absolute trash.)/%", "es_sr_a5");
        c_talk_wait();
        c_sel(kr);
        c_facing("l");
        if (hasno)
        {
            c_sel(no);
            c_facing("r");
        }
        c_wait(15);
        if (hasno)
        {
            c_speaker("noelle");
            c_msgsetloc(0, "\\E1* ...That's it?/", "es_sr_a6");
            c_msgnextloc("\\E1* Hold it out^1, Kris./%", "es_sr_a7");
            c_talk_wait();
        }
        // Noelle freezes it
        c_soundplay(snd_icespell);
        c_var_instance(gi_actor, "image_blend", make_color_rgb(140, 200, 255));
        c_sel(gi);
        c_shakeobj();
        c_wait(30);
        // and Kris tosses it aside
        c_soundplay(snd_wing);
        c_var_lerp_instance(gi_actor, "x", 1402, 1520, 14);
        c_var_lerp_instance(gi_actor, "y", 176, 268, 14);
        c_wait(14);
        c_soundplay(snd_impact);
        c_soundplay_x(snd_glass_crunch, 0.5, 1.2);
        c_sel(gi);
        c_shakeobj();
        c_wait(25);
        if (hasno)
        {
            c_speaker("noelle");
            c_msgsetloc(0, "\\E1* Trash./", "es_sr_a8");
            c_msgnextloc("\\E1* Anything else you want gone^1, Kris?/", "es_sr_a9");
            c_msgnextloc("\\E1* Just say the word./%", "es_sr_a10");
            c_talk_wait();
        }
        c_wait(30);
        // Susie and Ralsei catch up
        c_speaker("ralsei");
        c_msgsetloc(0, "\\EP* Kris!!!!^1! There you are!!!/%", "es_sr_b1");
        c_talk_wait();
        c_sel(es_su);
        c_walkdirect(1220, 205, 40);
        c_sel(es_ra);
        c_walkdirect_wait(1160, 225, 40);
        c_sel(kr);
        c_facing("l");
        if (hasno)
        {
            c_sel(no);
            c_facing("l");
        }
        c_speaker("susie");
        c_msgsetloc(0, "\\E7* Kris!^1! We've been looking all over for--/%", "es_sr_b2");
        c_talk_wait();
        c_sel(es_su);
        c_emote("!", 30, 15);
        c_sel(es_ra);
        c_emote("!", 30, 15);
        c_wait(40);
        c_speaker("susie");
        c_msgsetloc(0, "\\E6* ...Noelle!?/%", "es_sr_b3");
        c_talk_wait();
        c_speaker("ralsei");
        c_msgsetloc(0, "\\EL* Kris..^1. the screens all over the city.../", "es_sr_b4");
        c_msgnextloc("\\EL* They kept showing your faces./", "es_sr_b5");
        c_msgnextloc("\\EL* Saying everyone who got close to you two was.../", "es_sr_b6");
        c_msgnextloc("\\EL* ...That was you?/%", "es_sr_b7");
        c_talk_wait();
        c_wait(40);
        c_speaker("susie");
        c_msgsetloc(0, "\\E1* ...Pfft. Whatever./", "es_sr_b8");
        c_msgnextloc("\\EK* It's Queen^1. She's just messing with us./", "es_sr_b9");
        c_msgnextloc("\\E2* She's scared we're gonna seal her stupid Fountain./", "es_sr_b10");
        c_msgnextloc("\\E1* Look at 'em^1. Kris and Noelle^1. Real scary./%", "es_sr_b11");
        c_talk_wait();
        c_speaker("ralsei");
        c_msgsetloc(0, "\\EL* Y-yeah..^1. you're right^1, Susie./", "es_sr_b12");
        c_msgnextloc("\\EP* Then let's all go together!/", "es_sr_b13");
        c_msgnextloc("\\EP* The four of us!/%", "es_sr_b14");
        c_talk_wait();
        c_sel(es_su);
        c_walkdirect(1290, 210, 20);
        c_sel(es_ra);
        c_walkdirect_wait(1240, 226, 20);
        // the jingle: normal at first, then it slows right down
        c_var_instance(id, "es_jt", 1);
        c_mus2("initplay", "charjoined.ogg", 0);
        c_speaker("no_name");
        c_msgsetloc(0, "* (Susie and Ralsei joined the party..^1.?)/%", "es_sr_b15");
        c_talk_wait();
        c_var_instance(id, "con", 2);
    }
    // ---- the jingle slows down
    if (variable_instance_exists(id, "es_jt") && es_jt > 0)
    {
        es_jt++;
        if (variable_global_exists("currentsong") && is_array(global.currentsong) && array_length(global.currentsong) > 1)
            audio_sound_pitch(global.currentsong[1], (es_jt < 20) ? 1 : max(0.25, 1 - ((es_jt - 20) / 70)));
        if (es_jt > 400)
            es_jt = 0;
    }
    // ---- the four of them walk on
    if (con == 2 && !instance_exists(obj_cutscene_master))
    {
        con = 3;
        obj_mainchara.x = kr_actor.x;
        obj_mainchara.y = kr_actor.y;
        obj_mainchara.visible = 1;
        obj_mainchara.cutscene = 0;
        if (variable_instance_exists(id, "no") && i_ex(global.cinstance[0]))
        {
            global.cinstance[0].x = no_actor.x;
            global.cinstance[0].y = no_actor.y;
        }
        scr_makecaterpillar(es_su_actor.x, es_su_actor.y, 2, 1);
        scr_makecaterpillar(es_ra_actor.x, es_ra_actor.y, 3, 2);
        es_giftx = gi_actor.x;
        es_gifty = gi_actor.y;
        with (obj_actor)
            instance_destroy();
        // the frozen prize stays where it landed
        es_gift = scr_dark_marker(es_giftx, es_gifty, spr_cutscene_15_gift);
        es_gift.image_blend = make_color_rgb(140, 200, 255);
        es_gift.depth = 100000 - (es_gifty * 10);
        with (obj_caterpillarchara)
        {
            visible = 1;
            scr_caterpillar_interpolate();
        }
        es_jx = obj_mainchara.x;
        es_jy = obj_mainchara.y;
        global.interact = 0;
        global.facing = 0;
    }
    // ---- a little way on, wherever Kris is
    if (con == 3 && global.interact == 0 && point_distance(obj_mainchara.x, obj_mainchara.y, es_jx, es_jy) > 150)
    {
        con = 5;
        scr_es_sr_snapscene();
    }
    // ---- cue points inside the scene (actors, sounds that need code)
    if (variable_instance_exists(id, "es_ev") && es_ev != 0)
    {
        var ev = es_ev;
        es_ev = 0;
        scr_es_sr_event(ev);
    }
    if (variable_instance_exists(id, "es_blk"))
    {
        if (!variable_global_exists("es_black"))
            global.es_black = 0;
        if (!instance_exists(obj_es_black))
            instance_create(0, 0, obj_es_black);
        global.es_black = (es_blk == 1) ? 1 : max(0, global.es_black - 0.05);
    }
    // ---- the fight
    if (con == 10 && !instance_exists(obj_cutscene_master))
    {
        con = 11;
        // back to their overworld sprites, feet where they were, before anyone's position is read
        scr_es_sr_pose(kr_actor, obj_mainchara.lsprite, 0, false);
        scr_es_sr_pose(su_actor, spr_susie_walk_left_dw, 0, false);
        scr_es_sr_pose(ra_actor, spr_ralsei_walk_left, 0, false);
        with (obj_actor)
            visible = 0;
        var sm = scr_dark_marker(su_actor.x, su_actor.y, spr_susie_walk_left_dw);
        var rm = scr_dark_marker(ra_actor.x, ra_actor.y, spr_ralsei_walk_left);
        es_sm = sm;
        es_rm = rm;
        es_sux = su_actor.x;
        es_suy = su_actor.y;
        obj_mainchara.cutscene = 1;
        obj_mainchara.x = kr_actor.x;
        obj_mainchara.y = kr_actor.y;
        // they're not following anyone any more
        with (obj_caterpillarchara)
        {
            if (name == "susie" || name == "ralsei")
                instance_destroy();
        }
        if (variable_instance_exists(id, "no") && i_ex(global.cinstance[0]))
        {
            global.cinstance[0].x = no_actor.x;
            global.cinstance[0].y = no_actor.y;
        }
        global.es_black = 0;
        with (obj_es_srred)
            instance_destroy();
        scr_es_sr_battle(sm, rm);
    }
    // ---- after the fight
    if (con == 11 && global.flag[2468] == 1 && !global.fighting && !instance_exists(obj_battlecontroller))
    {
        con = 12;
        scr_es_sr_after();
    }
    if (con == 13 && !instance_exists(obj_cutscene_master))
    {
        con = 0;
        global.interact = 0;
        global.facing = 0;
        global.plot = 99;
        global.es_srfight = 0;
        global.es_musfree = 0;
        obj_mainchara.visible = 1;
        obj_mainchara.cutscene = 0;
        with (obj_caterpillarchara)
            visible = 1;
        snd_free_all();
        scr_tempsave();
    }
}

// Kris shakes. Black. Red. Proceed. Then everything else.
function scr_es_sr_snapscene()
{
    global.interact = 1;
    snd_free_all();
    es_jt = 0;
    cutscene_master = scr_cutscene_make();
    scr_maincharacters_actors();
    var hasno = variable_instance_exists(id, "no");
    es_blk = 0;
    var ov = instance_create(0, 0, obj_es_srred);
    ov.kr = kr_actor;
    ov.ra = ra_actor;
    es_ov = ov;
    var kx = kr_actor.x, ky = kr_actor.y;
    var rx = ra_actor.x, ry = ra_actor.y;
    var sx = su_actor.x, sy = su_actor.y;
    c_sel(kr);
    c_autowalk(0);
    c_sel(su);
    c_autowalk(0);
    c_sel(ra);
    c_autowalk(0);
    c_wait(20);
    c_sel(su);
    c_facing("r");
    c_sel(ra);
    c_facing("r");
    c_wait(20);
    // Kris shakes
    c_sel(kr);
    c_shakeobj();
    c_wait(16);
    c_shakeobj();
    c_wait(40);
    // black
    c_var_instance(id, "es_blk", 1);
    c_wait(70);
    // red: everyone a black silhouette
    c_var_instance(ov, "red", 1);
    c_var_instance(id, "es_blk", 0);
    c_var_instance(id, "es_ev", 1);
    c_wait(30);
    c_msc(24540);
    c_talk_wait();
    c_wait(10);
    // Kris is at Ralsei's side in a blink, and cuts him five times
    c_sel(kr);
    c_setxy(rx + 70, ry);
    c_var_instance(id, "es_ev", 2);
    c_wait(4);
    c_var_instance(ov, "slash", 1);
    c_wait(46);
    c_var_instance(id, "es_ev", 3);
    c_wait(20);
    // back to normal
    c_var_instance(ov, "red", 0);
    c_var_instance(id, "es_ev", 4);
    c_mus2("initloop", "GALLERY.ogg", 0);
    c_mus2("pitch", 0.9);
    c_wait(30);
    c_sel(su);
    c_emote("!", 30);
    c_wait(30);
    c_speaker("susie");
    c_msgsetloc(0, "\\E6* RALSEI!!!/%", "es_sr_c1");
    c_talk_wait();
    // Susie's axe: she's on Kris before he turns
    c_sel(su);
    c_autowalk(1);
    c_walkdirect_wait(rx + 150, ry - 4, 10);
    c_autowalk(0);
    c_var_instance(id, "es_ev", 5);
    c_soundplay(snd_laz_c);
    c_wait(8);
    c_var_instance(id, "es_ev", 6);
    c_soundplay(snd_damage);
    c_sel(kr);
    c_shakeobj();
    c_wait(30);
    c_speaker("susie");
    c_msgsetloc(0, "\\EK* What the HELL^1, Kris!?/", "es_sr_c2");
    c_msgnextloc("\\E6* He was HAPPY to see you!!/", "es_sr_c3");
    c_msgnextloc("\\EK* He was gonna follow you ANYWHERE!!!/", "es_sr_c4");
    c_msgnextloc("\\EK* SAY SOMETHING!!!/%", "es_sr_c5");
    c_talk_wait();
    c_wait(20);
    // Kris swings back; she's already out of the way
    c_var_instance(id, "es_ev", 7);
    c_soundplay(snd_laz_c);
    c_wait(4);
    c_var_instance(id, "es_ev", 8);
    c_soundplay(snd_wing);
    c_sel(su);
    c_walkdirect(rx + 220, ry - 4, 6);
    c_wait(25);
    c_var_instance(id, "es_ev", 9);
    c_wait(10);
    c_speaker("susie");
    c_msgsetloc(0, "\\EK* ...Fine./", "es_sr_c6");
    c_msgnextloc("\\E6* FINE!!!/%", "es_sr_c7");
    c_talk_wait();
    // Rude Buster
    c_var_instance(id, "es_ev", 10);
    c_soundplay(snd_rudebuster_swing);
    c_wait(16);
    c_var_instance(id, "es_ev", 11);
    c_wait(5);
    // black: Noelle's ice, Susie's grunt, a slash
    c_var_instance(id, "es_blk", 1);
    c_var_instance(id, "es_ev", 12);
    c_mus2("volume", 0, 1);
    c_wait(30);
    c_soundplay(snd_icespell);
    c_wait(26);
    c_soundplay(snd_sussurprise);
    c_wait(18);
    c_soundplay(snd_laz_c);
    c_soundplay(snd_damage);
    c_wait(50);
    c_var_instance(id, "es_ev", 13);
    c_wait(2);
    c_var_instance(id, "es_blk", 0);
    c_mus2("volume", 1, 60);
    c_wait(40);
    // both of them on the floor
    c_speaker("ralsei");
    c_msgsetloc(0, "\\EL* S..^1. Susie...?/%", "es_sr_d1");
    c_talk_wait();
    c_speaker("susie");
    c_msgsetloc(0, "\\EK* Ngh..^1. I'm..^1. fine.../", "es_sr_d2");
    c_msgnextloc("\\E6* ...Kris. Those screens./", "es_sr_d3");
    c_msgnextloc("\\EK* Queen wasn't lying^1, was she./", "es_sr_d4");
    c_msgnextloc("\\EK* That was you. All of it./%", "es_sr_d5");
    c_talk_wait();
    c_speaker("ralsei");
    c_msgsetloc(0, "\\EL* Kris..^1. Noelle..^1. please.../", "es_sr_d6");
    c_msgnextloc("\\EL* This isn't who you are.../%", "es_sr_d7");
    c_talk_wait();
    if (hasno)
    {
        c_speaker("noelle");
        c_msgsetloc(0, "\\E1* Kris told me to./%", "es_sr_d8");
        c_talk_wait();
    }
    c_wait(30);
    c_speaker("susie");
    c_msgsetloc(0, "\\E6* ...Ralsei. Get up./%", "es_sr_d9");
    c_talk_wait();
    c_speaker("ralsei");
    c_msgsetloc(0, "\\EL* Susie^1, you're hurt.../%", "es_sr_d10");
    c_talk_wait();
    c_speaker("susie");
    c_msgsetloc(0, "\\EK* I SAID GET UP./%", "es_sr_d11");
    c_talk_wait();
    // they get up
    c_var_instance(id, "es_ev", 14);
    c_soundplay(snd_wing);
    c_wait(30);
    c_speaker("susie");
    c_msgsetloc(0, "\\EK* You two aren't getting anywhere NEAR that Fountain./", "es_sr_d12");
    c_msgnextloc("\\E6* Not like this./%", "es_sr_d13");
    c_talk_wait();
    c_speaker("ralsei");
    c_msgsetloc(0, "\\EL* ...I'm sorry^1, Kris./", "es_sr_d14");
    c_msgnextloc("\\EL* I really am./%", "es_sr_d15");
    c_talk_wait();
    c_wait(10);
    c_var_instance(id, "con", 10);
}

// the scene's cue points
function scr_es_sr_event(_ev)
{
    switch (_ev)
    {
        case 1:
            // in the red: the jingle's gone, nothing but a low hum
            snd_pitch(snd_play(snd_scytheburst), 0.35);
            break;
        case 2:
            // Kris, facing Ralsei, sword out
            scr_es_sr_pose(kr_actor, spr_krisb_attackready, 0, true);
            break;
        case 3:
            // Ralsei goes down
            scr_es_sr_pose(ra_actor, spr_ralseib_defeat, 0, false);
            break;
        case 4:
            // Kris lowers the sword; the light comes back
            scr_es_sr_pose(kr_actor, spr_krisb_attackready, 0, true);
            break;
        case 5:
            // Susie's axe
            scr_es_sr_pose(su_actor, spr_susieb_attack, 0, true);
            su_actor.image_speed = 0.5;
            break;
        case 6:
            // it catches Kris (and it stays for the fight)
            scr_es_sr_pose(kr_actor, spr_krisb_hurt, 0, true);
            var dmg = min(48, global.hp[1] - 1);
            if (dmg > 0)
                global.hp[1] -= dmg;
            break;
        case 7:
            // Kris swings back
            scr_es_sr_pose(kr_actor, spr_krisb_attack, 0, false);
            kr_actor.image_speed = 0.5;
            scr_es_sr_pose(su_actor, spr_susie_shock, 0, false);
            break;
        case 8:
            break;
        case 9:
            scr_es_sr_pose(kr_actor, spr_krisb_attackready, 0, false);
            scr_es_sr_pose(su_actor, spr_susieb_attackready, 0, true);
            break;
        case 10:
            // her Rude Buster
            scr_es_sr_pose(su_actor, spr_susie_rudebuster, 0, true);
            su_actor.image_speed = 0.5;
            break;
        case 11:
            // the buster itself (the game's own, flying at Kris)
            var b = instance_create(su_actor.x - 60, su_actor.y + 40, obj_rudebuster_bolt);
            b.target = kr_actor;
            b.depth = -1000;
            break;
        case 12:
            with (obj_rudebuster_bolt)
                instance_destroy();
            with (obj_rudebuster_anim)
                instance_destroy();
            break;
        case 13:
            // when the light comes back: Susie on the floor too, a little frost on her
            scr_es_sr_pose(su_actor, spr_susieb_defeat, 0, true);
            su_actor.image_blend = make_color_rgb(190, 220, 255);
            scr_es_sr_pose(kr_actor, spr_krisb_attackready, 0, false);
            break;
        case 14:
            // they get up
            scr_es_sr_pose(su_actor, spr_susieb_attackready_unhappy, 0, true);
            su_actor.image_blend = c_white;
            scr_es_sr_pose(ra_actor, spr_ralseib_attackready, 0, true);
            break;
    }
}

// a game over: straight back in, a line each, the fight
function scr_es_sr_retryscene()
{
    con = 6;
    global.es_musfree = 1;
    global.interact = 1;
    global.facing = 1;
    es_ev = 0;
    snd_free_all();
    cutscene_master = scr_cutscene_make();
    scr_maincharacters_actors();
    su = actor_count + 1;
    su_actor = instance_create(obj_mainchara.x - 150, obj_mainchara.y - 6, obj_actor);
    scr_actor_setup(su, su_actor, "susie");
    su_actor.sprite_index = spr_susie_walk_right_dw;
    ra = actor_count + 2;
    ra_actor = instance_create(obj_mainchara.x - 210, obj_mainchara.y + 14, obj_actor);
    scr_actor_setup(ra, ra_actor, "ralsei");
    ra_actor.sprite_index = spr_ralsei_walk_right;
    c_sel(kr);
    c_facing("l");
    c_wait(30);
    c_speaker("susie");
    c_msgsetloc(0, "\\EK* ...We're not done./%", "es_sr_r1");
    c_talk_wait();
    c_speaker("ralsei");
    c_msgsetloc(0, "\\EL* Kris..^1. please stop./%", "es_sr_r2");
    c_talk_wait();
    c_var_instance(id, "con", 10);
}

// after: Ralsei's gone. Susie's down. Noelle and Kris walk on.
function scr_es_sr_after()
{
    with (es_sm)
        instance_destroy();
    with (es_rm)
        instance_destroy();
    global.interact = 1;
    global.facing = 1;
    cutscene_master = scr_cutscene_make();
    scr_maincharacters_actors();
    var hasno = variable_instance_exists(id, "no");
    var sd = actor_count + 1;
    var sd_actor = instance_create(es_sux - 20, es_suy + 10, obj_actor);
    scr_actor_setup(sd, sd_actor, "susie");
    sd_actor.sprite_index = spr_susieb_defeat;
    sd_actor.image_xscale = -2;
    sd_actor.x += sprite_get_width(spr_susieb_defeat) * 2;
    c_sel(sd);
    c_autowalk(0);
    c_wait(60);
    if (hasno)
    {
        c_speaker("noelle");
        c_msgsetloc(0, "\\E1* ...She's still breathing./", "es_sr_e1");
        c_msgnextloc("\\E1* Want me to...?/%", "es_sr_e2");
        c_talk_wait();
        c_wait(40);
        c_speaker("noelle");
        c_msgsetloc(0, "\\E1* ...No^1. She's not going anywhere./", "es_sr_e3");
        c_msgnextloc("\\E1* Let's go^1, Kris./%", "es_sr_e4");
        c_talk_wait();
    }
    else
        c_wait(60);
    c_var_instance(id, "con", 13);
}

// the battle, closed by hand at the end (everything the battle made goes, Kris and Noelle are back in the carnival)
function scr_es_sr_teardown()
{
    snd_free_all();
    global.es_srfight = 0;
    with (obj_sr_atk)
        instance_destroy();
    with (obj_sr_b)
        instance_destroy();
    with (obj_sr_over)
        instance_destroy();
    with (obj_sr_pillar)
        instance_destroy();
    with (obj_monsterparent)
        instance_destroy();
    with (obj_bulletparent)
        instance_destroy();
    with (obj_heroparent)
        instance_destroy();
    with (obj_writer)
        instance_destroy();
    with (obj_face)
        instance_destroy();
    with (obj_growtangle)
        instance_destroy();
    with (obj_heart)
        instance_destroy();
    with (obj_tensionbar)
        instance_destroy();
    with (obj_battlealphaer)
        instance_destroy();
    with (obj_darkener)
        instance_destroy();
    with (obj_deathanim)
        instance_destroy();
    if (i_ex(obj_battleback))
    {
        with (obj_battleback)
            destroy = 1;
    }
    with (obj_battlecontroller)
        instance_destroy();
    global.fighting = 0;
    global.interact = 1;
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
