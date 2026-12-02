var sombra_width_spr = sprite_get_width(spr_sombra_entidade);
var sombra_height_spr = sprite_get_height(spr_sombra_entidade);
for(var i = 0;  i < instance_number(obj_entidade_pai); i++){
	var _id = instance_find(obj_entidade_pai, i);
	//var sombra_width_proportionate = sombra_width_spr - id.sprite ;
	draw_sprite_stretched(spr_sombra_entidade, 0,  floor(_id.x - _id.sprite_width/2) , _id.bbox_bottom - _id.sprite_height/5, _id.sprite_width, _id.sprite_height/3);
}
for(var i = 0;  i < instance_number(obj_entidade_pai_col); i++){
	var _id = instance_find(obj_entidade_pai_col, i);
	//var sombra_width_proportionate = sombra_width_spr - id.sprite ;
	draw_sprite_stretched(spr_sombra_entidade, 0,  floor(_id.x - _id.sprite_width/2) , _id.bbox_bottom - _id.sprite_height/5, _id.sprite_width, _id.sprite_height/3);
}