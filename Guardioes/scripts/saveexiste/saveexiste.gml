function save_existe(save) {
    var nome;

    switch (save) {
        case 1: nome = "save1.txt"; break;
        case 2: nome = "save2.txt"; break;
        case 3: nome = "save3.txt"; break;
    }

    return file_exists(nome);
}
