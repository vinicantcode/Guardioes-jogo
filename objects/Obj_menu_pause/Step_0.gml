if (mouse_check_button_pressed(mb_left)) {
    if (selected == 0) {
        // CONTINUAR
        global.paused = false;
        instance_destroy();
    }
    if (selected == 1) {
        // SAIR
        game_end();
    }
}
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

var menu_w = 300;
var menu_h = 200;
var menu_x = (display_get_gui_width() - menu_w) / 2;
var menu_y = (display_get_gui_height() - menu_h) / 2;
var btn_w = 200;
var btn_h = 50;
var btn_x = menu_x + (menu_w - btn_w) / 2;
var btn_y1 = menu_y + 40;
var btn_y2 = btn_y1 + 70;

if (mouse_check_button_pressed(mb_left)) {
    // Continuar
    if (mx > btn_x && mx < btn_x + btn_w && my > btn_y1 && my < btn_y1 + btn_h) {
        global.paused = false;
        instance_destroy();
    }

    // Sair
    if (mx > btn_x && mx < btn_x + btn_w && my > btn_y2 && my < btn_y2 + btn_h) {
        game_end();
    }
}
