if(image_index >= image_number-1){
	image_speed = 0
}
draw_self();
if(ativado and point_in_rectangle(O_Player.x, O_Player.y, bbox_left-30, bbox_top-30, bbox_right+30, bbox_bottom+30)){
	var x_desenho = bbox_right;
	var y_desenho = bbox_top;
	var sprite = global.lista_item.chave_vermelha.sprite;
	draw_sprite(spr_bolha_dialogo, 0, x_desenho, y_desenho);
	draw_sprite(
		sprite, 
		0,
		x_desenho + sprite_get_width(spr_bolha_dialogo)/2 + 2 /*+ sprite_get_width(sprite)/2*/,
		y_desenho - sprite_get_height(spr_bolha_dialogo)/2 - 2
	);
}
