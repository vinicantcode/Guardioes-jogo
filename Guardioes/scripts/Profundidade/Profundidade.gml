function Profundidade(){
	player= instance_find(O_Player,0)
	if(player!=noone){
		if(player.y<y){
		depth=player.depth-1
		}
		if(player.y>y){
		depth=player.depth+1
		}
		if(object_index == O_Solido){
			depth = +1111100;
		}
		//if(object_is_ancestor(object_index, o_npc_pai) ){
		//	depth = -1111100;
		//}
	}
}