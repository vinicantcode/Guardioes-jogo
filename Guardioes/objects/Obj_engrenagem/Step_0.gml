
event_inherited();
rot += 1;


var a = instance_nearest(x, y, Obj_local_engrenagem);

if (a != noone) {
    if (point_distance(x, y, a.x, a.y) < 30) {
        x = a.x;
        y = a.y;
    }
}


if (a != noone) {

    if (x == a.x && y == a.y) {

        if (chain == a.local) {

            if (rep[chain - 1] == 0) {
                rep[chain - 1] = 1;
                global.ChainQ += 1;
            }

            exit;
        }
    }
}




if (global.ChainAct) {

    if (x == a.x && y == a.y && chain != a.local) {

        repeat (20) {
            var dir  = irandom_range(0, 359);
            var dist = 20;

            var nx = x + lengthdir_x(dist, dir);
            var ny = y + lengthdir_y(dist, dir);

            if (place_meeting(nx, ny, O_Player)) continue;
            if (place_meeting(nx, ny, Obj_engrenagem)) continue;

            x = nx;
            y = ny;
            break;
        }
    }
}
