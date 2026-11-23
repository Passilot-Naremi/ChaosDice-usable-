draw_self()
if global.debug {
	draw_set_colour(c_black)
	draw_text_transformed(x, y, inAnim, 5, 5, 0)
	draw_text_transformed(x, y+64, oPlayer.comeback, 5, 5, 0)
}