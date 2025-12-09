
if(global.pause){
exit;	
}
script_execute(resetar_movimento);

var _solido_desativavel = instance_position(player_prox_dir.fhmove, player_prox_dir.fvmove,obj_solido_desativavel);

script_execute(receber_entrada,Barco);
calc_movimento();
player_prox_dir = {
	fhmove : hmove*1.5 + x,
	fvmove : vmove*1.5 + y
}




if(_solido_desativavel == noone || !_solido_desativavel.ativado){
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
if(vida==0){
	
layer_set_visible("Tela_Derrota", true);
instance_destroy(self);
}