popup_mode = 0; 
if (!variable_global_exists("highscore")) global.highscore = 0;
if (!variable_global_exists("game_score")) global.game_score = 0;
if (!variable_global_exists("game_mode")) global.game_mode = "story";
if (!variable_global_exists("current_level")) global.current_level = 1;
if (!variable_global_exists("vol_bgm")) global.vol_bgm = 1.0;
if (!variable_global_exists("vol_sfx")) global.vol_sfx = 1.0;

if (!variable_global_exists("display_initialized")) {
    global.display_initialized = true;
    global.is_fullscreen = true;
    global.res_list = [[1280, 720], [1366, 768], [1600, 900], [1920, 1080]];
    global.res_index = 1;

    var _fw = display_get_width();
    var _fh = display_get_height();
    window_set_fullscreen(true);
    surface_resize(application_surface, _fw, _fh);
    display_set_gui_size(_fw, _fh);
    gpu_set_texfilter(true);
} else {
    display_set_gui_size(surface_get_width(application_surface), surface_get_height(application_surface));
}

if (!audio_is_playing(snd_bgm_menu)) {
    audio_play_sound(snd_bgm_menu, 0, true);
}

transitioning = false;
transition_frame = 0;