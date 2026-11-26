// (Pola Tembakan Serangan Boss)
if (!global.is_paused) {

    var _spawn_y = y + irandom_range(-40, 40);
    
    // Level 10 menembak 2 bahaya sekaligus
    if (global.current_level == 10) {
        var _inst1 = instance_create_layer(x - 60, _spawn_y, "Instances", obj_chemical_drum);
        var _inst2 = instance_create_layer(x - 60, _spawn_y + 40, "Instances", obj_oil);
        _inst1.hspeed = -8;
        _inst2.hspeed = -8;
    } else {
        var _hazard = choose(obj_chemical_drum, obj_oil);
        var _inst = instance_create_layer(x - 60, _spawn_y, "Instances", _hazard);
        _inst.hspeed = -7;
    }
}

alarm[0] = attack_speed;