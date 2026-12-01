// the end: Kris's last hit lands on Ralsei. (Holds the enemy talk phase, then ends the battle.)
persistent = true;
t = 0;
i = 0;
waiting = 0;
stage = 0;
dust = 0;
endt = 0;
h = global.sr_hard;
lines = [
    [1, "...Ah."],
    [0, "...Ralsei?"],
    [1, "Susie...&I'm sorry...&I couldn't..."],
    [0, "No. No no&no no no-"],
    [0, "RALSEI!!"],
    [1, h ? "Whoever you&are..." : "Kris..."],
    [1, h ? "...please.&Give Kris&back to them." : "I hope...&you find your&way back."],
    [1, "...I'd like&to have seen&that."]
];
lines2 = [
    [0, "..."],
    [0, "...Why."],
    [0, "WHY, KRIS?!"],
    [0, "He was the&only one...&who still&believed in you."],
    [0, "..."],
    [0, "...Go ahead.&I'm done&fighting."]
];
mus_volume(global.currentsong[1], 0, 40);
with (obj_sr_ralsei_enemy)
{
    pose = 3;
    posetimer = 0;
}
