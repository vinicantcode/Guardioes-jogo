function layer_reset_alpha() {
    if (event_number == ev_draw) {
        shader_reset();
    }
}