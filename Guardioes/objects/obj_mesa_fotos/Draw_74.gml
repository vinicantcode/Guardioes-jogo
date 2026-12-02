if(!is_showing_foto){
	return
}
draw_sprite(
	spr_foto,
	0,
	area.center_x,
	area.center_y
)

draw_set_font(f_basica);
draw_set_halign(fa_left);
draw_set_valign(fa_bottom); 
draw_set_colour(c_black);

draw_text(area.left+4, area.bottom-4, text_foto);

// reset state
draw_set_valign(fa_top);
draw_set_colour(c_white);