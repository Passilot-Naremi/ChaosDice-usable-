/// @description Insert description here
// You can write your code in this editor
// have an amogu ඞ

#region //state variables
alive = true
hp = 8
prev_hp = hp
blocking = false
showering = false
risk = 0
until_pity = 5
comeback = 0
miracle = 2
#endregion

#region //status effects
surge = 0
bleed = 0
regen = 0
prohibited = 0
mystery = 0
luck = 0
finalstand = 0
qte = -1
#endregion

itemSeek = 0;
inventory[0] = pointer_null;
inventory[1] = pointer_null;
inventory[2] = pointer_null;
inventory[3] = pointer_null;
inventory[4] = pointer_null;

relics[0] = pointer_null;
relics[1] = pointer_null;
relics[2] = pointer_null;
relics[3] = pointer_null;

base_w = 1920; // Match your first room's camera/viewport width
base_h = 1080;  // Match your first room's camera/viewport height
display_set_gui_size(base_w, base_h);