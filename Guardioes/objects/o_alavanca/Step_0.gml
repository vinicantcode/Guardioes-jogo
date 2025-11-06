if (!clicked && mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, self)) {
    clicked = true;
    ativada = !ativada;
    pressionar(obj_linkado);
}

if (!mouse_check_button(mb_left)) {
    clicked = false;
}

sprite_index = ativada ? s_alavanca_ligada : s_alavanca_desligada;