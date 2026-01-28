if(!surface_exists(surface_light)){
	obj_controlador_camera.rev_superficie();
	id.surface_light = surface_create(window_get_width(), window_get_height());
	obj_controlador_camera.add_surperficie(surface_light, id);
}



surface_set_target(surface_light);
draw_clear(c_black);

gpu_set_blendenable(true);
gpu_set_blendmode(bm_subtract)

with(obj_poste){
	//if(self.visible){
		draw_sprite(spr_luz, 0, self.x, self.y)
	//}
}

with(obj_poste_duplo){
	//if(self.visible){
		draw_sprite(spr_luz, 0, self.x, self.y)
	//}
}

gpu_set_blendmode(bm_normal)
gpu_set_blendenable(false);

surface_reset_target();
