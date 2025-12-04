if(global.pause){
	exit;	
}
script_execute(resetar_movimento);

var _solido_desativavel = instance_position(player_prox_dir.fhmove, player_prox_dir.fvmove, obj_solido_desativavel);

script_execute(receber_entrada);
calc_movimento();
player_prox_dir = {
	fhmove : hmove*vel_move + x,
	fvmove : vmove*vel_move + y
}




if(_solido_desativavel == noone || !_solido_desativavel.ativado){
	var objetos_colididos = move_and_collide(round(hmove*10)/10, round(vmove*10)/10, [O_Solido, tile_id]);
	// percorre todos os objetos colididos
	for (var i = 0; i < array_length(objetos_colididos); i++) {
	    var inst = objetos_colididos[i];

	    if (!instance_exists(inst)) continue;

	    // verifica se o objeto é um filho de 'o_empurravel'
	    if (object_get_parent(inst.object_index) == o_empurravel) {
	        // define as direções, agora com segurança
	        inst.cima = cima;
	        inst.baixo = baixo;
	        inst.esquerda = esquerda;
	        inst.direita = direita;
	    }
	}
} else if(_solido_desativavel != noone || _solido_desativavel.ativado){
	show_debug_message(_solido_desativavel);
}

if (keyboard_check(ord("D")) or keyboard_check(ord("A")) or keyboard_check(ord("W")) or keyboard_check(ord("S"))) {
    if (!audio_is_playing(Passos_teste1)) {
        audio_play_sound(Passos_teste1, 1, false);
    }
} else {
    audio_stop_sound(Passos_teste1);
}

// --- Animação de passos (usando WASD) ---

if (cima > 0) {
    sprite_index = s_player_walk_cima;
    image_speed = 0.25; // velocidade da animação
}
else if (baixo > 0) {
    sprite_index = s_player_walk_baixo;
    image_speed = 0.25;
}
else if (esquerda > 0) {
    sprite_index = s_player_walk_esquerda;
    image_speed = 0.25;
}
else if (direita > 0) {
    sprite_index = s_player_walk_direita;
    image_speed = 0.25;
}
else {
    // Parado — volta pro primeiro frame e pausa
    image_speed = 0;
    image_index = -1;
}

// Ajusta o tamanho do personagem
image_xscale = 0.5; // diminui largura (0.5 = metade)
image_yscale = 0.5 // diminui altura