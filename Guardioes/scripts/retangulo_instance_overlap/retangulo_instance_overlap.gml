function retangulo_instance_overlapx1(x1, y1, x2, y2, obj_checado){
    var result = noone;
    with (obj_to_check) {
        if (bbox_right > x1 &&
            bbox_left < x2 &&
            bbox_bottom > y1 &&
            bbox_top < y2) {
                result = id;
                break; // stop after finding the first match
        }
    }
    return result;
}