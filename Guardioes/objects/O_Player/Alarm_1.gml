    part_emitter_region(
        andarConcreto,
        emissorC,
        bbox_left-7*sign(round(hmove)), bbox_right-7*sign(round(hmove)),   // posição X
        bbox_bottom-5-5*sign(round(vmove)), bbox_bottom,   // posição Y
        ps_shape_rectangle,
        ps_distr_linear
    );
    part_emitter_burst(andarConcreto, emissorC,0, 1);
