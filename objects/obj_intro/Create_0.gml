if (!variable_global_exists("display_initialized")) {
    global.display_initialized = true;
    global.is_fullscreen = true;
    global.res_list = [
        [1280, 720],
        [1366, 768],
        [1600, 900],
        [1920, 1080]
    ];
    global.res_index = 1; // Default 1366x768 jika beralih ke Windowed

    var _fw = display_get_width();
    var _fh = display_get_height();
    window_set_fullscreen(true);
    surface_resize(application_surface, _fw, _fh);
    display_set_gui_size(_fw, _fh);
    gpu_set_texfilter(true); // Menghaluskan penskalaan sprite di 1080p & 720p
}

intro_timer = 0;
intro_duration = 330;