if (global.is_paused) {
    hspeed = 0;
    exit;
} else {
    hspeed = 16;
}

if (x > room_width + 50) instance_destroy();