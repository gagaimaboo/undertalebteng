// Sprites and sounds borrowed from the player's own Chapter 3 (see assets.txt). The patcher
// exports them to even_stronger/; they're loaded once, on first use.

function scr_es_spr(_name)
{
    if (!variable_global_exists("es_sprmap"))
        global.es_sprmap = ds_map_create();
    if (ds_map_exists(global.es_sprmap, _name))
        return ds_map_find_value(global.es_sprmap, _name);
    var dir = working_directory + "even_stronger/";
    var spr = spr_pixel_white;
    if (file_exists(dir + _name + ".png") && file_exists(dir + _name + ".txt"))
    {
        var f = file_text_open_read(dir + _name + ".txt");
        var info = string_split(file_text_read_string(f), " ", true);
        file_text_close(f);
        var n = real(info[0]);
        var ox = real(info[1]);
        var oy = real(info[2]);
        var s = sprite_add(dir + _name + ".png", n, false, false, ox, oy);
        if (s >= 0)
            spr = s;
    }
    ds_map_set(global.es_sprmap, _name, spr);
    return spr;
}

// plays a borrowed sound (ogg or wav); returns the playing instance, or -1
function scr_es_snd(_name, _vol = 1, _pitch = 1)
{
    if (!variable_global_exists("es_sndmap"))
        global.es_sndmap = ds_map_create();
    var snd;
    if (ds_map_exists(global.es_sndmap, _name))
    {
        snd = ds_map_find_value(global.es_sndmap, _name);
    }
    else
    {
        snd = -1;
        var dir = working_directory + "even_stronger/";
        if (file_exists(dir + _name + ".ogg"))
            snd = audio_create_stream(dir + _name + ".ogg");
        else if (file_exists(dir + _name + ".wav"))
            snd = scr_es_load_wav(dir + _name + ".wav");
        ds_map_set(global.es_sndmap, _name, snd);
    }
    if (snd == -1)
        return -1;
    var inst = audio_play_sound(snd, 60, false);
    audio_sound_gain(inst, _vol, 0);
    audio_sound_pitch(inst, _pitch);
    return inst;
}

function scr_es_load_wav(_path)
{
    var bl = buffer_load(_path);
    if (bl < 0)
        return -1;
    // buffer_load makes a grow buffer, and audio_create_buffer_sound refuses those
    // ("unsupported buffer type"): copy it into a fixed one (kept alive for the sound)
    var size = buffer_get_size(bl);
    var b = buffer_create(size, buffer_fixed, 1);
    buffer_copy(bl, 0, size, b, 0);
    buffer_delete(bl);
    var pos = 12;
    var ch = 1;
    var rate = 44100;
    var bits = 16;
    var dpos = -1;
    var dlen = 0;
    while (pos + 8 <= size)
    {
        var id0 = chr(buffer_peek(b, pos, buffer_u8)) + chr(buffer_peek(b, pos + 1, buffer_u8)) + chr(buffer_peek(b, pos + 2, buffer_u8)) + chr(buffer_peek(b, pos + 3, buffer_u8));
        var clen = buffer_peek(b, pos + 4, buffer_u32);
        if (id0 == "fmt ")
        {
            ch = buffer_peek(b, pos + 10, buffer_u16);
            rate = buffer_peek(b, pos + 12, buffer_u32);
            bits = buffer_peek(b, pos + 22, buffer_u16);
        }
        if (id0 == "data")
        {
            dpos = pos + 8;
            dlen = min(clen, size - dpos);
            break;
        }
        pos += 8 + clen + (clen mod 2);
    }
    if (dpos < 0)
        return -1;
    return audio_create_buffer_sound(b, (bits == 8) ? buffer_u8 : buffer_s16, rate, dpos, dlen, (ch == 2) ? audio_stereo : audio_mono);
}

// ---- the boot intro: the wireframe Queen freezes, then turns to dust ----
// (runs in obj_intro_ch2; its Step counts timer, its Draw draws the Queen at view_wport/4, queen_y_pos)
function scr_es_intro_freeze()
{
    if (timer == 130)
    {
        // stops mid-laugh, and the ice comes up
        queen_animate = false;
        queen_sprite_index = floor(queen_siner / 3);
        es_frz = 1;
        es_frzt = 0;
        snd_play(snd_petrify);
    }
    if (variable_instance_exists(id, "es_frz") && es_frz == 1)
        es_frzt++;
    if (timer == 185)
    {
        // and it all comes apart: the same death the mod uses for its kills
        var spr = queen_sprite;
        var d = instance_create((view_wport[0] / 4) - sprite_get_xoffset(spr), queen_y_pos - sprite_get_yoffset(spr), obj_deathanim);
        d.sprite_index = spr;
        d.image_index = queen_sprite_index;
        d.image_xscale = 1;
        d.image_yscale = 1;
        // its first frame is a plain draw_self, which would sit off by the sprite's origin: hide it
        d.image_alpha = 0;
        d.es_icy = 1;
        d.depth = depth - 1;
        es_frz = 2;
        queen_alpha = 0;
    }
    if (timer == 260)
    {
        con = 99;
        room_goto(PLACE_MENU);
    }
}

// obj_frozennpc's freeze: a pale blue silhouette rising from the bottom, offset copies and a glaze
function scr_es_intro_ice()
{
    if (!variable_instance_exists(id, "es_frz") || es_frz != 1)
        exit;
    var spr = queen_sprite, ix = queen_sprite_index;
    var w = sprite_get_width(spr), h = sprite_get_height(spr);
    var x0 = (view_wport[0] / 4) - sprite_get_xoffset(spr), y0 = queen_y_pos - sprite_get_yoffset(spr);
    var k = min(1, es_frzt / 20);
    var t = h - (k * h);
    var ice = merge_color(c_navy, c_white, 0.8);
    d3d_set_fog(true, ice, 0, 0);
    draw_sprite_part_ext(spr, ix, 0, t, w, h - t, x0 - 1, (y0 - 1) + t, 1, 1, c_blue, queen_alpha * 0.8);
    draw_sprite_part_ext(spr, ix, 0, t, w, h - t, x0 + 1, (y0 - 1) + t, 1, 1, c_blue, queen_alpha * 0.4);
    draw_sprite_part_ext(spr, ix, 0, t, w, h - t, x0 - 1, y0 + 1 + t, 1, 1, c_blue, queen_alpha * 0.4);
    draw_sprite_part_ext(spr, ix, 0, t, w, h - t, x0 + 1, y0 + 1 + t, 1, 1, c_blue, queen_alpha * 0.8);
    d3d_set_fog(false, c_white, 0, 0);
    draw_set_blend_mode(bm_add);
    draw_sprite_part_ext(spr, ix, 0, t, w, h - t, x0, y0 + t, 1, 1, ice, queen_alpha * 0.4);
    draw_set_blend_mode(bm_normal);
}
