is_stunned = true;
alarm[0] = 90; // Stun selama 1.5 detik (90 frame)

with (other) {
    instance_destroy(); // Menghapus jaring setelah ditabrak
}

add_log("TERSANGKUT JARING! (STUN 1.5 Detik)", c_orange);

audio_play_sound(snd_ghost_net, 1, false);