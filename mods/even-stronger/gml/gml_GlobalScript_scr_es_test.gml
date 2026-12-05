// dev-only test harness (only compiled with --test). Reads es_test.txt from the save folder and
// plays it back: key presses, waits, warps, screenshots. Lets the mod be playtested headless.
function scr_es_test_tick()
{
    if (!variable_global_exists("es_t_lines"))
    {
        global.es_t_lines = [];
        global.es_t_i = 0;
        global.es_t_wait = 0;
        global.es_t_frame = 0;
        global.es_t_release = [];
        global.es_t_log = "";
        global.es_t_mash = 0;
        global.es_t_until = "";
        global.es_t_mashleft = 0;
        // a crash writes its message to the log and quits, instead of sitting on an error box
        exception_unhandled_handler(function(_ex)
        {
            var cf = file_text_open_append("es_log.txt");
            file_text_write_string(cf, "CRASH: " + string_replace_all(string(_ex.longMessage), "\n", " | "));
            file_text_writeln(cf);
            file_text_close(cf);
            game_end();
            return 0;
        });
        if (file_exists("es_test.txt"))
        {
            var f = file_text_open_read("es_test.txt");
            while (!file_text_eof(f))
            {
                array_push(global.es_t_lines, string(file_text_read_string(f)));
                file_text_readln(f);
            }
            file_text_close(f);
        }
    }
    global.es_t_frame++;
    // frame capture (trailer footage): every game frame saved, however slow that makes the game
    if (variable_global_exists("es_cap") && global.es_cap > 0)
    {
        screen_save("cap_" + string_replace_all(string_format(global.es_cap, 6, 0), " ", "0") + ".png");
        global.es_cap++;
    }
    // live commands: lines dropped into es_live.txt run right away, while the game keeps going
    if ((global.es_t_frame mod 10) == 0 && file_exists("es_live.txt"))
    {
        var lf = file_text_open_read("es_live.txt");
        var live = [];
        while (!file_text_eof(lf))
        {
            array_push(live, string(file_text_read_string(lf)));
            file_text_readln(lf);
        }
        file_text_close(lf);
        file_delete("es_live.txt");
        // run them next, ahead of whatever the script was doing
        for (var li = array_length(live) - 1; li >= 0; li--)
            array_insert(global.es_t_lines, global.es_t_i, live[li]);
        global.es_t_wait = 0;
        global.es_t_until = "";
        global.es_t_mashleft = 0;
    }
    // heartbeat for the test runner
    if ((global.es_t_frame mod 15) == 0)
    {
        var hb = file_text_open_write("es_hb.txt");
        file_text_write_string(hb, string(global.es_t_frame));
        file_text_close(hb);
    }
    for (var r = array_length(global.es_t_release) - 1; r >= 0; r--)
    {
        var rel = global.es_t_release[r];
        rel[1] -= 1;
        global.es_t_release[r] = rel;
        if (rel[1] <= 0)
        {
            keyboard_key_release(rel[0]);
            array_delete(global.es_t_release, r, 1);
        }
    }
    if (variable_global_exists("es_t_mashleft") && global.es_t_mashleft > 0)
    {
        global.es_t_mashleft--;
        if ((global.es_t_mashleft mod 12) == 0)
        {
            keyboard_key_press(ord("Z"));
            array_push(global.es_t_release, [ord("Z"), 2]);
        }
        exit;
    }
    if (global.es_t_wait > 0)
    {
        global.es_t_wait--;
        exit;
    }
    if (variable_global_exists("es_t_until") && global.es_t_until != "")
    {
        var notyet;
        if (global.es_t_until == "!fight")
            notyet = !(instance_exists(obj_battlecontroller) && global.fighting == 1 && global.bmenuno == 0 && global.mnfight == 0);
        else if (string_char_at(global.es_t_until, 1) == "#")
            notyet = global.plot < real(string_delete(global.es_t_until, 1, 1));
        else
            notyet = room_get_name(room) != global.es_t_until;
        if (notyet)
        {
            if (global.es_t_mash && (global.es_t_frame mod 12) == 0)
            {
                keyboard_key_press(ord("Z"));
                array_push(global.es_t_release, [ord("Z"), 2]);
            }
            exit;
        }
        global.es_t_until = "";
        global.es_t_wait = 20;
        exit;
    }
    var guard = 0;
    while (global.es_t_i < array_length(global.es_t_lines) && global.es_t_wait <= 0 && guard < 50)
    {
        guard++;
        var line = string_trim(global.es_t_lines[global.es_t_i]);
        global.es_t_i++;
        if (line == "" || string_char_at(line, 1) == "#")
            continue;
        var a = string_split(line, " ", true);
        var c = a[0];
        var n1 = (array_length(a) > 1) ? a[1] : "";
        var n2 = (array_length(a) > 2) ? a[2] : "";
        switch (c)
        {
            case "w":
                global.es_t_wait = real(n1);
                break;
            case "k":
                var vk = scr_es_test_key(n1);
                keyboard_key_press(vk);
                array_push(global.es_t_release, [vk, (n2 == "") ? 2 : real(n2)]);
                global.es_t_wait = (n2 == "") ? 4 : real(n2) + 2;
                break;
            case "untilfight":
                global.es_t_mash = 1;
                global.es_t_until = "!fight";
                global.es_t_wait = 1;
                break;
            case "untilplot":
                global.es_t_mash = 1;
                global.es_t_until = "#" + n1;
                global.es_t_wait = 1;
                break;
            case "until":
            case "mash":
                global.es_t_mash = (c == "mash");
                global.es_t_until = n1;
                global.es_t_wait = 1;
                break;
            case "mashfor":
                // press z every 12 frames for n1 frames
                global.es_t_mashleft = real(n1);
                global.es_t_wait = 1;
                break;
            case "fight":
                // start encounter n1 right here (overworld)
                scr_battle(real(n1), 0, noone, noone, noone);
                global.es_t_wait = 30;
                break;
            case "room":
                room_goto(asset_get_index(n1));
                global.es_t_wait = 10;
                break;
            case "plot":
                global.plot = real(n1);
                break;
            case "flag":
                global.flag[real(n1)] = real(n2);
                break;
            case "snap":
                // the Sweet Cap'n Cakes snap, in whatever battle is running
                global.es_snapped = 1;
                instance_create(0, 0, obj_es_snap);
                break;
            case "cuts":
                // the pre-swoon sound stack, for listening tests
                scr_es_swoon_cuts();
                break;
            case "vapor":
                // vapor <sprite name>: Undertale's death on that sprite, mid-screen at 2x
                var _vp = instance_create(camerax() + 260, cameray() + 140, obj_es_vapor);
                _vp.sprite_index = asset_get_index(n1);
                _vp.depth = -5000;
                break;
            case "mus":
                // how many music streams are alive, and is the battle song playing
                var _sn = "";
                with (obj_astream)
                    _sn += songname + ";";
                scr_es_test_log("songs=" + _sn + " backing=" + string(audio_is_playing(cyber_battle_backing_solo)) + "@" + string(audio_sound_get_gain(cyber_battle_backing_solo)) + " astreams=" + string(instance_number(obj_astream)) + " batmusic=" + string(audio_is_playing(global.batmusic[1])) + " song=" + string(audio_is_playing(global.currentsong[1])) + " pitch=" + string(audio_sound_get_pitch(global.currentsong[1])));
                break;
            case "weapon":
                scr_weaponget(real(n1));
                break;
            case "equip4":
                // equip4 <weapon id>: straight onto Noelle (costs refresh like an equip)
                global.charweapon[4] = real(n1);
                scr_spellinfo_all();
                break;
            case "shopsel":
                // shopsel <row>: Spamton's BUY list with the cursor on that row
                with (obj_shop_ch2_spamton)
                {
                    menu = 1;
                    menuc[1] = real(n1);
                    onebuffer = 2;
                }
                break;
            case "cap":
                // cap 1: start saving every frame (cap_000001.png...); cap 0: stop
                global.es_cap = (real(n1) > 0) ? 1 : 0;
                scr_es_test_log((real(n1) > 0) ? "capstart" : "capstop");
                break;
            case "left":
                scr_es_test_log("left=" + string(scr_es_left()) + " of " + string(array_length(scr_es_area_flags())));
                break;
            case "lvup":
                scr_es_berdly_lv();
                break;
            case "cut1":
                scr_es_snd("es_snd_knight_cut2", 1, 1);
                break;
            case "spr":
                // spr <sprite name> <frame>: shows that frame (2x) in a grid on screen
                if (!variable_global_exists("es_sprn"))
                    global.es_sprn = 0;
                var _sm = scr_dark_marker(camerax() + 40 + ((global.es_sprn mod 6) * 100), cameray() + 120 + (floor(global.es_sprn / 6) * 130), asset_get_index(n1));
                global.es_sprn++;
                _sm.image_index = real(n2);
                _sm.depth = -5000;
                break;
            case "getflag":
                scr_es_test_log("flag[" + n1 + "]=" + string(global.flag[real(n1)]));
                break;
            case "char":
                global.char[real(n1)] = real(n2);
                break;
            case "killall":
                // freeze every enemy through the game's own defeat path
                if (instance_exists(obj_battlecontroller))
                for (var ki = 0; ki < 3; ki++)
                {
                    if (global.monster[ki] == 1 && i_ex(global.monsterinstance[ki]))
                    {
                        global.monsterhp[ki] = 0;
                        global.flag[51 + ki] = 6;
                        with (global.monsterinstance[ki])
                            scr_monsterdefeat();
                    }
                }
                break;
            case "dmgall":
                // hit every enemy through scr_damage_enemy, like an ability does
                if (instance_exists(obj_battlecontroller))
                for (var di = 0; di < 3; di++)
                {
                    if (global.monster[di] == 1 && i_ex(global.monsterinstance[di]))
                    {
                        caster = 0;
                        star = di;
                        scr_damage_enemy(di, real(n1));
                    }
                }
                break;
            case "slashall":
                // kill every enemy the way X-Slash does (a real kill, not a freeze)
                if (instance_exists(obj_battlecontroller))
                for (var si = 0; si < 3; si++)
                {
                    if (global.monster[si] == 1 && i_ex(global.monsterinstance[si]))
                    {
                        scr_es_markslashkill(si, global.monsterhp[si]);
                        global.monsterhp[si] = 0;
                        with (global.monsterinstance[si])
                            scr_monsterdefeat();
                    }
                }
                break;
            case "queenweak":
                // Queen at her last phase with no shield up (so a test can finish her)
                with (obj_queen_enemy)
                {
                    phase = 4;
                    shieldhp = 0;
                }
                with (obj_queenshield_enemy)
                    instance_destroy();
                break;
            case "berdlyfight":
                // vanilla's coaster fight, started the way scene11a does
                global.flag[9] = 1;
                instance_create(0, 0, obj_berdly_encounter_setup);
                with (obj_battleback)
                    instance_destroy();
                global.es_t_wait = 30;
                break;
            case "save":
                // save to slot n1 (copied out by the test runner for later tests)
                global.filechoice = real(n1);
                scr_save();
                scr_es_test_log("saved slot " + n1);
                break;
            case "load":
                // jump straight into a saved game (slot n1) from the title screen
                global.filechoice = real(n1);
                scr_load();
                global.es_t_wait = 40;
                break;
            case "hold":
                // stay alive and wait for live commands
                global.es_t_i--;
                global.es_t_wait = 30;
                break;
            case "blackknife":
                scr_es_get_blackknife();
                break;
            case "setg":
                variable_global_set(n1, real(n2));
                break;
            case "sweetturns":
                global.es_sweet_turns = real(n1);
                break;
            case "hp":
                global.maxhp[1] = max(global.maxhp[1], real(n1));
                global.maxhp[4] = max(global.maxhp[4], real(n1));
                global.hp[1] = real(n1);
                global.hp[4] = real(n1);
                break;
            case "monhp":
                for (var mi = 0; mi < 3; mi++)
                    if (global.monster[mi] == 1)
                        global.monsterhp[mi] = real(n1);
                break;
            case "tp":
                global.tension = real(n1);
                break;
            case "pos":
                if (instance_exists(obj_mainchara))
                {
                    obj_mainchara.x = real(n1);
                    obj_mainchara.y = real(n2);
                }
                break;
            case "shot":
                screen_save("es_" + n1 + ".png");
                scr_es_test_log("shot " + n1);
                break;
            case "log":
                scr_es_test_log(string_copy(line, 5, 999));
                break;
            case "state":
                scr_es_test_log("room=" + room_get_name(room) + " plot=" + string(global.plot) + " fighting=" + string(global.fighting) + " hp=" + string(global.hp[1]) + "," + string(global.hp[4]) + " tp=" + string(global.tension) + " char=" + string(global.char[0]) + "," + string(global.char[1]) + "," + string(global.char[2]) + " mon=" + string(global.monster[0]) + ":" + string(global.monsterhp[0]) + "/" + string(global.monstermaxhp[0]) + "," + string(global.monster[1]) + ":" + string(global.monsterhp[1]) + "/" + string(global.monstermaxhp[1]) + " kills=" + string(global.flag[2452]) + " lv=" + string(global.flag[65]) + " spd=" + string(room_speed) + " mn=" + string(global.mnfight) + " kris=" + (instance_exists(obj_mainchara) ? (string(obj_mainchara.x) + "," + string(obj_mainchara.y)) : "-") + " face=" + string(global.facing) + " int=" + string(global.interact) + " cs=" + string(instance_exists(obj_cutscene_master)));
                break;
            case "objs":
                global.es_t_objs = "|";
                with (all)
                {
                    var nm = object_get_name(object_index);
                    if (string_pos("|" + nm + "|", global.es_t_objs) == 0)
                        global.es_t_objs += nm + "|";
                }
                scr_es_test_log("objs:" + global.es_t_objs);
                break;
            case "mus":
                var ms = "streams:";
                with (obj_astream)
                    ms += " " + string(songname) + "(" + string(mystream) + ")";
                scr_es_test_log(ms + " wd=" + working_directory);
                break;
            case "quit":
                scr_es_test_log("quit");
                game_end();
                break;
            default:
                scr_es_test_log("?? " + line);
        }
    }
}

function scr_es_test_key(argument0)
{
    switch (argument0)
    {
        case "z": return ord("Z");
        case "x": return ord("X");
        case "c": return ord("C");
        case "up": return vk_up;
        case "down": return vk_down;
        case "left": return vk_left;
        case "right": return vk_right;
        case "enter": return vk_enter;
        case "shift": return vk_shift;
    }
    return ord(string_upper(argument0));
}

function scr_es_test_log(argument0)
{
    var f = file_text_open_append("es_log.txt");
    file_text_write_string(f, string(global.es_t_frame) + ": " + string(argument0));
    file_text_writeln(f);
    file_text_close(f);
}
