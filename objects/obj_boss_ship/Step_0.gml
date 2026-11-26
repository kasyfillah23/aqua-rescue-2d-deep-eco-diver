event_inherited();
if (global.is_paused) exit;

if (x <= target_x) hspeed = 0;

// Gerakan memantul atas-bawah
if (y <= 120 || y >= room_height - 120) {
    vspeed = -vspeed;
}