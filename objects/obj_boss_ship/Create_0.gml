if (instance_number(obj_boss_ship) > 1) {
    instance_destroy();
    exit;
}

event_inherited();

target_x = room_width - 180;
hspeed = -2;
vspeed = 3;

// Penyesuaian Visual Placeholder Boss
if (global.current_level == 10) {
    sprite_index = spr_boss_golem;
    image_xscale = 1;
    image_yscale = 1;
} else {
    sprite_index = spr_boss_ship;
    image_xscale = 1.5;
    image_yscale = 1.5;
}

image_blend = c_white; // Efek warna merah garang

// Skala Kesulitan Boss
if (global.current_level == 5) {
    boss_hp = 30; // Mid-Boss
    attack_speed = 60; // Serangan tiap 1 detik
} else {
    boss_hp = 60; // Final Boss Level 10
    attack_speed = 35; // Serangan lebih cepat & agresif!
}
max_boss_hp = boss_hp; // Simpan HP maksimal untuk perhitungan bar

alarm[0] = attack_speed;