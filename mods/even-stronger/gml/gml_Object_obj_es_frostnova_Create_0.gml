// FrostNova (Even Stronger version): a giant snowflake forms in mid air, splits,
// gets thrown to the ground and rains down on every enemy. Kills freeze, like IceShock.
t = 0;
caster = 0;
damage = 100;
depth = -100;
cx = camerax() + 320;
cy = cameray() + 110;
bigscale = 0;
spin = 0;
pieces = [];
rain = [];
hitdone = 0;
flash = 0;

// the rings change what her magic looks like
tint = scr_es_ringtint();
