var _pos_items_x = 0;
var _pos_item_y = 0;

var _sprite_limite_restauracao = s_prototipo_ponto_restauracao;
var _tempo_animacao_limite_restauracao = (tempo_animacao div 4) mod 12;
var _pos_limite_restauracao_x = 16;
var _pos_limite_restauracao_y = 16;

if(instance_exists(O_Player)){
	var _num_pontos_restauracao = O_Player.pontos_restauracao;
	for(var i = 0; i < _num_pontos_restauracao; i++){
		draw_sprite(_sprite_limite_restauracao, _tempo_animacao_limite_restauracao, _pos_limite_restauracao_x, _pos_limite_restauracao_y)
		_pos_limite_restauracao_x += sprite_get_width(_sprite_limite_restauracao);
	}
}



if(is_aberto){
		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(O_Gerencia_Itens.inventario.items_inventario[i] != 0){
				if(slots[i].is_arrastado){
					slot_arrastado = slots[i];
					_pos_items_x = O_mouse.x;
					_pos_item_y = O_mouse.y;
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
	

}

tempo_animacao++;