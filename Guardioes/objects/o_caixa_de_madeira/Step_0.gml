event_inherited();

if (TileSolido(x, y)) {

    var p = instance_nearest(x, y, O_Player);

    if (instance_exists(p)) {
        // faz o player continuar carregando
        global.carregado = true;

        // NÃO altera o obj_close do player!
        // Ele continua com o mesmo obj_tipo_carregado, sprcl e imgcl
    }

    instance_destroy();
}

Profundidade()