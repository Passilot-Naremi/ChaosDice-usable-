/// @description Insert description here
// You can write your code in this editor
// have an amogu ඞ
for (var i = 1; i <= hp; i++) {
	var blend = c_white
	if oPlayer.surge blend = c_teal
	else blend = c_white
	draw_sprite_ext(sHP_Shard, 0, i*64, 32, 1, 1, 0, blend, 1);
}
for (var i = 1; i <= prev_hp; i++) {
	var blend = c_white
	draw_sprite_ext(sHP_Shard, 0, i*32, 112, 0.5, 0.5, 0, blend, 0.5);
}

for (var i = 1; i <= array_length(relics); i++) {
	var blend = c_white
	if (typeof(relics[i-1]) != "ptr") {
		draw_sprite_ext(relics[i-1], 0, i*80, 162, 1, 1, 0, blend, 1);
	}
}
for (var i = 1; i < 2-miracle+1; i++) {
	var blend = c_purple
	draw_sprite_ext(sHP_Shard, 0, i*32, 224, 0.5, 0.5, 0, blend, 0.5);
}

for (var i = 1; i <= array_length(inventory); i++) {
	var blend = c_white
	if (typeof(inventory[i-1]) != "ptr") {
		if oPlayer.prohibited blend = c_red
		else blend = c_white
		
		if (os_type == os_windows || os_type == os_macosx || os_type == os_linux)
			draw_sprite_ext(inventory[i-1], 0, i*70, 992, 1, 1, 0, blend, 1);
		else
			instance_create_layer(i*70, 992, "Instances_2", oItem)
		if mystery>0 draw_sprite_ext(sMysteryBox, 0, i*70, 992, 1, 1, 0, blend, 1);
	}
}