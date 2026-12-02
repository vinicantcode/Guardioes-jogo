// Inherit the parent event
event_inherited();



if (global.carregado && sprcl != -1) {
    draw_sprite(sprcl, imgcl, x, y - 25);
}

if(is_andando){
	if(alarm[1] == -1){
		alarm[1] = particula_interval
	}
	draw_sprite_ext(sprite_index, animacao_frame/6, floor(x), floor(y), 1, 1, 0, c_white, 1);
	animacao_frame++;
} else{
	draw_sprite_ext(sprite_index, -1, round(x), round(y), 1, 1, 0, c_white, 1);
}

//DEBUG
/*
var _area_interact = get_interact_area()
with(_area_interact){
	draw_line(left, up, right, up)
	draw_line(right, up, right, down)
	draw_line(right, down, left, down)
	draw_line(left, down, left, up)
}
*/