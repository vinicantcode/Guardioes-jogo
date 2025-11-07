
if (global.paused) exit;

// scripts de movimento
script_execute(resetar_movimento);
script_execute(receber_entrada);
script_execute(calc_movimento);
player_prox_dir = {
	fhmove : hmove*1.5 + x,
	fvmove : vmove*1.5 + y
}

var fburaco = instance_position(player_prox_dir.fhmove, player_prox_dir.fvmove, o_buraco);


if(fburaco == noone || fburaco.is_preenchido){
	var objetos_colididos = move_and_collide(hmove, vmove, [O_Solido, tile_id]);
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
}

show_debug_message(instance_exists(o_jornal_UI));