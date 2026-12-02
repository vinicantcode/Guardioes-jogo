if(!global.is_touch_control_enabled){
	return;
}
draw_sprite(active_sprite, 0, control_area.center_x, control_area.center_y)


//with(control_area){
//	draw_line(left, top, right, top)
//	draw_line(right, top, right, bottom)
//	draw_line(right, bottom, left, bottom)
//	draw_line(left, bottom, left, top)
//}

