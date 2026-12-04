// RISK > COMEBACK

if oPlayer.comeback {
	if oPlayer.risk >= 67 {
		idle = sDealerSmug;
		roll = sDealerRoll_Smug;
	}
	else {
		idle = sDealerHuhh;
		roll = sDealerRoll;
	}
}
else {
	if oPlayer.risk >= 67 {
		idle = sDealerSmug;
		roll = sDealerRoll_Smug;
	}
	else {
		idle = sDealer;
		roll = sDealerRoll;
	}
}

if (sprite_index == roll) inAnim = true
else inAnim = false

if !inAnim sprite_index = idle

if CONFIRM&& !global.ui_tapped {
	if !inAnim && !instance_exists(oRoll) && !instance_exists(oGameOver_Tab) {
		if oPlayer.surge oPlayer.hp--;
		sprite_index = roll;
		image_index = 0;
		inAnim = true;
		alarm[0] = 1*fps;
	
		if oPlayer.qte {
			oPlayer.qte = -1
		}
	}
}