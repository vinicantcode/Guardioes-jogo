// Execute apenas se o clique foi EM CIMA da alavanca
if (position_meeting(mouse_x, mouse_y, id)) {

    global.ChainAct = true;
    image_alpha = 0.5;

    alarm[0] =  60; // Quanto tempo as engrenagens têm para se mover

    if (global.ChainQ < 5) {
        show_message("Faltam: " + string(5 - global.ChainQ));
    } else {
        show_message("Acertou tudo!");
    }
}
