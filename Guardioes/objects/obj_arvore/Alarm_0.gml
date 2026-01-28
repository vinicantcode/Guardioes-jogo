var player_behind_copa = point_in_rectangle(O_Player.x, O_Player.y, copa_bbox_left, copa_bbox_top, copa_bbox_right, copa_bbox_bottom)
if(player_behind_copa){
	target_alpha = 0.2;
} else{
	target_alpha = 1;
}
alarm[0] = 15;