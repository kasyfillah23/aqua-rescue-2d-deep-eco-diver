// 1. Pengecekan otomatis agar tidak crash jika variabel belum ada di Create
if (!variable_instance_exists(id, "is_already_paused")) {
    is_already_paused = false;
    saved_hspeed = 0;
    saved_vspeed = 0;
    saved_image_speed = 1;
}

// 2. Logika Pause Objek
if (variable_global_exists("is_paused") && global.is_paused) {
    if (!is_already_paused) {
        saved_hspeed = hspeed;
        saved_vspeed = vspeed;
        saved_image_speed = image_speed;
        
        hspeed = 0;
        vspeed = 0;
        image_speed = 0;
        
        is_already_paused = true;
    }
    
    // Tahan Alarm spawner saat pause
    for (var i = 0; i < 12; i++) {
        if (alarm[i] > 0) alarm[i]++;
    }
    
    exit;
} else {
    if (is_already_paused) {
        hspeed = saved_hspeed;
        vspeed = saved_vspeed;
        image_speed = saved_image_speed;
        
        is_already_paused = false;
    }
}