for (var i = 0; i < slot_count; i++) {
    var s = slots[i];

    // Assumes Top-Left sprite origin (for Middle-Center, draw at s.x1 + slot_w * 0.5, s.y1 + slot_h * 0.5)
    // draw_sprite(sSlotBG, 0, s.x1, s.y1);

	//draw_sprite(oPlayer.inventory[i], 0, s.x1, s.y1);
    if (oPlayer.inventory[i] != noone) {
        draw_sprite(oPlayer.inventory[i], 0, s.x1, s.y1);
		if mystery>0 draw_sprite_ext(sMysteryBox, 0, i*70, 992, 1, 1, 0, blend, 1);
    }
}