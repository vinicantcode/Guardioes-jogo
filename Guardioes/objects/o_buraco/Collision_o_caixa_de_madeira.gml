if(other.bbox_right > bbox_left or other.bbox_bottom < bbox_top){
	instance_destroy(other);
	sprite_index = s_buraco_preenchido;
	is_preenchido = true;
}