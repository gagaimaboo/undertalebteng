# Even Stronger - from the rollercoaster into the city, with Kris + Noelle

@@ gml_Object_obj_ch2_scene11a_Step_0  # rollercoaster: Queen cancels the capture, no Berdly coaster fight
@prepend
if (scr_es_on())
{
    scr_es_scene11a_step();
    exit;
}
@end

@@ gml_Object_obj_ch2_scene11b_Create_0  # trash landing: keep Noelle, don't bring Susie/Ralsei back
@find
scr_losechar();
if (instance_exists(obj_caterpillarchara))
{
instance_destroy(obj_caterpillarchara);
}
scr_getchar(2);
scr_getchar(3);
scr_makecaterpillar(obj_mainchara.x - 60, obj_mainchara.y, 2, 0);
scr_makecaterpillar(obj_mainchara.x - 140, obj_mainchara.y, 3, 1);
@replace
if (!scr_es_on())
{
    scr_losechar();
    if (instance_exists(obj_caterpillarchara))
        instance_destroy(obj_caterpillarchara);
    scr_getchar(2);
    scr_getchar(3);
    scr_makecaterpillar(obj_mainchara.x - 60, obj_mainchara.y, 2, 0);
    scr_makecaterpillar(obj_mainchara.x - 140, obj_mainchara.y, 3, 1);
}
@end

@@ gml_Object_obj_ch2_scene11b_Step_0  # trash landing, Noelle's version
@prepend
if (scr_es_on())
{
    scr_es_scene11b_step();
    exit;
}
@end

@@ gml_Object_obj_ch2_scene12_Step_0  # city split: nobody leaves
@prepend
if (scr_es_on())
{
    scr_es_scene12_step();
    exit;
}
@end

@@ gml_Object_obj_ch2_city01_Create_0  # Noelle never left, so don't drop her here
@find
else if (global.plot < 70)
{
scr_losechar();
if (instance_exists(obj_caterpillarchara))
{
instance_destroy(obj_caterpillarchara);
}
@replace
else if (global.plot < 70)
{
if (!scr_es_on())
{
    scr_losechar();
    if (instance_exists(obj_caterpillarchara))
        instance_destroy(obj_caterpillarchara);
}
@end

@@ gml_Object_obj_ch2_city01_Step_0  # Queen and Berdly back away from Kris + Noelle
@prepend
if (scr_es_on() && con != 0)
{
    scr_es_city01_step();
    exit;
}
@end

@@ gml_Object_obj_ch2_city_noelle_chase_Create_0  # Noelle is already with Kris: hide vanilla's Noelle running ahead (plot still advances)
@append
if (scr_es_on() && i_ex(noellemarker))
    noellemarker.visible = 0;
@end

@@ gml_Object_obj_queen_enemy_Create_0  # early Queen fight: Berdly already ran, he isn't plugged in as her battery (vanilla's weird-route version)
@find
if (scr_sideb_get_phase() < 2 && !instance_exists(obj_berdlyplug_enemy))
@replace
if (scr_sideb_get_phase() < 2 && !instance_exists(obj_berdlyplug_enemy) && !scr_es_on())
@end

@@ gml_Object_obj_ch2_city07_Create_0  # the carnival on reload: Susie and Ralsei never rejoined
@find
scr_losechar();
if (instance_exists(obj_caterpillarchara))
{
instance_destroy(obj_caterpillarchara);
}
scr_getchar(2);
scr_getchar(3);
scr_getchar(4);
scr_makecaterpillar(obj_mainchara.x + 60, obj_mainchara.y, 2, 0);
scr_makecaterpillar(obj_mainchara.x + 100, obj_mainchara.y, 4, 1);
scr_makecaterpillar(obj_mainchara.x + 140, obj_mainchara.y, 3, 2);
@replace
if (!scr_es_on())
{
    scr_losechar();
    if (instance_exists(obj_caterpillarchara))
        instance_destroy(obj_caterpillarchara);
    scr_getchar(2);
    scr_getchar(3);
    scr_getchar(4);
    scr_makecaterpillar(obj_mainchara.x + 60, obj_mainchara.y, 2, 0);
    scr_makecaterpillar(obj_mainchara.x + 100, obj_mainchara.y, 4, 1);
    scr_makecaterpillar(obj_mainchara.x + 140, obj_mainchara.y, 3, 2);
}
@end

@@ gml_Object_obj_ch2_city07_Step_0  # Susie and Ralsei back away, then the early Queen fight and her death
@prepend
if (scr_es_on() && global.plot < 95 && con != 0)
{
    scr_es_city07_step();
    exit;
}
@end

@@ gml_Object_obj_traffic_car_Step_0  # Cyber City: every car is frozen where it stands, and you can walk past them
@prepend
if (scr_es_on() && scr_es_city_frozen())
{
    // a stopped car normally drops a solid block under itself (vanilla's paused traffic); frozen
    // ones don't, or the roads become walls
    active = 0;
    if (madeblock == 1)
    {
        with (myblock)
            instance_destroy();
        madeblock = 0;
    }
    scr_depth();
    exit;
}
@end

@@ gml_Object_obj_traffic_car_Draw_0  # (drawn like a frozen overworld enemy)
@prepend
if (scr_es_on() && scr_es_city_frozen())
{
    scr_es_frozencar_draw();
    exit;
}
@end

@@ gml_Object_obj_traffic_car_generator_Step_0  # (the roads still fill up once, then nothing new drives in)
@find
    prepopulate = 0;
}
@after
if (scr_es_on() && scr_es_city_frozen())
    exit;
@end

@@ gml_Object_obj_controller_noelleTraffic_Create_0  # the cars are frozen: Noelle has no reason to be scared crossing (vanilla's own weird-route way to turn it off)
@prepend
if (scr_es_on())
{
    safe_delete(obj_traffic_road_trigger);
    instance_destroy();
    exit;
}
@end

@@ gml_Object_obj_ch2_susie_ralsei_fun_Create_0  # the carnival's cotton candy stand: Susie and Ralsei aren't hanging around eating it
@prepend
if (scr_es_on())
{
    instance_destroy();
    exit;
}
@end

@@ gml_Object_obj_mouseSpawnSwitch_Step_0  # mouse puzzles: the switch does nothing; nobody came
@prepend
if (scr_es_on())
{
    scr_es_nobody_plate();
    exit;
}
@end

@@ gml_Object_obj_mice2Switch_Step_0  # (the second room's switch)
@prepend
if (scr_es_on())
{
    scr_es_nobody_plate();
    exit;
}
@end

@@ gml_Object_obj_mouseTowerTrigger_Other_10  # (the tower in the third room)
@prepend
if (scr_es_on())
{
    if (!variable_instance_exists(id, "es_pressed") || es_pressed == 0)
    {
        es_pressed = 1;
        es_t = 0;
        global.interact = 1;
        snd_play(snd_noise);
    }
    exit;
}
@end

@@ gml_Object_obj_mouseTowerTrigger_Step_0  # (its delay and message)
@prepend
if (scr_es_on())
{
    scr_es_nobody_tick();
    exit;
}
@end

@@ gml_Object_obj_masterPlatformController_Create_0  # mouse room 3: the platforms still get built in the solved room, to be frozen
@find
if (global.flag[379] == 0 || global.plot < 78)
@replace
if (global.flag[379] == 0 || global.plot < 78 || scr_es_on())
@end

@@ gml_Object_obj_ch2_room_city_traffic_jam_Draw_0  # the traffic jam is frozen too
@prepend
if (scr_es_on() && scr_es_city_frozen())
{
    scr_es_trafficjam_draw();
    exit;
}
@end

@@ gml_Object_obj_ch2_city_car_a_Step_0  # the Queen car ride: Kris and Noelle alone, no traffic, wind (scr_es_cardrive)
@prepend
if (scr_es_on() && global.plot < 80)
{
    scr_es_car_a_step();
    exit;
}
@end

@@ gml_Object_obj_caradventure_car_Step_0  # the ride itself: no traffic, Noelle talks instead of Queen
@prepend
if (scr_es_on() && room == room_dw_city_traffic_4)
{
    scr_es_cardrive_step();
    exit;
}
@end

@@ gml_Object_obj_ch2_city05_Step_0  # Spamton's alley, rewritten: the pitch (scr_es_spamton)
@prepend
if (scr_es_on() && con == 70)
{
    con = 39;
    alarm[0] = 30;
    scr_es_spamton_after();
}
@end

@@ gml_Object_obj_ch2_city05_Step_0  # the pitch takes over right where vanilla's would start
@find
if (con == 1 || scr_cutscene_loaded())
@before
if (scr_es_on() && con == 1)
{
    con = 2;
    scr_es_spamton_intro();
}
@end

@@ gml_Object_obj_ch2_city05_Step_0  # after the fight: he gets away (con 70), however it went
@find
con = (global.flag[309] == 1) ? 9 : 19;
@after
if (scr_es_on())
    con = 69;
@end

@@ gml_Object_obj_ch2_city05_Step_0  # straight on to the road, no walking back through traffic
@find
global.plot = 85;
@after
if (scr_es_on())
{
    global.entrance = 23;
    room_goto(room_dw_city_traffic_4);
}
@end

@@ gml_Object_obj_ch2_city_car_b_Step_0  # the second car ride, rewritten: it starts by itself, Kris and Noelle alone
@prepend
if (scr_es_on() && global.plot >= 85 && global.plot < 90)
{
    if (con == -1)
    {
        con = 0;
        // straight from the alley: Kris comes out of its door, by the crossing
        obj_mainchara.x = 3180;
        obj_mainchara.y = 330;
    }
    scr_es_car_b_riders();
}
@end

@@ gml_Object_obj_ch2_city_car_b_Step_0  # her car comes back on its own (right where vanilla's con 1 would run)
@find
if (con == 1)
{
con = 2;
alarm[0] = 30;
instance_destroy(island_collider);
@before
if (scr_es_on() && con == 1)
{
    con = 2;
    alarm[0] = 30;
    instance_destroy(island_collider);
    scr_es_car_b_intro();
}
@end

@@ gml_Object_obj_ch2_city_car_b_Step_0  # out of the car (right where vanilla's con 30 would run)
@find
if (con == 30)
@before
if (scr_es_on() && con == 30)
{
    con = 49;
    alarm[0] = 30;
    scr_es_car_b_outro();
}
@end

@@ gml_Object_obj_ch2_city_car_b_Step_0  # Noelle talks on the bridge instead of Queen
@find
if (car_convo == 0)
@before
if (scr_es_on())
    scr_es_car_b_talk();
@end

@@ gml_Object_obj_ch2_city_car_b_Step_0  # the ride is over
@find
global.plot = 90;
@after
if (scr_es_on())
{
    global.es_musfree = 0;
    if (variable_instance_exists(id, "es_noeride"))
    {
        if (i_ex(es_noeride))
            instance_destroy(es_noeride);
        if (i_ex(es_krisride))
            instance_destroy(es_krisride);
    }
}
@end

@@ gml_Object_obj_ch2_city_car_a_Create_0  # no traffic left on this road once the first ride is over
@append
if (scr_es_on() && global.plot >= 80)
{
    with (obj_marker)
    {
        if (sprite_index == spr_traffic_car_side_wheels || sprite_index == spr_traffic_car_idling)
            instance_destroy();
    }
    with (obj_solidblock)
    {
        if (x == 2020 && y == 120)
            instance_destroy();
    }
    with (obj_readable_room1)
    {
        if ((x == 2000 || x == 2300) && y >= 120 && y <= 140)
            instance_destroy();
    }
    if (global.plot >= 85)
    {
        with (obj_npc_sign)
        {
            if (sprite_index == spr_queen_car_right)
                instance_destroy();
        }
    }
}
@end

@@ gml_Object_obj_ch2_room_city_traffic_jam_Create_0  # ...and no "cars" to read on the empty road
@append
if (scr_es_on() && global.plot >= 80)
{
    with (obj_readable_room1)
    {
        if ((x == 3160 && y == 300) || (x == 4140 && y == 255))
            instance_destroy();
    }
}
@end
