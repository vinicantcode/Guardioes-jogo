if(ativado){
	if(O_Gerencia_Itens.inventario.encontrar_item("Chave Vermelha") != -1){
		O_Gerencia_Itens.inventario.retirar_item_array(global.lista_item.chave_vermelha);
		desativar_solido();
	}
}