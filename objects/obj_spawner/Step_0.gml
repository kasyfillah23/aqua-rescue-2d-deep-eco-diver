event_inherited(); // Menjalankan logika pembeku pause dari parent
if (global.is_paused) exit; // Mencegah kode pergerakan manual di bawahnya berjalan

global.game_speed = 5 + floor(global.game_score / 100) * 0.5; // Batasi kecepatan maksimal agar tetap bisa dimainkan
global.game_speed = min(global.game_speed, 12);
  
// LOGIKA MISI & BOSS LEVEL MODE STORY
if (global.game_mode == "story" && !level_cleared) {
    
    // Level Biasa (1-4 & 6-9)
    if (global.current_level != 5 && global.current_level != 10) {
        if (global.game_score >= global.level_target_score) {
            level_cleared = true;
        }
    } 
    // Level Boss (5 & 10)
    else {
        if (global.game_score >= global.level_target_score && !boss_spawned) {
            boss_spawned = true;
            instance_create_layer(room_width + 100, room_height / 2, "Instances", obj_boss_ship);
            
            var _msg = (global.current_level == 5) ? "WARNING: MID-BOSS MUNCUL!" : "WARNING: FINAL BOSS MUNCUL!";
            with (obj_diver) {
                add_log(_msg, c_red);
            }
        }
    }
}

// PEMBEKUAN PERMAINAN & PENYIAPAN ECO-FACT SAAT LEVEL CLEAR
if (level_cleared && !global.is_paused) {
    global.is_paused = true;
    audio_pause_all(); // Hentikan BGM & Efek Suara
    
    // Auto-update High Score saat Level Clear
    if (global.game_score > global.highscore) {
        global.highscore = global.game_score;
    }
    
    var _facts = [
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
    level_fact = _facts[irandom(array_length(_facts) - 1)];
}