if (transitioning) {
    transition_frame += 1;

    var total_frames = sprite_get_number(spr_transition_bubble);
    // Menggunakan game_get_speed untuk hilangkan warning room_speed
    var transition_duration = total_frames * game_get_speed(gamespeed_fps) / 15;

    if (transition_frame >= transition_duration) {
        room_goto(Room1);
    }
}