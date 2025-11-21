switch(chain){
case 1:
sprite_index=spr_eng_cobre;
break;
case 2:
sprite_index=spr_eng_ferro;
break;
case 3:
sprite_index=spr_eng_ouro;
break;
case 4:
sprite_index=spr_eng_diamante;
break;
case 5:
sprite_index=spr_eng_esmeralda;
break;
}
draw_sprite_ext(sprite_index, image_index, x, y, 1 ,1 ,rot, c_white, 1);

