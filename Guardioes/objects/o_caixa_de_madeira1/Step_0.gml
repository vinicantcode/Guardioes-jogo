/*
show_debug_message(other.cima);
show_debug_message(other.baixo);
show_debug_message(other.esquerda);
show_debug_message(other.direita);
*/
script_execute(calc_movimento);

var colisores = move_and_collide(hmove, vmove, [O_Solido, tile_id]);

script_execute(resetar_movimento);