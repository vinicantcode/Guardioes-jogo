event_inherited();
var altura = 0;
var bbox_right_limite = bbox_right-1;
for(var i = bbox_bottom; i >= bbox_top; i-=2){
	if(collision_point(bbox_right_limite, i, id, true, false)){
		altura = ceil(bbox_bottom - i);
		break;
	}
}
escada_sentido = -1*( altura/ sqrt(sqr(sprite_width)+sqr(altura)));