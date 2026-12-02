Profundidade()
if(point_in_rectangle(O_Player.x, O_Player.y, bbox_left-20, bbox_top-20, bbox_right+20, bbox_bottom-20))
if(ativado){
	if(O_Gerencia_Itens.inventario.encontrar_item("Chave Vermelha") != -1){
		O_Gerencia_Itens.inventario.retirar_item_array(global.lista_item.chave_vermelha);
		desativar_solido();
	}
}