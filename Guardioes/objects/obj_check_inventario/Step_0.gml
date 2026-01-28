
var is_item_em_inventario =  inventario_checado.encontrar_item(item_checado_nome) != -1;
if(point_in_rectangle(O_Player.x, O_Player.y, bbox_left , bbox_top, bbox_right, bbox_bottom) and item_checado_nome != "" and is_item_em_inventario){
	resultado_do_trigger();
}