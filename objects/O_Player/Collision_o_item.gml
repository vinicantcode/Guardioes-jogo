if (instance_exists(O_Gerencia_Itens)) {
    if (O_Gerencia_Itens.inventario.adicionar_item(other.item) != -1) {
        instance_destroy(other);
    }
}
