// Alterna o pause com ESC
if (keyboard_check_pressed(vk_escape)) {
    if (!global.paused) {
        global.paused = true;
        instance_create_layer(0, 0, "Instances_1", Obj_menu_pause);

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
