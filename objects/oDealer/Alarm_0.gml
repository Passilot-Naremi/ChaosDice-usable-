/// @description Insert description here
// You can write your code in this editor
// have an amogu ඞ

oPlayer.prev_hp = oPlayer.hp;

if oPlayer.risk < 67 { // low-risk: anything can happen
	result = choose(1,2,3,4,5,6,7,8); // will have up to like 50 possible results
	switch result {
		case 1: { Roll_FredBear(); oPlayer.until_pity = 5; break; }
		case 2: { Roll_Item(); oPlayer.until_pity--; break; }
		case 3: { Roll_Jackpot(); oPlayer.until_pity--; break; }
		case 4: { Roll_Modifier(oSubaru); oPlayer.until_pity = 5; break; }
		case 5: { Roll_Modifier(oGokuPng); oPlayer.until_pity--; break; }
		case 6: { Roll_RedBear(); oPlayer.until_pity = 5; break; }
		case 7: { Roll_Modifier(oHeyBaby); oPlayer.until_pity--; break; }
		case 8: { Roll_Modifier(oPoleff); oPlayer.until_pity--; break; }
	}
}
else { // high-risk: game throws riskier things at you
	result = choose(1,2,3);
	switch result {
		case 1: { Roll_FredBear(); break; }
		case 2: { Roll_RedBear(); break; }
		case 3: { Roll_Modifier(oSubaru); break; }
	}
	oPlayer.until_pity = 5;
}
with oPlayer {
	if prohibited>0 prohibited--
	prohibited = clamp(prohibited, 0, 100)
	
	if surge>0 surge--
	surge = clamp(surge, 0, 100)
	
	if mystery>0 mystery--
	mystery = clamp(mystery, 0, 100)
	
	if luck>0 luck--
	luck = clamp(luck, 0, 100)
	
	if miracle>0 && risk >= 50 miracle--
	else if miracle==0 Roll_Relic_Good()
	miracle = clamp(miracle, 0, 100)
	
}
global.scr++