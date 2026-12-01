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

if (sprite_index == sDealerRoll) inAnim = true
else inAnim = false

if !inAnim sprite_index = idle