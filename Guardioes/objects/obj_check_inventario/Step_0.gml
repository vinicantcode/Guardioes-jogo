
var is_item_em_inventario =  inventario_checado.encontrar_item(item_checado_nome) != -1;
if(point_in_rectangle(O_Player.x, O_Player.y, _bbox_left , _bbox_top, _bbox_right, _bbox_bottom) and item_checado_nome != "" and is_item_em_inventario){
	resultado_do_trigger();
}