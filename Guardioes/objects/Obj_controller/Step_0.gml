//if(winw != window_get_width() || winh != window_get_height()){
// display_set_gui_size( window_get_width(),  window_get_height())
//}

// Alterna o pause com ESC
if (keyboard_check_pressed(vk_escape)) {
    if (!global.paused) {
        global.paused = true;
		
		//instance_cre
        instance_create_layer(0, 0, "Menu", Obj_menu_pause);

    } else {
        global.paused = false;
        with (Obj_menu_pause) instance_destroy();
    }
}

// Se estiver pausado, impedir o resto do jogo de atualizar
if (global.paused) {
    exit;
}
if (keyboard_check_pressed(vk_escape)) {
    show_debug_message("ESC pressionado!");
}
