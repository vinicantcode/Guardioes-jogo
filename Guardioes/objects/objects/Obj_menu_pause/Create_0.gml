// Estados do menu
menu_options = ["Continuar", "Sair"];
selected = -1; // nenhuma opção selecionada

// Posição e tamanho do menu
menu_x = display_get_width() / 2 - 100;
menu_y = display_get_height() / 2 - 75;
menu_w = 200;
menu_h = 150;

// Para destacar as opções
option_h = 50;
window_set_cursor(cr_default);
