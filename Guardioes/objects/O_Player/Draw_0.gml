// Inherit the parent event
event_inherited();



if (global.carregado && sprcl != -1) {
    draw_sprite(sprcl, imgcl, x, y - 25);
}

if(is_andando){

    // 1. mover o emissor para o player
    part_emitter_region(
        andarConcreto,
        emissorC,
        x, x,   // posição X
        y-2, y-2,   // posição Y
        ps_shape_rectangle,
        ps_distr_linear
    );

    part_emitter_burst(andarConcreto, emissorC,0, 1);
	
	draw_sprite_ext(sprite_index, animacao_frame/6, floor(x), floor(y), 1, 1, 0, c_white, 1);
	animacao_frame++;
} else{
	draw_sprite_ext(sprite_index, -1, round(x), round(y), 1, 1, 0, c_white, 1);
}

