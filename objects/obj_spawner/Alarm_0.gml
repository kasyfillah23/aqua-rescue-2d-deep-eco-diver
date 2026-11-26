var random_y = irandom_range(100, room_height - 100);
var rand = random(1);

if (rand < 0.30) {
    // 30% Sampah Plastik (+Skor)
    instance_create_layer(room_width + 100, random_y, "Instances", obj_plastic);
} else if (rand < 0.50) {
    // 20% Gelembung Oksigen (+20% O2)
    instance_create_layer(room_width + 100, random_y, "Instances", obj_bubble);
} else if (rand < 0.65) {
    // 15% Drum Kimia B3 (-25% O2)
    instance_create_layer(room_width + 100, random_y, "Instances", obj_chemical_drum);
} else if (rand < 0.80) {
    // 15% Jaring Hantu (Stun 1.5 detik)
    instance_create_layer(room_width + 100, random_y, "Instances", obj_ghost_net);
} else if (rand < 0.90) {
    // 10% Tumpahan Minyak (Blindness 3 detik)
    instance_create_layer(room_width + 100, random_y, "Instances", obj_oil);
} else {
    // 10% Ikan Buntal (Instant Game Over)
    instance_create_layer(room_width + 100, random_y, "Instances", obj_pufferfish);
}

// Reset timer kemunculan objek berikutnya (acak antara 50-120 frame)
alarm[0] = irandom_range(50, 120);