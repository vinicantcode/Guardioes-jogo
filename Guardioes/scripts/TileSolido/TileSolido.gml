function TileSolido(_x,_y){


    var tm = layer_tilemap_get_id("tile_limite");
    return (tilemap_get_at_pixel(tm, _x, _y) != 0);


}