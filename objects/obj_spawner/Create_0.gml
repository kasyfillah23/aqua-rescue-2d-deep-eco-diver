global.game_score = 0; // Mengatur skor awal jadi 0
alarm[0] = 60;
global.oxygen = 100; // Oksigen awal 100%
alarm[1] = 60; // Alarm pengurangan oksigen (60 frame = 1 detik)

if (!variable_global_exists("highscore")) global.highscore = 0;
global.game_speed = 5;

audio_stop_sound(snd_bgm_menu);
if (!audio_is_playing(snd_bgm_gameplay)) {
    audio_play_sound(snd_bgm_gameplay, 0, true);
}

// Safety check variabel mode
if (!variable_global_exists("game_mode")) global.game_mode = "story";
if (!variable_global_exists("current_level")) global.current_level = 1;

boss_spawned = false;
level_cleared = false;

if (global.game_mode == "story") {
    switch (global.current_level) {
        case 1:  global.level_target_score = 100; break;
        case 2:  global.level_target_score = 150; break;
        case 3:  global.level_target_score = 250; break;
        case 4:  global.level_target_score = 350; break;
        case 5:  global.level_target_score = 300; break;  // Mid-Boss Trigger
        case 6:  global.level_target_score = 600; break;
        case 7:  global.level_target_score = 700; break;
        case 8:  global.level_target_score = 850; break;
        case 9:  global.level_target_score = 950; break;
        case 10: global.level_target_score = 500; break; // Final Boss Trigger
    }
}

level_fact = "";