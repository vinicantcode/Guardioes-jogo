var _pos_items_x = 0;
var _pos_item_y = 0;

var _sprite_limite_restauracao = s_prototipo_ponto_restauracao;
var _tempo_animacao_limite_restauracao = (tempo_animacao div 4) mod 12;
var _num_pontos_restauracao = O_Player.pontos_restauracao;
var _pos_limite_restauracao_x = 16;
var _pos_limite_restauracao_y = 16;

for(var i = 0; i < _num_pontos_restauracao; i++){
	draw_sprite(_sprite_limite_restauracao, _tempo_animacao_limite_restauracao, _pos_limite_restauracao_x, _pos_limite_restauracao_y)
	_pos_limite_restauracao_x += sprite_get_width(_sprite_limite_restauracao);
}

if(draw_sprite_especial_flag and variable_instance_exists(O_Gerencia_Itens.inventario.items_inventario[slot_arrastado.indice], "item_close_up")){
	alarm[0] = 5 * game_get_speed(gamespeed_fps);
	draw_sprite(
	O_Gerencia_Itens.inventario.items_inventario[slot_arrastado.indice].item_close_up,
	0,
	gui_w,
	inventario_y
	);
}

if(is_aberto){
		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(O_Gerencia_Itens.inventario.items_inventario[i] != 0){
				if(slots[i].is_arrastado){
					slot_arrastado = slots[i];
					_pos_items_x = mouse_x;
					_pos_item_y = mouse_y;
				} else{
					_pos_items_x = slots[i].x;
					_pos_item_y = slots[i].y
				}
				draw_sprite(
					O_Gerencia_Itens.inventario.items_inventario[i].sprite,
					0,
					_pos_items_x,
					_pos_item_y
				);
			}
		}
	

		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(slots[i].is_selecionado and O_Gerencia_Itens.inventario.items_inventario[i] != 0){
				draw_sprite(
					O_Gerencia_Itens.inventario.items_inventario[i].sprite,
					0,
					O_Player.x,
					O_Player.y - (O_Player.sprite_height + sprite_get_height(O_Gerencia_Itens.inventario.items_inventario[i].sprite))/2
				);
			}
		}
}
tempo_animacao++;