if (global.pause){
	exit;
}
if((instance_find(Obj_Barco,0)==noone and room==Barco))instance_destroy();


script_execute(resetar_movimento);
var _solido_desativavel = instance_position(player_prox_dir.fhmove, player_prox_dir.fvmove, obj_solido_desativavel);
if(room==Barco){
script_execute(receber_entrada, Barco);
}else{
	
	script_execute(receber_entrada, rm_cidade);
}
calc_movimento();
player_prox_dir = {
	fhmove : hmove*vel_move + x,
	fvmove : vmove*vel_move + y
}








if(_solido_desativavel == noone || !_solido_desativavel.ativado){
	var objetos_colididos = move_and_collide(hmove, vmove, [O_Solido, tile_id]);
	// percorre todos os objetos colididos
	for (var i = 0; i < array_length(objetos_colididos); i++) {
	    var inst = objetos_colididos[i];

	    if (!instance_exists(inst)) continue;

	    if (object_get_parent(inst.object_index) == o_empurravel) {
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

if(room!=Barco){ 
    if (cima > 0) {
        sprite_index = s_player_walk_cima;
        image_speed = 0.25;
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
        image_speed = 0;
        image_index = -1;
    }
}
// Ajusta o tamanho do personagem
image_xscale = 0.5; // diminui largura (0.5 = metade)
image_yscale = 0.5 // diminui altura
if (keyboard_check(ord("W")) 
or keyboard_check(ord("A")) 
or keyboard_check(ord("S")) 
or keyboard_check(ord("D"))) {

    // 1. mover o emissor para o player
    part_emitter_region(
        andarConcreto,
        emissorC,
        x, x,   // posição X
        y+2, y+2,   // posição Y
        ps_shape_rectangle,
        ps_distr_linear
    );

    // 2. emitir partículas
    part_emitter_burst(andarConcreto, emissorC,0, 1);
}
// achar o objeto carregável mais próximo

    // já estamos carregando → NÃO procurar objetos



var nearest = noone;
var nearest_dist = 999999;

for (var i = 0; i < array_length(carry_list); i++) {
    var inst = instance_nearest(x, y, carry_list[i]);

    if (inst != noone) {
        var d = point_distance(x, y, inst.x, inst.y);

        if (d < nearest_dist) {
            nearest = inst;
            nearest_dist = d;
        }
    }



obj_close = nearest;
}
if(instance_exists(obj_close)){
dist_objx=id.sprite_width/2+obj_close.sprite_width/2;
dist_objy=id.sprite_height/2+obj_close.sprite_height/2;
}