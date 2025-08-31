clicked = false;
sprite_index = ativada ? alavanca_ligada : alavanca_desligada;
function checar_vitoria() {
    var todas_ativadas = true;
    
    with (alavanca) {
        if (!ativada) {
            todas_ativadas = false;
        }
    }
    
    if (todas_ativadas) {
        show_message("Parabéns! Você resolveu o puzzle!");
    }
}
