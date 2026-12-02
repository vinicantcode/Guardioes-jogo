if(!global.is_touch_control_enabled){
	return;
}
draw_set_alpha(0.25)
draw_circle_colour(control_area.center_x, control_area.center_y, (control_area.left-control_area.right)/2, c_black, c_black, false)
draw_set_alpha(0.65)
draw_sprite(spr_joystick_lay_3, 0, joy_sprite_x_lay3, joy_sprite_y_lay3)
draw_sprite(spr_joystick_lay_2, 0, joy_sprite_x_lay2, joy_sprite_y_lay2)
draw_sprite(spr_joystick_lay_1, 0, joy_sprite_x_lay1, joy_sprite_y_lay1)
draw_sprite(spr_joystick, 0, joy_sprite_x, joy_sprite_y)
draw_set_alpha(1)

/*
with(control_area){
	draw_line(left, top, right, top)
	draw_line(right, top, right, bottom)
	draw_line(right, bottom, left, bottom)
	draw_line(left, bottom, left, top)
}
var _mx = device_mouse_x_to_gui(0)
draw_text(10, 10, "1:" + string(joy_sprite_x_lay1) + " 2:" + string(joy_sprite_x_lay2) + " 3:" + string(joy_sprite_x_lay3))
draw_text(0, control_area.top, string("joy Center x: {0}", control_area.center_x))
draw_text(0, control_area.top+24, string("joy sprite x: {0}", -joy_sprite_x))
*/