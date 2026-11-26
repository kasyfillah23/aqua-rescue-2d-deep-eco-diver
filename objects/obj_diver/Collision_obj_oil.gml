is_blind = true;
blind_timer = 180; // Efek berlangsung selama 3 detik (180 frame pada 60 FPS)

with (other) {
    instance_destroy();
}

audio_play_sound(snd_oil, 1, false);