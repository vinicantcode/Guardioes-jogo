is_aberto = !is_aberto;
if (is_aberto and !is_transicao){
	
	if(layer_get_id(camada_de_instancia) == -1){
		layer_create(-9999, camada_de_instancia);
	}
	
	slots = slots_criar(
		S_Slot_Inventario,
		o_slot,
		(gui_w - espaco_total_slots)/2,
		inventario_y + slot_h,
		array_length(slots),
		espaco_entre_slots,
		camada_de_instancia
	)
	
	inventario = instance_create_layer( 
		gui_w/2,  
		inventario_y, 
		camada_de_instancia ,
		o_inventario
	);
	
	
}
is_transicao = true;
