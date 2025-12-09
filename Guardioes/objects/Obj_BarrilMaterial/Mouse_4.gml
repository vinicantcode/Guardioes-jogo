var Inv = instance_find(O_Gerencia_Itens, 0).inventario;

var qtd = Inv.quantidade_itens();

if(qtd<4){
	Inv.adicionar_item(Material);
	
}

