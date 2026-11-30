// DT Chapter 2: Even Stronger - the Spamton alley (obj_ch2_city05) and the second car ride
// (obj_ch2_city_car_b), rewritten. Spamton smells an opportunity in Noelle's power, gets beaten,
// and still gets away. Then the game cuts straight to the road: no traffic, no Queen, just her car
// rolling up by itself, and Noelle, who isn't holding back anymore.

// ---- the alley: the pitch (replaces vanilla's con 1 sequence; ends waiting for the battle) ----
function scr_es_spamton_intro()
{
    c_soundplay(snd_locker);
    c_sel(du);
    c_sprite(spr_alley_dumpster_empty);
    c_autodepth(0);
    c_depth(sp_actor.depth + 100);
    c_shakeobj();
    c_var_instance(id, "open_dumpster", true);
    c_sel(sp);
    c_setxy(615, 165);
    c_flip("x");
    c_wait(60);
    c_walk_wait("u", 2, 30);
    c_wait(20);
    c_msgside("bottom");
    c_speaker("spamton");
    c_msgsetloc(0, "* HEY      EVERY     !^1! IT'S ME!!!/%", "es_sp_1");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton_laugh_left);
    c_imagespeed(0);
    c_speaker("spamton");
    c_msgsetloc(0, "* SPAMTON G. SPAM--/%", "es_sp_2");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton);
    c_wait(20);
    c_flip("x");
    c_wait(5);
    c_emote("!", 20, 24);
    c_wait(20);
    c_speaker("spamton");
    c_msgsetloc(0, "* WOAH WOAH WOAH!!/%", "es_sp_3");
    c_talk_wait();
    c_sel(du);
    c_depth(980000);
    c_sel(sp);
    c_autodepth(0);
    c_depth(0);
    c_sprite(spr_spamton_jump_air);
    c_jump(obj_mainchara.x + 40, 203, 20, 10);
    c_wait(10);
    c_sprite(spr_cutscene_14_spamton);
    c_mus("free_all");
    c_mus2("initloop", "spamton_meeting.ogg", 0);
    c_sel(kr);
    c_autowalk(0);
    c_imagespeed(0.25);
    c_walk("l", 10, 7.5);
    c_wait(15);
    c_imagespeed(0);
    c_wait(10);
    c_sel(sp);
    c_sprite(spr_cutscene_14_spamton_laugh_left);
    c_var("siner_add0", 0.1);
    c_var_lerp("siner_amplitude0", 0, 10, 20);
    c_speaker("spamton");
    c_msgsetloc(0, "* IF IT ISN'T THE [[Little Sponge]] AND HIS [[Frozen Treat]]!!/%", "es_sp_4");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton_hands);
    c_var("siner_add0", 0.2);
    c_speaker("spamton");
    c_msgsetloc(0, "* YOU KIDS HAVE BEEN [[Very Busy]]^1, HAVEN'T YOU??/%", "es_sp_5");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton_hands_look_down);
    c_var("siner_add0", 0.4);
    c_speaker("spamton");
    c_msgsetloc(0, "* THE WHOLE [[Neighborhood]] IS [[Out Of Stock]]!!/%", "es_sp_6");
    c_talk_wait();
    c_var_lerp("siner_amplitude0", 0, 2, 1);
    c_var("siner_add0", 2);
    c_sprite(spr_cutscene_14_spamton_hands_look_down_dark);
    c_speaker("spamton");
    c_msgsetloc(0, "* NOBODY'S BUYING^1. NOBODY'S [[Breathing]]./%", "es_sp_7");
    c_talk_wait();
    c_var("siner_add0", 0);
    c_sprite(spr_cutscene_14_spamton_laugh_glitch);
    c_imagespeed(0.25);
    c_soundplay(snd_spamton_laugh);
    c_speaker("spamton");
    c_msgsetloc(0, "* HAEAHAEAHAEAH!!^1! THAT'S [[Bad For Business]]^1, KID!!/%", "es_sp_8");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton);
    c_imagespeed(0);
    c_speaker("spamton");
    c_msgsetloc(0, "* BUT HEY!!^1! A [[Salesman]] KNOWS AN [[Opportunity]] WHEN HE SEES ONE!!/%", "es_sp_9");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton_hands);
    c_var("siner_add0", 0.2);
    c_speaker("spamton");
    c_msgsetloc(0, "* THAT GIRL'S [[Ice]]..^1. THAT'S [[Premium Content]]!!/%", "es_sp_10");
    c_talk_wait();
    c_var("siner_add0", 0);
    c_speaker("noelle");
    c_msgsetloc(0, "\\E6* ...Kris. He's looking at me./%", "es_sp_11");
    c_talk_wait();
    c_sel(sp);
    c_walkdirect(obj_mainchara.x + 80, 203, 15);
    c_sprite(spr_cutscene_14_spamton_grab_dark);
    c_shakeobj();
    c_speaker("spamton");
    c_msgsetloc(0, "* SELL HER TO ME^1, KID^1. [[Name Your Price]]./%", "es_sp_12");
    c_talk_wait();
    c_wait(30);
    c_sprite(spr_cutscene_14_spamton_dark);
    c_speaker("spamton");
    c_msgsetloc(0, "* ..^1. NO?/%", "es_sp_13");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton_laugh_glitch);
    c_imagespeed(0.25);
    c_mus("stop");
    c_mus2("initloop", "spamton_laugh_noise.ogg", 0);
    c_speaker("spamton");
    c_msgsetloc(0, "* THEN I'LL TAKE IT [[Free Of Charge]]!!!/%", "es_sp_14");
    c_talk_wait();
    c_mus("free_all");
    c_waitcustom();
}

// ---- the alley: after the fight he gets away, however it went ----
function scr_es_spamton_after()
{
    c_waitcustom_end();
    c_sel(kr);
    c_var_lerp("x", kr_actor.x, 317, 10);
    c_var_lerp("y", kr_actor.y, 183, 10);
    c_sel(sp);
    c_sprite(spr_cutscene_14_spamton_hands_look_down_dark);
    c_var("siner_add0", 0.6);
    c_wait(30);
    c_shakeobj();
    c_soundplay(snd_damage);
    c_speaker("spamton");
    c_msgsetloc(0, "* H-HEY!!^1! [[Customer Service]] SAYS NO [[Refunds]]!!/%", "es_sp_20");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton_laugh_glitch);
    c_imagespeed(0.25);
    c_var("siner_add0", 1);
    c_soundplay(snd_spamton_laugh);
    c_speaker("spamton");
    c_msgsetloc(0, "* YOU THINK A LITTLE [[Dust]] IS GONNA KEEP ME DOWN??/", "es_sp_21");
    c_msgnextloc("* I'VE BEEN [[Discontinued]] BEFORE^1, KID!!/%", "es_sp_22");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton);
    c_imagespeed(0);
    c_var("siner_add0", 0);
    c_speaker("spamton");
    c_msgsetloc(0, "* I'VE GOT [[Big Plans]]^1. [[BIG]] [[BIG]] PLANS./", "es_sp_23");
    c_msgnextloc("* AND WHEN I'M A [[BIG SHOT]].../%", "es_sp_24");
    c_talk_wait();
    c_sprite(spr_cutscene_14_spamton_dark);
    c_speaker("spamton");
    c_msgsetloc(0, "* YOU'LL BE THE ONE IN THE [[Garbage Can]]./%", "es_sp_25");
    c_talk_wait();
    // and he's gone, laughing, faster than anyone could follow
    c_sprite(spr_cutscene_14_spamton_laugh_glitch);
    c_imagespeed(0.5);
    c_soundplay(snd_spamton_laugh);
    c_flip("x");
    c_walkdirect(obj_mainchara.x + 700, 203, 18);
    c_wait(19);
    c_visible(0);
    c_wait(40);
    c_sel(no);
    c_facing("r");
    c_speaker("noelle");
    c_msgsetloc(0, "\\E9* ...He got away./", "es_sp_26");
    c_msgnextloc("\\E6* It doesn't matter^1. He'll come back./", "es_sp_27");
    c_msgnextloc("\\E3* They always come back to us^1. Don't they^1, Kris?/%", "es_sp_28");
    c_talk_wait();
    c_wait(20);
    c_fadeout(20);
    c_wait(25);
}

// ---- the road: her car comes back on its own (replaces vanilla's con 1) ----
function scr_es_car_b_intro()
{
    c_wait(30);
    c_mus("free_all");
    c_sel(no);
    c_setxy(kr_actor.x - 50, kr_actor.y);
    c_visible(1);
    c_facing("u");
    c_var_instance(queencar, "y", 190);
    c_var_lerp_instance(queencar, "x", camerax() - 200, 3130, 30);
    c_wait(25);
    c_soundplay(snd_car_screech);
    c_wait(40);
    c_speaker("noelle");
    c_msgsetloc(0, "\\E6* ...Her car./", "es_cb_1");
    c_msgnextloc("\\E9* Nobody's driving it./", "es_cb_2");
    c_msgnextloc("\\E3* It came back for us./", "es_cb_3");
    c_msgnextloc("\\E6* ...Fine^1. Get in^1, Kris./%", "es_cb_4");
    c_talk_wait();
    c_sel(no);
    c_walkdirect(3150, 210, 25);
    c_delaycmd(26, "visible", 0);
    c_sel(kr);
    c_walkdirect(3212, kr_actor.y, 20);
    c_wait(21);
    c_walkdirect(3212, 210, 25);
    c_wait(15);
    c_visible(0);
    c_soundplay(snd_car_doorslam);
    c_wait(20);
    c_pannable(1);
    c_panobj(kr_actor, 15);
    c_wait(16);
    c_var_instance(id, "realign", true);
    c_wait(5);
    c_pannable(0);
    c_wait(15);
    c_waitcustom();
}

// the two of them in the seats while it drives (car_b's Step, its scope)
function scr_es_car_b_riders()
{
    if (!i_ex(queencar))
        exit;
    if (con >= 3 && con < 30 && !variable_instance_exists(id, "es_noeride"))
    {
        es_noeride = scr_dark_marker(queencar.x + 30, queencar.y - 36, spr_noelle_walk_right_dw);
        es_noeride.image_speed = 0;
        es_krisride = scr_dark_marker(queencar.x + 88, queencar.y - 30, spr_krisr_dark);
        es_krisride.image_speed = 0;
        // the wind again
        snd_free_all();
        global.es_musfree = 1;
        global.currentsong[0] = snd_init("wind_highplace.ogg");
        global.currentsong[1] = mus_loop(global.currentsong[0]);
        mus_volume(global.currentsong[1], 0.9, 0);
    }
    if (variable_instance_exists(id, "es_noeride"))
    {
        var gone = con >= 30;
        if (i_ex(es_noeride))
        {
            es_noeride.x = queencar.x + 30;
            es_noeride.y = queencar.y - 36;
            es_noeride.depth = queencar.depth + 1;
            es_noeride.visible = !gone;
        }
        if (i_ex(es_krisride))
        {
            es_krisride.x = queencar.x + 88;
            es_krisride.y = queencar.y - 30;
            es_krisride.depth = queencar.depth + 1;
            es_krisride.visible = !gone;
        }
    }
}

// on the bridge the screen goes black, and Kris talks. To you. (car_convo 99 ends the drive)
function scr_es_car_b_talk()
{
    if (car_convo == 0)
    {
        car_convo = 50;
        es_step = 0;
        es_t = 0;
        global.es_black = 0;
        if (!instance_exists(obj_es_black))
            instance_create(0, 0, obj_es_black);
    }
    if (car_convo != 50)
        exit;
    es_t++;
    switch (es_step)
    {
        case 0:
            // the wind fades with the light
            if (es_t == 40)
                mus_volume(global.currentsong[1], 0, 90);
            if (es_t >= 40)
                global.es_black = min(1, (es_t - 40) / 90);
            if (es_t >= 200)
            {
                snd_free_all();
                global.es_musfree = 1;
                global.currentsong[0] = snd_init("flashback_excerpt.ogg");
                global.currentsong[1] = mus_loop(global.currentsong[0]);
                mus_volume(global.currentsong[1], 0, 0);
                mus_volume(global.currentsong[1], 0.8, 120);
                es_step = 1;
                es_t = 0;
            }
            break;
        case 1:
            if (es_t == 150)
            {
                global.msc = 24530;
                scr_text(global.msc);
                var d = d_make();
                d.side = 0;
                es_step = 2;
                es_t = 0;
            }
            break;
        case 2:
            if (!d_ex() && !instance_exists(obj_choicer_neo) && es_t > 10)
            {
                // talked back: the music doesn't fade, it just stops, and the dark holds a while longer
                if (global.flag[2466] == 1)
                {
                    snd_free_all();
                    es_t = -90;
                }
                else
                {
                    mus_volume(global.currentsong[1], 0, 120);
                    es_t = 0;
                }
                es_step = 3;
            }
            break;
        case 3:
            if (es_t >= 60)
                global.es_black = max(0, 1 - ((es_t - 60) / 40));
            if (es_t == 100)
            {
                snd_free_all();
                global.currentsong[0] = snd_init("wind_highplace.ogg");
                global.currentsong[1] = mus_loop(global.currentsong[0]);
                mus_volume(global.currentsong[1], 0.9, 0);
            }
            if (es_t == 130)
            {
                with (obj_es_black)
                    instance_destroy();
                scr_speaker("noelle");
                msgsetloc(0, "\\E6* ...Kris?/", "es_cb_k1");
                msgnextloc("\\E9* You went really quiet just now./", "es_cb_k2");
                msgnextloc("\\E3* ...Quieter than usual./%", "es_cb_k3");
                var d2 = d_make();
                d2.side = 1;
                d2.zurasu = 1;
                es_step = 4;
            }
            break;
        case 4:
            if (!d_ex())
                car_convo = 99;
            break;
    }
}

// out of the car at the end of the bridge (replaces vanilla's con 30)
function scr_es_car_b_outro()
{
    c_waitcustom_end();
    c_sel(kr);
    c_setxy(queencar.x + 40, 194);
    c_sel(no);
    c_setxy(queencar.x, 178);
    c_wait(10);
    c_sel(kr);
    c_autodepth(0);
    c_depth(queencar.depth - 100);
    c_visible(1);
    c_walkdirect(queencar.x + 230, 194, 15);
    c_delayfacing(16, "l");
    c_sel(no);
    c_autodepth(0);
    c_depth(queencar.depth - 100);
    c_visible(1);
    c_walkdirect(queencar.x + 175, 178, 15);
    c_delayfacing(16, "l");
    c_wait(30);
    c_soundplay(snd_badexplosion);
    c_var_instance(id, "explosion", true);
    c_var_instance(queencar, "visible", 0);
    c_sel(kr);
    c_autowalk(0);
    c_walk("r", 12, 4);
    c_sel(no);
    c_autowalk(0);
    c_walk("r", 13, 4);
    c_wait(40);
    c_sel(kr);
    c_autowalk(1);
    c_facing("l");
    c_sel(no);
    c_autowalk(1);
    c_facing("l");
    c_speaker("noelle");
    c_msgsetloc(0, "\\E9* ...It exploded./", "es_cb_20");
    c_msgnextloc("\\E6* Good./", "es_cb_21");
    c_msgnextloc("\\E3* We don't need it anymore./%", "es_cb_22");
    c_talk_wait();
    c_facing("r");
    c_speaker("noelle");
    c_msgsetloc(0, "\\E6* Let's go^1, Kris^1. She's waiting for us./%", "es_cb_23");
    c_talk_wait();
    c_pannable(1);
    c_panobj(kr_actor, 15);
    c_wait(16);
    c_pannable(0);
}
