// DT Chapter 2: Even Stronger - the Queen car ride (room_dw_city_traffic_4, obj_ch2_city_car_a below
// plot 80), rewritten. Queen and Berdly never show up: her car is just parked there, empty. Kris and
// Noelle take it. No traffic, no other cars, only wind, and Noelle talking about how easy it all is.
// At the crossing they get out and go on together on foot.

// obj_ch2_city_car_a's Step, in its scope
function scr_es_car_a_step()
{
    if (obj_mainchara.x > x && con == -1)
    {
        con = 1;
        global.interact = 1;
        scr_losechar();
        island_collider = instance_create(760, 200, obj_soliddark);
        island_collider.image_xscale = 8;
        cutscene_master = scr_cutscene_make();
        scr_maincharacters_actors();
        global.facing = 0;
        cutscene_master.save_object[0] = id;
        instance_deactivate_object(traffic_collider_left);
        // her car, parked and empty
        queencar.x = 840;
        queencar.y = 97;
        with (queencar)
            scr_depth();
    }
    if (realign)
    {
        realign = false;
        var xpos = queencar.x + 82;
        var ypos = queencar.y;
        with (obj_mainchara)
        {
            x = xpos;
            y = ypos;
        }
    }
    if (con == 1)
    {
        con = 2;
        alarm[0] = 30;
        c_pannable(1);
        c_pan(610, 0, 30);
        c_sel(kr);
        c_walkdirect(890, 170, 30);
        c_sel(no);
        c_walkdirect(805, 150, 30);
        c_mus2("volume", 0, 30);
        c_wait(31);
        c_mus("free_all");
        c_wait(20);
        c_msgside("bottom");
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* ...That's Queen's car./", "es_car_n1");
        c_msgnextloc("\\E9* She just left it here./", "es_car_n2");
        c_msgnextloc("\\E3* Keys and everything.../%", "es_car_n3");
        c_talk_wait();
        c_wait(20);
        c_sel(no);
        c_facing("r");
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* ...Get in^1, Kris./%", "es_car_n4");
        c_talk_wait();
        c_sel(kr);
        c_walkdirect(915, 110, 20);
        c_delaycmd(20, "visible", 0);
        c_sel(no);
        c_walkdirect(870, 97, 20);
        c_delaycmd(20, "visible", 0);
        c_wait(20);
        c_soundplay(snd_car_doorslam);
        c_wait(10);
        c_pan(730, 0, 20);
        c_wait(36);
        c_waitcustom();
    }
    if (con == 3 && customcon == 1)
    {
        con = 4;
        // wind instead of Queen's radio, at its own speed (the city's slowdown leaves it alone)
        snd_free_all();
        global.es_musfree = 1;
        global.currentsong[0] = snd_init("wind_highplace.ogg");
        global.currentsong[1] = mus_loop(global.currentsong[0]);
        mus_volume(global.currentsong[1], 0.9, 0);
        // the two of them in the seats: Noelle in the back, Kris at the wheel
        es_noeride = scr_dark_marker(queencar.x + 30, queencar.y - 36, spr_noelle_walk_right_dw);
        es_noeride.image_speed = 0;
        es_krisride = scr_dark_marker(queencar.x + 88, queencar.y - 30, spr_krisr_dark);
        es_krisride.image_speed = 0;
        with (queencar)
            active = true;
    }
    if (con == 4)
    {
        release_timer++;
        if (release_timer == 90)
        {
            queencar.pause_x_move = true;
            loop_road = true;
            shift_road = true;
        }
    }
    if (con == 4 && queencar.finish_convo && !d_ex())
    {
        con = 6;
        shift_road = false;
        queencar.pause_x_move = false;
    }
    if (con == 6 && queencar.x >= 1740)
    {
        queencar.pause_x_move = true;
        queencar.active = false;
        if (queencar.y > 208)
            queencar.y -= 6;
        else
            queencar.y += 6;
        if (abs(queencar.y - 208) <= 6)
            queencar.y = 208;
        queencar.x += 6;
        camerax_set(camerax() + 3);
        if (queencar.x >= 2075)
        {
            con = 30;
            queencar.active = false;
            loop_road = false;
        }
    }
    if (variable_instance_exists(id, "es_noeride") && i_ex(es_noeride) && i_ex(queencar))
    {
        es_noeride.x = queencar.x + 30;
        es_noeride.y = queencar.y - 36;
        es_noeride.depth = queencar.depth + 1;
        if (i_ex(es_krisride))
        {
            es_krisride.x = queencar.x + 88;
            es_krisride.y = queencar.y - 30;
            es_krisride.depth = queencar.depth + 1;
        }
    }
    if (con == 30)
    {
        con = 49;
        alarm[0] = 30;
        c_waitcustom_end();
        c_mus2("volume", 0, 60);
        c_wait(30);
        c_speaker("noelle");
        c_msgsetloc(0, "\\E6* ...End of the road./", "es_car_e1");
        c_msgnextloc("\\E9* Let's walk the rest^1, Kris./%", "es_car_e2");
        c_talk_wait();
        c_var_instance(es_noeride, "visible", 0);
        c_var_instance(es_krisride, "visible", 0);
        c_sel(kr);
        c_setxy(queencar.x + 90, queencar.y - 40);
        c_autowalk(1);
        c_walk("d", 5, 20);
        c_wait(15);
        c_visible(1);
        c_sel(no);
        c_setxy(queencar.x + 30, queencar.y - 40);
        c_visible(1);
        c_walk("d", 5, 20);
        c_wait(40);
        // a quick moment with Noelle before going on
        c_sel(no);
        c_facing("r");
        c_sel(kr);
        c_facing("l");
        c_wait(30);
        c_msc(24520);
        c_talk_wait();
        // the weird route's sting: from here on, Noelle isn't holding back anymore
        c_wait(40);
        c_soundplay(snd_ominous);
        c_wait(90);
        c_panobj(kr_actor, 15);
        c_wait(16);
        c_pannable(0);
    }
    if (con == 50 && !d_ex())
    {
        con = 59;
        alarm[0] = con;
        c_actortokris();
        c_actortocaterpillar();
        c_terminatekillactors();
    }
    if (con == 60 && !i_ex(obj_cutscene_master))
    {
        con = 0;
        global.plot = 80;
        global.interact = 0;
        global.facing = 0;
        global.es_musfree = 0;
        global.flag[2465] = 1;
        if (global.flag[465] == 0)
            global.flag[465] = 1;
        // Noelle comes along on foot
        if (!scr_havechar(4))
            scr_getchar(4);
        if (!instance_exists(obj_caterpillarchara))
            scr_makecaterpillar(obj_mainchara.x, obj_mainchara.y, 4, 0);
        with (obj_caterpillarchara)
            visible = 1;
        instance_activate_object(traffic_collider_left);
        carnpc.x = queencar.x;
        carnpc.y = queencar.y;
        if (i_ex(es_noeride))
            instance_destroy(es_noeride);
        if (i_ex(es_krisride))
            instance_destroy(es_krisride);
        if (i_ex(queencar))
            instance_destroy(queencar);
    }
    if (loop_road)
    {
        var tile_speed = 6;
        var tile_1_x = tilemap_get_x(tile_1_map_id);
        var tile_2_x = tilemap_get_x(tile_2_map_id);
        var tile_3_x = tilemap_get_x(tile_3_map_id);
        if (shift_road)
        {
            tilemap_x(tile_1_map_id, tile_1_x - tile_speed);
            tilemap_x(tile_2_map_id, tile_2_x - tile_speed);
            tilemap_x(tile_3_map_id, tile_3_x - tile_speed);
        }
        var camera_width = camera_get_view_width(view_camera[0]);
        if (tilemap_get_x(tile_1_map_id) <= (camerax() - camera_width))
            tilemap_x(tile_1_map_id, camerax() + (camera_width * 2));
        if (tilemap_get_x(tile_2_map_id) <= (camerax() - (camera_width * 2)))
            tilemap_x(tile_2_map_id, camerax() + camera_width);
        if (tilemap_get_x(tile_3_map_id) <= (camerax() - (camera_width * 3)))
            tilemap_x(tile_3_map_id, camerax());
    }
}

// obj_caradventure_car's Step, in its scope: the same driving, minus the traffic and Queen
function scr_es_cardrive_step()
{
    if (!active)
    {
        hspeed = 0;
        exit;
    }
    scr_depth();
    block = 0;
    hspeed = pause_x_move ? 0 : 6;
    camerax_set(camerax() + hspeed);
    if (x >= 1080)
    {
        if (y > 120 && up_h())
            y -= 5;
        if (y < 240 && down_h())
            y += 5;
    }
    if (left_h() && x > (camerax() + 20))
        x -= 3;
    if (right_h() && x < (camerax() + 100))
        x += 6;
    if (instance_exists(obj_mainchara))
    {
        obj_mainchara.x = x + 85;
        obj_mainchara.y = y;
    }
    talktimer++;
    scr_es_titan_road(talktimer);
    var line = "";
    var key = "";
    switch (talktimer)
    {
        case 60:
            line = "\\E6* ...It's so quiet out here./%";
            key = "es_drive_1";
            break;
        case 200:
            line = "\\E9* No traffic^1. No horns^1. Nobody in the way./%";
            key = "es_drive_2";
            break;
        case 340:
            line = "\\E3* Everyone just..^1. moves aside now./%";
            key = "es_drive_3";
            break;
        case 480:
            line = "\\E6* Kris^1, isn't it weird how easy this is?/%";
            key = "es_drive_4";
            break;
        case 620:
            line = "\\E9* We walk in^1, and..^1. it's just done./%";
            key = "es_drive_5";
            break;
        case 760:
            line = "\\E3* Nobody even tries to stop us anymore./%";
            key = "es_drive_6";
            break;
        case 900:
            line = "\\E8* ...It should feel harder than this^1, right?/%";
            key = "es_drive_7";
            break;
        case 1000:
            line = "\\E6* ...Heh^1. Easy./%";
            key = "es_drive_8";
            break;
    }
    if (line != "")
    {
        if (instance_exists(obj_writer))
        {
            with (obj_writer)
            {
                if (halt != 0)
                    forcebutton1 = 1;
            }
        }
        scr_speaker("noelle");
        global.fe = 1;
        msgsetloc(0, line, key);
        var d = d_make();
        d.side = 1;
        d.zurasu = 1;
    }
    // a line that's done waits a moment, then closes by itself
    if (instance_exists(obj_writer))
    {
        with (obj_writer)
        {
            if (halt != 0)
            {
                if (!variable_instance_exists(id, "es_hold"))
                    es_hold = 0;
                es_hold++;
                if (es_hold >= 75)
                    forcebutton1 = 1;
            }
        }
    }
    if (talktimer == 1080)
        finish_convo = true;
}
