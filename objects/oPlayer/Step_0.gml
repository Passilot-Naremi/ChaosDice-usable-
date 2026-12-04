/// @description Insert description here
// You can write your code in this editor
// have an amogu ඞ

if qte > 0 qte--
else if qte == 0 hp=0

if array_contains(relics, sSavingGrace) finalstand=1
else finalstand=0

if (hp <= 3 || until_pity <= 1) && !array_contains(relics, sHorseShoe) risk = 1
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
	}
}

if oPlayer.hp-oPlayer.prev_hp >= 5 oPlayer.comeback = 1
else comeback = 0

coinShower();
risk = determineRisk();