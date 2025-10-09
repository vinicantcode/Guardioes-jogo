if (global.paused) exit;
script_execute(resetar_movimento);

script_execute(receber_entrada);

script_execute(calc_movimento);

var objetos_colididos = move_and_collide( hmove, vmove,[O_Solido, tile_id]);
for(var i = 0; i < array_length(objetos_colididos); i ++){
	if( object_get_parent(objetos_colididos[i].object_index) == o_empurravel){
		objetos_colididos[i].cima = cima;
		objetos_colididos[i].baixo = baixo;
		objetos_colididos[i].esquerda = esquerda;
		objetos_colididos[i].direita = direita;
	}
}