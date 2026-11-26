global.oxygen -= 25; // Pengurangan O2 mendadak

if (global.oxygen <= 0) {
    global.oxygen = 0;
    if (global.game_score > global.highscore) global.highscore = global.game_score;
    room_goto(rm_gameover);
}

with (other) instance_destroy();

add_log("-25% Oksigen! (Kena Bahaya!)", c_red);

audio_play_sound(snd_chemical_drum, 1, false);