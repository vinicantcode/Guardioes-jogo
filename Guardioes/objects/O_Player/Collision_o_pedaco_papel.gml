array_push(obj_controlador_jornal.paginas,  other.item);
obj_controlador_jornal.num_paginas++;
obj_controlador_jornal.ordenar_paginas();
instance_destroy(other, false);
