function pressionar(destroyed_obj) {
    with (o_alavanca) {
        switch (other.id_alavanca) {
            case 1:
                if (id_alavanca == 2 || id_alavanca == 3) ativada = !ativada;
                break;
            case 2:
                if (id_alavanca == 3 || id_alavanca == 4) ativada = !ativada;
                break;
            case 3:
                if (id_alavanca == 4 || id_alavanca == 5) ativada = !ativada;
                break;
            case 4:
                if (id_alavanca == 5 || id_alavanca == 1) ativada = !ativada;
                break;
            case 5:
                if (id_alavanca == 1 || id_alavanca == 2) ativada = !ativada;
                break;
        }
    }

    // Depois de mudar estados, verificar vitória
    checar_vitoria(destroyed_obj);
}