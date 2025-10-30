#macro TAMANHO_MAXIMO_INVENTARIO 4
//inventario = new Inventario(); // ou qualquer forma que você use

inventario = new Receita()
limite_restaurcao = 4;
//items_restauracao = ds_list_create();
depth = -9999;

global.lista_item = {
	pedaco_de_caixa : new Item("Pedaco de caixa", S_Caixa_Pedaco),
	caixa_de_madeira : new Item("Caixa de madeira", S_Caixa),
	pedaco_papel1 : new papel("Pedaco de papel", s_pedaco_papel, "Isso é um texto",s_back_texto_prototipo)
}

global.mapa_item_objeto = ds_map_create()

ds_map_add(global.mapa_item_objeto, global.lista_item.caixa_de_madeira, o_caixa_de_madeira);
ds_map_add(global.mapa_item_objeto, global.lista_item.pedaco_de_caixa, o_pedaco_caixa);
ds_map_add(global.mapa_item_objeto, global.lista_item.pedaco_papel1, o_pedaco_papel); 

inventario.adicionar_receita("Caixa de madeira",
	[global.lista_item.pedaco_de_caixa,
	global.lista_item.pedaco_de_caixa,
	global.lista_item.pedaco_de_caixa,
	global.lista_item.pedaco_de_caixa],
	global.lista_item.caixa_de_madeira,
	S_Caixa
	)