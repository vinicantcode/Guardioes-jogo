
if (global.paused) exit;

// scripts de movimento
script_execute(resetar_movimento);
script_execute(receber_entrada);
script_execute(calc_movimento);

// move o jogador e obtém os objetos colididos
var objetos_colididos = move_and_collide(hmove, vmove, [O_Solido, tile_id]);

// percorre todos os objetos colididos
for (var i = 0; i < array_length(objetos_colididos); i++) {
    var inst = objetos_colididos[i];

    // ⚠️ Garante que a instância ainda existe antes de acessar qualquer propriedade
    if (!instance_exists(inst)) continue;

    // verifica se o objeto é um filho de 'o_empurravel'
    if (object_get_parent(inst.object_index) == o_empurravel) {
        // define as direções, agora com segurança
        inst.cima = cima;
        inst.baixo = baixo;
        inst.esquerda = esquerda;
        inst.direita = direita;
    }
}