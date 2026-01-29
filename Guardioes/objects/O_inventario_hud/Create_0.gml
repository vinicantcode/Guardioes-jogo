slots = array_create(TAMANHO_MAXIMO_INVENTARIO); 
inventario = undefined;
slot_arrastado = -1;
temp_item = 0;

conteiner = undefined;

camera = view_camera[0];

gui_w = camera_get_view_width(camera);
gui_h = camera_get_view_height(camera);
/*
guib_x = camera_get_view_border_x(camera);
guib_y = camera_get_view_border_y(camera);
*/

gui_x = camera_get_view_x(view_camera[0]);
gui_y = camera_get_view_y(view_camera[0]);

inventario_w = sprite_get_width(S_Inventario);
inventario_h = sprite_get_height(S_Inventario)
inventario_target_y = gui_h - inventario_h;
slot_w = sprite_get_width(S_Slot_Inventario);
slot_h = sprite_get_width(S_Slot_Inventario);
espaco_entre_slots = 16;
espaco_total_slots =  array_length(slots) * slot_w+ (  array_length(slots) - 1) * espaco_entre_slots;
is_aberto = false;
is_transicao = false;
velocidade_de_trasicao = 3;
camada_de_instancia = "Inventario";
draw_sprite_especial_flag = false;
tempo_animacao = 0;
id_player = noone;

// o tamanho é 32x32, então não precisa saber o comprimento e largura separadamente
