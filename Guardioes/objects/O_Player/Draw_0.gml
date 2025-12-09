<<<<<<< HEAD
// Inherit the parent event
event_inherited();

if (global.carregado && sprcl != -1) {
    draw_sprite(sprcl, imgcl, x, y - 25);
}
=======
if(is_andando){
	draw_sprite_ext(sprite_index, animacao_frame/6, floor(x), floor(y), 0.5, 0.5, 0, c_white, 1);
	animacao_frame++;
} else{
	draw_sprite_ext(sprite_index, -1, round(x), round(y), 0.5, 0.5, 0, c_white, 1);
}
>>>>>>> origin/main
