global.oxygen = min(100, global.oxygen + 20); // Tambah Oksigen +20%
with (other) instance_destroy();

add_log("+20% Oksigen!", c_aqua);

audio_play_sound(snd_bubble, 1, false);