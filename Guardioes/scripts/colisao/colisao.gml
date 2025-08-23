function colisao() {
	var _prox_x = x;
	var _prox_y = y;

	x = xprevious;
	y = yprevious;

	var _dis_x = abs(_prox_x - x);
	var _dis_y = abs(_prox_y - y);

	repeat(_dis_x){
		var solido = instance_place(x + sign(_prox_x - x), y + 0, [O_Solido]);
		if (!instance_exists(solido)){
			x += sign(_prox_x - x);
		}// else if(instance_exists(solido) and object_is_ancestor(solido.object_index, o_empurravel)){
		//	solido.x -=  sign(_prox_x - solido.x);
		//	showw_debug_message(string_concat("next_x = ",  sign(_prox_x - solido.x)));
		//}
	}

	repeat(_dis_y){
		var solido = instance_place(x + 0, y + sign(_prox_y - y), [O_Solido]);
		if (!instance_exists(solido)){
			y += sign(_prox_y - y);
		} //else if( instance_exists(solido) and object_is_ancestor(solido.object_index, o_empurravel)){
		//	solido.y -=  sign(_prox_y - solido.y);
		//	show_debug_message( string_concat("next_y = ",  sign(_prox_y - solido.y)));
		//}
		
	}
}