if(!global.is_touch_control_enabled or (!global.carry_permitido and !global.carregado)){
	return;
}
draw_set_alpha(0.65)
draw_sprite(active_sprite, 0, control_area.center_x, control_area.center_y)
draw_set_alpha(1)
/*
with(control_area){
	draw_line(left, top, right, top)
	draw_line(right, top, right, bottom)
	draw_line(right, bottom, left, bottom)
	draw_line(left, bottom, left, top)
}
*/
