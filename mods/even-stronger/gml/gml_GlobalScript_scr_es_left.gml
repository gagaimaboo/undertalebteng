// DT Chapter 2: Even Stronger - save points count what's left, like Undertale's genocide route.
// Each area's regular enemies (their overworld encounter flags; story and boss fights aren't
// counted). An encounter is gone once its flag is set (killed, frozen or otherwise ended).

function scr_es_area_flags()
{
    var n = room_get_name(room);
    if (string_pos("room_dw_cyber", n) == 1)
        return [552, 525, 526, 527, 528, 539];
    if (string_pos("room_dw_city", n) == 1)
        return [530, 531, 532, 533, 534, 535, 536, 537, 538, 553, 554, 555, 556, 559, 560, 561, 562, 563, 564, 565, 566, 567, 570, 572];
    if (string_pos("room_dw_mansion", n) == 1)
        return [540, 541, 542, 543, 544, 545, 546, 547, 548, 557, 558, 569];
    return [];
}

function scr_es_left()
{
    var fl = scr_es_area_flags();
    var left = 0;
    for (var i = 0; i < array_length(fl); i++)
    {
        if (global.flag[fl[i]] == 0)
            left++;
    }
    return left;
}

// obj_savepoint's interact, right before it shows its text: the count replaces the flavor text
function scr_es_savepoint_left()
{
    if (array_length(scr_es_area_flags()) == 0)
        exit;
    var left = scr_es_left();
    nodialogue = 0;
    scr_speaker("no_name");
    if (left > 0)
        global.msg[0] = "* " + string(left) + " left./%";
    else
        global.msg[0] = "* Determination./%";
}

// the LV the save menu shows (vanilla shows the chapter number): 3 once Berdly is dead
function scr_es_savelv()
{
    if (scr_es_on() && global.flag[2456] == 1)
        return 3;
    return global.chapter;
}
