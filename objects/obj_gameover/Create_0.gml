randomize();

facts = [
    "Sampah plastik butuh waktu hingga 450 tahun untuk terurai di laut!",
    "Lebih dari 1 juta hewan laut mati setiap tahun akibat limbah plastik.",
    "Sekitar 80% pencemaran laut berasal dari aktivitas manusia di daratan.",
    "Mikroplastik yang dimakan ikan dapat masuk ke dalam rantai makanan manusia.",
    "SDG 14 bertujuan menghentikan pencemaran dan melestarikan ekosistem laut.",
    "Lebih dari 8 juta ton sampah plastik dibuang ke laut setiap tahun, setara 1 truk sampah per menit!",
    "Ilmuwan memprediksi jumlah plastik di laut bisa melebihi jumlah ikan pada tahun 2050 jika dibiarkan.",
    "Terumbu karang menyediakan rumah bagi 25% biota laut, namun 90% di antaranya terancam punah.",
    "Lebih dari 3 miliar manusia bergantung pada keanekaragaman hayati laut untuk mata pencaharian mereka.",
    "Jaring ikan yang terbuang (ghost nets) menyumbang 10% dari total sampah laut dan terus menjebak hewan."
];

var index = irandom(array_length(facts) - 1);
selected_fact = facts[index];

display_set_gui_size(surface_get_width(application_surface), surface_get_height(application_surface));

if (!variable_global_exists("game_score")) global.game_score = 0;
if (!variable_global_exists("highscore")) global.highscore = 0;

final_score = global.game_score;

if (final_score > global.highscore) {
    global.highscore = final_score;
}

audio_play_sound(snd_disappointed, 1, false);
// Line alarm[0] lama yang memicu warning sudah dihapus di sini
audio_play_sound(snd_gameover, 1, false);
audio_stop_sound(snd_bgm_gameplay);