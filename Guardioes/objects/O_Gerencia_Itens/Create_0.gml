#macro TAMANHO_MAXIMO_INVENTARIO 4
//inventario = new Inventario(); // ou qualquer forma que você use

inventario = new Receita()
limite_restaurcao = 4;
//items_restauracao = ds_list_create();
depth = -9999;

global.lista_item = {
	pedaco_de_caixa : new Item("Pedaco de caixa", S_Caixa_Pedaco),
	caixa_de_madeira : new Item("Caixa de madeira", S_Caixa),
	pedaco_papel1 : new papel("Pedaco de papel", s_pedaco_papel, "Jogaço", s_back_folha_direita),
	franca_bandeira_rasgada_direita: new Item("Pedaco de pano azul", spr_franca_bandeira_rasgada_direita),
	franca_bandeira_rasgada_esquerda: new Item("Pedaco de pano vermelho", spr_franca_bandeira_rasgada_esquerda),
	franca_bandeira: new Item("Bandeira da Franca", spr_franca_bandeira),
	chave_vermelha: new Item("Chave Vermelha", spr_chave),
	areia: new Item("Areia", spr_areia),
	cascalho: new Item("Cascalho", spr_cascalho),
	santinho: new Item("Santinha de Nossa Senhora da vitória", spr_santinha_nossa_senhora),
	polvora: new Item("Pólvora", spr_polvora),
	projeteis: new Item("Projéteis", spr_projeteis)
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
);
	
inventario.adicionar_receita("Bandeira da Franca",
	[global.lista_item.franca_bandeira_rasgada_esquerda,
	global.lista_item.franca_bandeira_rasgada_direita],
	global.lista_item.franca_bandeira,
	spr_franca_bandeira
)

inventario.adicionar_receita("Pólvora",
	[global.lista_item.areia,
	global.lista_item.santinho],
	global.lista_item.polvora,
	spr_polvora
)

inventario.adicionar_receita("Projéteis",
	[global.lista_item.cascalho,
	global.lista_item.santinho],
	global.lista_item.projeteis,
	spr_projeteis
)

/*
inventario.adicionar_receita("Bandeira da Franca",
	[global.lista_item.franca_bandeira_rasgada_direita,
	global.lista_item.franca_bandeira_rasgada_esquerda],
	global.lista_item.franca_bandeira,
	spr_franca_bandeira
	)
*/