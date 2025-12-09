// Inherit the parent event
event_inherited();

if(TileSolido(x,y)){
var p = instance_find(O_Player,0);
global.carregado=true;
p.obj_close=self;

instance_destroy(self);
}