/// @description Insert description here
// You can write your code in this editor
// have an amogu ඞ

if array_contains(relics, sSavingGrace) finalstand=1
else finalstand=0

if (hp <= 8 || until_pity <= 1) && !array_contains(relics, sHorseShoe) risk = 1
else risk = 0

if (hp <= 0 && alive) {
	if !finalstand {
		instance_create_layer(0,0,"Instances_3",oGameOver_Overlay);
		alive = false
	}
	else {
		hp=8;
		
		for (var i=0; i<array_length(oPlayer.relics); i++) {
			if oPlayer.relics[i] == sSavingGrace {
				oPlayer.relics[i] = pointer_null;
				for (var j = 0; j < array_length(oPlayer.relics) - 1; j++) {
					if (oPlayer.relics[j] == pointer_null) {
						oPlayer.relics[j] = oPlayer.relics[j + 1];
						oPlayer.relics[j + 1] = pointer_null;
					}
				}
				break
			}
		}
		
		oPlayer.relics[i] = pointer_null;
		for (var i = 0; i < array_length(oPlayer.inventory) - 1; i++) {
			if (oPlayer.inventory[i] == pointer_null) {
				oPlayer.inventory[i] = oPlayer.inventory[i + 1];
				oPlayer.inventory[i + 1] = pointer_null;
			}
		}
	}
}

if !prohibited {
	if (keyboard_check_pressed(ord("1"))) if (array_length(inventory) > 0) UseItem(0);
	if (keyboard_check_pressed(ord("2"))) if (array_length(inventory) > 1) UseItem(1);
	if (keyboard_check_pressed(ord("3"))) if (array_length(inventory) > 2) UseItem(2);
	if (keyboard_check_pressed(ord("4"))) if (array_length(inventory) > 2) UseItem(3);
	if (keyboard_check_pressed(ord("5"))) if (array_length(inventory) > 2) UseItem(4);
}

if oPlayer.hp-oPlayer.prev_hp >= 5 oPlayer.comeback = 1
else comeback = 0

coinShower();