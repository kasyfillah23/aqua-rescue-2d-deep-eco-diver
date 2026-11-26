if (!variable_global_exists("game_score")) global.game_score = 0;
if (!variable_global_exists("oxygen")) global.oxygen = 100;

global.game_score += 10;
global.oxygen = min(100, global.oxygen + 5); // Tambah 5% oksigen, max 100%

with (other) {
    instance_destroy();
}

add_log("+10 Sampah Plastik!", c_lime);

audio_play_sound(snd_plastic, 1, false);