// Even Stronger - the Cyber Field with Kris + Noelle.
//   flags: 2460-2464 = puzzle frozen by Noelle (keyboard 1, keyboard 2, keyboard 3, musical door, viro ring)

function scr_es_incyber()
{
    return string_pos("room_dw_cyber", room_get_name(room)) == 1;
}

// the field gets quieter the more you kill, and silent once it's empty (or Sweet Cap'n Cakes is done)
function scr_es_cyber_music_gone()
{
    return global.plot >= 60 || global.flag[2452] >= 12;
}

function scr_es_cyber_music_tick()
{
    if (!variable_global_exists("es_cybersong") || global.fighting == 1)
        exit;
    if (!audio_is_playing(global.es_cybersong))
        exit;
    if (!scr_es_incyber() || scr_es_cyber_music_gone())
    {
        if (scr_es_cyber_music_gone() && global.es_cybersong == global.currentsong[1] && global.plot < 60)
            audio_stop_sound(global.es_cybersong);
        else if (global.plot >= 60 && global.es_cybersong == global.currentsong[1])
            audio_stop_sound(global.es_cybersong);
        exit;
    }
    var k = global.flag[2452];
    audio_sound_pitch(global.es_cybersong, max(0.55, 0.82 - (k * 0.025)));
    audio_sound_gain(global.es_cybersong, clamp(1 - (k / 12), 0.15, 1) * global.flag[16], 0);
}

// puzzle table: room -> [the game's own "solved" flag, Noelle's flag]
function scr_es_puzzle_flags()
{
    switch (room)
    {
        case room_dw_cyber_keyboard_puzzle_1: return [390, 2460];
        case room_dw_cyber_keyboard_puzzle_2: return [333, 2461];
        case room_dw_cyber_keyboard_puzzle_3: return [420, 2462];
        // (not the musical door: that's a shortcut gate opened by a switch past Sweet Cap'n Cakes)
        case room_dw_cyber_viro_ring: return [352, 2464];
    }
    return -1;
}

// runs a couple of frames after every room starts
function scr_es_roomstart()
{
    var n = room_get_name(room);
    // the locals hid or fled: no NPCs in the Cyber Field or the city
    // Hidden, not deleted: several cutscenes keep references to NPCs they spawned (and would
    // crash reading a deleted one), so they're moved far off the map instead.
    // Left alone: Queen's room before her scene (its two locals become the first Werewires)
    // and the Cyber Field shop (its keeper is the shop).
    var keep = (room == room_dw_cyber_intro_2 && global.plot < 51) || instance_exists(obj_ch2_room_cyber_shop);
    if ((string_pos("room_dw_cyber", n) == 1 || string_pos("room_dw_city", n) == 1) && !keep)
    {
        with (obj_npc_room)
        {
            x -= 100000;
            visible = 0;
        }
        with (obj_npc_room_animated)
        {
            x -= 100000;
            visible = 0;
        }
        with (obj_npc_facing)
        {
            x -= 100000;
            visible = 0;
        }
    }
    // the carnival: nobody minds the stands (the cotton candy vendor is drawn into his tent's sprite)
    if (scr_es_city_frozen())
    {
        var lays = layer_get_all();
        for (var li = 0; li < array_length(lays); li++)
        {
            var els = layer_get_all_elements(lays[li]);
            for (var ei = 0; ei < array_length(els); ei++)
            {
                if (layer_get_element_type(els[ei]) == layerelementtype_sprite && layer_sprite_get_sprite(els[ei]) == spr_carnival_tent_addison)
                    layer_sprite_change(els[ei], spr_carnival_tent_1);
            }
        }
    }
    // Cyber City: a little snow
    if (scr_es_city_frozen() && !instance_exists(obj_es_snow))
        instance_create(0, 0, obj_es_snow);
    // a save point right before the rollercoaster (on the platform by its door), so a loss to the
    // knight doesn't mean the teacups again
    if (room == room_dw_cyber_teacup_final && global.plot < 64 && !instance_exists(obj_savepoint))
        instance_create(2540, 1700, obj_savepoint);
    // puzzles: Noelle freezes them (or already has)
    var pf = scr_es_puzzle_flags();
    if (is_array(pf))
    {
        if (global.flag[pf[0]] == 0)
        {
            if (!instance_exists(obj_es_freeze))
                instance_create(0, 0, obj_es_freeze);
        }
        else if (global.flag[pf[1]] == 1)
        {
            if (!instance_exists(obj_es_frost))
                instance_create(0, 0, obj_es_frost);
        }
    }
}

// the things a puzzle is made of (for aiming the ice and drawing the frost)
function scr_es_puzzle_parts()
{
    var parts = [];
    with (obj_ch2_keyboardpuzzle_tile)
        array_push(parts, id);
    with (obj_npc_musical_door)
        array_push(parts, id);
    with (obj_beatbullet_wall)
        array_push(parts, id);
    with (obj_ow_viroring)
        array_push(parts, id);
    with (obj_forcefield)
        array_push(parts, id);
    // mouse room 3
    with (obj_rotationtile_tower)
        array_push(parts, id);
    with (obj_holemouse_block_clockwise)
        array_push(parts, id);
    with (obj_holemouse_block_counterclockwise)
        array_push(parts, id);
    with (obj_mice3_platSwitch)
        array_push(parts, id);
    if (room == room_dw_city_mice3)
    {
        with (obj_npc_sign)
        {
            if (sprite_index == spr_npc_block_solved)
                array_push(parts, id);
        }
    }
    if (room == room_dw_city_mice3 && variable_global_exists("es_m3tower") && i_ex(global.es_m3tower))
        array_push(parts, global.es_m3tower);
    if (array_length(parts) == 0)
    {
        with (obj_ch2_keyboardpuzzle_controller)
            array_push(parts, id);
    }
    return parts;
}

// the viro rings, frozen: they stop dead. No turning toward Kris, no shots, and any spear
// already in the air is gone.
function scr_es_viroring_freeze()
{
    with (obj_ow_viroring)
    {
        con = -1;
        active = 0;
        timer = 0;
        flashamt = 0;
        image_speed = 0;
    }
    with (obj_virospear)
        instance_destroy();
}
