slots = array_create(TAMANHO_MAXIMO_INVENTARIO); 
inventario = undefined;
slot_arrastado = -1;
temp_item = 0;

conteiner = undefined;

camera = view_camera[0];

gui_w = camera_get_view_width(camera);
gui_h = camera_get_view_height(camera);
/*
guib_x = camera_get_view_border_x(camera);
guib_y = camera_get_view_border_y(camera);
*/

gui_x = camera_get_view_x(view_camera[0]);
gui_y = camera_get_view_y(view_camera[0]);

inventario_w = sprite_get_width(S_Inventario);
inventario_h = sprite_get_height(S_Inventario)
inventario_target_y = gui_h - inventario_h;
slot_w = sprite_get_width(S_Slot_Inventario);
slot_h = sprite_get_width(S_Slot_Inventario);
espaco_entre_slots = 16;
espaco_total_slots =  array_length(slots) * slot_w+ (  array_length(slots) - 1) * espaco_entre_slots;
is_aberto = false;
is_transicao = false;
velocidade_de_trasicao = 3;
camada_de_instancia = "Inventario";
draw_sprite_especial_flag = false;
tempo_animacao = 0;
id_player = noone;

// o tamanho é 32x32, então não precisa saber o comprimento e largura separadamente
function abrir_inventario(){
	if(global.pause){
		return
	}
	is_aberto = !is_aberto;
	if(global.is_touch_control_enabled){
		global.is_touch_control_enabled = false
	} else{
		global.is_touch_control_enabled = true
	}
	if (is_aberto and !is_transicao and !draw_sprite_especial_flag){
	
		if(layer_get_id(camada_de_instancia) == -1){
			layer_create(-9999, camada_de_instancia);
		}
	
		inventario = instance_create_layer( 
			gui_w/2,  
			gui_h - gui_y, 
			camada_de_instancia,
			o_inventario
		);
		show_debug_message(gui_y);
	
		slots = slots_criar(
			S_Slot_Inventario,
			o_slot,
			(gui_w - espaco_total_slots  + slot_w/2)/2,
			gui_h + inventario_h/2,
			array_length(slots),
			espaco_entre_slots,
			camada_de_instancia
		)
	
	
	}
	is_transicao = true;
}

function get_inventario_bboxes(){
	var _center_x = gui_w/2
	var _center_y = inventario.y
	var _sprite_w = sprite_get_width(S_Inventario)
	var _sprite_h = sprite_get_height(S_Inventario)

	return {
		left: _center_x- _sprite_w/2,
		right: _center_x+ _sprite_w/2,
		top: _center_y,
		bottom: _center_y+ _sprite_h
	}
}