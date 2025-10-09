
// --- Fundo escurecido ---
draw_set_color(c_black);
draw_set_alpha(0.6);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);

// --- Tamanho e posição do menu ---
var menu_w = 300;
var menu_h = 200;
var menu_x = (display_get_gui_width() - menu_w) / 2;
var menu_y = (display_get_gui_height() - menu_h) / 2;

// --- Fundo do menu ---
draw_set_color(make_color_rgb(50, 50, 50));
draw_roundrect(menu_x, menu_y, menu_x + menu_w, menu_y + menu_h, false);

// --- Botões ---
var btn_w = 200;
var btn_h = 50;
var btn_x = menu_x + (menu_w - btn_w) / 2;
var btn_y1 = menu_y + 40;
var btn_y2 = btn_y1 + 70;

// --- Mouse ---
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

// --- Botão CONTINUAR ---
if (mx > btn_x && mx < btn_x + btn_w && my > btn_y1 && my < btn_y1 + btn_h)
    draw_set_color(c_lime);
else
    draw_set_color(c_gray);

draw_roundrect(btn_x, btn_y1, btn_x + btn_w, btn_y1 + btn_h, false);
draw_set_color(c_white);
draw_text(btn_x + 55, btn_y1 + 15, "Continuar");

// --- Botão SAIR ---
if (mx > btn_x && mx < btn_x + btn_w && my > btn_y2 && my < btn_y2 + btn_h)
    draw_set_color(c_red);
else
    draw_set_color(c_gray);

draw_roundrect(btn_x, btn_y2, btn_x + btn_w, btn_y2 + btn_h, false);
draw_set_color(c_white);
draw_text(btn_x + 85, btn_y2 + 15, "Sair");
// Desenha o cursor do mouse
draw_sprite(S_Mouse, 0, device_mouse_x_to_gui(0), device_mouse_y_to_gui(0));
