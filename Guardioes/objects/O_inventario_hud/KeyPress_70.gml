is_aberto = !is_aberto;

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
		gui_h + slot_h,
		array_length(slots),
		espaco_entre_slots,
		camada_de_instancia
	)
	
	
}
is_transicao = true;
