// Susie can't stand anymore. Ralsei takes over. (Holds the enemy talk phase until it's done.)
t = 0;
i = 0;
waiting = 0;
lines = [
    [0, "Heh... heh..."],
    [0, "Damn it...&my arms...&won't..."],
    [1, "Susie!"],
    [1, "...You've done&enough.&Let me."],
    [0, "Ralsei...&you can't...&fight like..."],
    [1, "I know."],
    [1, global.sr_hard ? "Whoever you&are...&you're not&taking them." : "But somebody&has to."],
    [1, "Kris. Noelle.&...I'm sorry."]
];
with (obj_sr_susie_enemy)
{
    pose = 3;
    posetimer = 0;
}
global.monster[0] = 0;
snd_play(snd_bump);
