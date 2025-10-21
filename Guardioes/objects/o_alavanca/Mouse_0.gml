if (!clicked && mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, self)) {
    clicked = true;
    ativada = !ativada;
    pressionar(obj_linkado);
}
